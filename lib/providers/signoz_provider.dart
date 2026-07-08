// ignore_for_file: experimental_member_use, implementation_imports

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gym_management/config/appwrite_config.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:opentelemetry/api.dart';
import 'package:opentelemetry/sdk.dart';
import 'package:opentelemetry/src/experimental_api.dart' as exp_api;
import 'package:opentelemetry/src/experimental_sdk.dart' as exp_sdk;

part 'signoz_provider.g.dart';

/// Initializes OpenTelemetry and registers the global tracer provider and crash handlers.
/// This encapsulates all the initialization configuration away from main.dart.
void initOpenTelemetry() {
  if (globalTracerProvider is! TracerProviderBase) {
    final exporter = CollectorExporter(
      Uri.parse(AppwriteConfig.tracesEndpoint),
    );
    final processor = BatchSpanProcessor(exporter);
    final provider = TracerProviderBase(
      processors: [processor],
      resource: Resource([
        Attribute.fromString('service.name', 'gym_management'),
        Attribute.fromString('service.version', '1.0.0'),
      ]),
    );
    registerGlobalTracerProvider(provider);
    final tracer = globalTracerProvider.getTracer('gym_management');
    registerOtelErrorHandlers(tracer);
  }
}

/// Provider for the global OpenTelemetry Tracer instance.
@Riverpod(keepAlive: true)
Tracer otelTracer(Ref ref) {
  initOpenTelemetry();
  return globalTracerProvider.getTracer('gym_management');
}

/// Provider for the experimental OpenTelemetry Meter instance.
/// Allows recording custom counters and metrics in a forward-compatible way.
@Riverpod(keepAlive: true)
exp_api.Meter otelMeter(Ref ref) {
  final provider = exp_sdk.MeterProvider(
    resource: exp_sdk.Resource([
      Attribute.fromString('service.name', 'gym_management'),
      Attribute.fromString('service.version', '1.0.0'),
    ]),
  );
  return provider.get('gym_management');
}

/// Variable to hold the process initialization time.
int? appStartTimestamp;

/// Extension containing helper methods on the [Tracer] class
/// to make telemetry instrumentation simple, clean, and declarative.
extension OtelTracerExtension on Tracer {
  /// Wraps an asynchronous action inside a custom OpenTelemetry Span.
  /// Automatically captures exceptions and logs them as events.
  Future<T> traceAsync<T>(
    String name,
    Future<T> Function(Span span) action, {
    SpanKind? kind,
    List<Attribute>? attributes,
  }) async {
    final span = startSpan(name, kind: kind ?? SpanKind.internal);
    if (attributes != null) {
      for (final attr in attributes) {
        span.setAttribute(attr);
      }
    }
    try {
      final result = await action(span);
      return result;
    } catch (e, st) {
      span.setAttribute(Attribute.fromString('error', 'true'));
      span.setAttribute(Attribute.fromString('error.message', e.toString()));
      span.addEvent(
        'exception',
        attributes: [
          Attribute.fromString('exception.message', e.toString()),
          Attribute.fromString('exception.stacktrace', st.toString()),
        ],
      );
      rethrow;
    } finally {
      span.end();
    }
  }

  /// Specialized tracing wrapper for Appwrite database or service calls.
  Future<T> traceAppwrite<T>(
    String operationName,
    Future<T> Function() call, {
    Map<String, dynamic>? params,
  }) async {
    return traceAsync('appwrite.$operationName', (span) async {
      if (params != null) {
        params.forEach((key, value) {
          span.setAttribute(
            Attribute.fromString('db.appwrite.$key', value.toString()),
          );
        });
      }
      return await call();
    }, kind: SpanKind.client);
  }

  /// Records the total app startup time (from main() start to the first interactive frame).
  void traceAppStartup(int startTimestamp) {
    final durationMs = DateTime.now().millisecondsSinceEpoch - startTimestamp;
    final span = startSpan('app.startup');
    span.setAttribute(
      Attribute.fromString('metric.name', 'app.startup_time_ms'),
    );
    span.setAttribute(
      Attribute.fromString('metric.value', durationMs.toString()),
    );
    span.setAttribute(Attribute.fromString('component', 'startup'));
    span.end();
  }
}

/// NavigatorObserver that monitors and logs route changes as spans to SigNoz.
class OtelNavigationObserver extends NavigatorObserver {
  final Tracer tracer;

  OtelNavigationObserver({required this.tracer});

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _recordScreenView(route.settings.name ?? route.toString(), 'push');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute != null) {
      _recordScreenView(
        newRoute.settings.name ?? newRoute.toString(),
        'replace',
      );
    }
  }

  void _recordScreenView(String screenName, String action) {
    final span = tracer.startSpan('screen.view');
    span.setAttribute(Attribute.fromString('screen.name', screenName));
    span.setAttribute(Attribute.fromString('navigation.action', action));
    // Set typical mobile telemetry attributes
    span.setAttribute(Attribute.fromString('component', 'navigation'));
    span.end();
  }
}

/// Riverpod ProviderObserver to log provider initialization,
/// state updates (specifically AsyncError transitions), and disposals.
base class OtelProviderObserver extends ProviderObserver {
  final Tracer tracer;

  OtelProviderObserver({Tracer? tracer})
    : tracer = tracer ?? globalTracerProvider.getTracer('gym_management');

  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    super.didAddProvider(context, value);
    final span = tracer.startSpan('riverpod.provider.init');
    span.setAttribute(
      Attribute.fromString(
        'provider.name',
        context.provider.name ?? context.provider.runtimeType.toString(),
      ),
    );
    span.end();
  }

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    super.didUpdateProvider(context, previousValue, newValue);

    // Instrument AsyncValue errors
    if (newValue is AsyncError) {
      final span = tracer.startSpan('riverpod.provider.error');
      span.setAttribute(
        Attribute.fromString(
          'provider.name',
          context.provider.name ?? context.provider.runtimeType.toString(),
        ),
      );
      span.setAttribute(Attribute.fromString('error', 'true'));
      span.setAttribute(
        Attribute.fromString('error.message', newValue.error.toString()),
      );
      span.addEvent(
        'exception',
        attributes: [
          Attribute.fromString('exception.message', newValue.error.toString()),
          Attribute.fromString(
            'exception.stacktrace',
            newValue.stackTrace.toString(),
          ),
        ],
      );
      span.end();
    }
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    super.didDisposeProvider(context);
    final span = tracer.startSpan('riverpod.provider.dispose');
    span.setAttribute(
      Attribute.fromString(
        'provider.name',
        context.provider.name ?? context.provider.runtimeType.toString(),
      ),
    );
    span.end();
  }
}

/// Configures global error hooks (Flutter details and Platform asynchronous loop errors)
/// to be sent to OpenTelemetry / SigNoz.
void registerOtelErrorHandlers(Tracer tracer) {
  final originalOnError = FlutterError.onError;
  FlutterError.onError = (FlutterErrorDetails details) {
    final span = tracer.startSpan('flutter.error');
    span.setAttribute(Attribute.fromString('error', 'true'));
    span.setAttribute(Attribute.fromString('error.type', 'FlutterError'));
    span.setAttribute(
      Attribute.fromString('error.message', details.exceptionAsString()),
    );
    span.addEvent(
      'exception',
      attributes: [
        Attribute.fromString('exception.message', details.exceptionAsString()),
        Attribute.fromString(
          'exception.stacktrace',
          details.stack?.toString() ?? '',
        ),
      ],
    );
    span.end();
    originalOnError?.call(details);
  };

  final originalPlatformOnError = PlatformDispatcher.instance.onError;
  PlatformDispatcher.instance.onError = (error, stack) {
    final span = tracer.startSpan('uncaught.async.error');
    span.setAttribute(Attribute.fromString('error', 'true'));
    span.setAttribute(Attribute.fromString('error.message', error.toString()));
    span.addEvent(
      'exception',
      attributes: [
        Attribute.fromString('exception.message', error.toString()),
        Attribute.fromString('exception.stacktrace', stack.toString()),
      ],
    );
    span.end();
    return originalPlatformOnError?.call(error, stack) ?? false;
  };
}

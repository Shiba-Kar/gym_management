// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signoz_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for the global OpenTelemetry Tracer instance.

@ProviderFor(otelTracer)
final otelTracerProvider = OtelTracerProvider._();

/// Provider for the global OpenTelemetry Tracer instance.

final class OtelTracerProvider
    extends $FunctionalProvider<Tracer, Tracer, Tracer>
    with $Provider<Tracer> {
  /// Provider for the global OpenTelemetry Tracer instance.
  OtelTracerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'otelTracerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$otelTracerHash();

  @$internal
  @override
  $ProviderElement<Tracer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Tracer create(Ref ref) {
    return otelTracer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Tracer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Tracer>(value),
    );
  }
}

String _$otelTracerHash() => r'2883fc5372a8c5781dce3e6dc21397e1aa0e9223';

/// Provider for the experimental OpenTelemetry Meter instance.
/// Allows recording custom counters and metrics in a forward-compatible way.

@ProviderFor(otelMeter)
final otelMeterProvider = OtelMeterProvider._();

/// Provider for the experimental OpenTelemetry Meter instance.
/// Allows recording custom counters and metrics in a forward-compatible way.

final class OtelMeterProvider
    extends $FunctionalProvider<exp_api.Meter, exp_api.Meter, exp_api.Meter>
    with $Provider<exp_api.Meter> {
  /// Provider for the experimental OpenTelemetry Meter instance.
  /// Allows recording custom counters and metrics in a forward-compatible way.
  OtelMeterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'otelMeterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$otelMeterHash();

  @$internal
  @override
  $ProviderElement<exp_api.Meter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  exp_api.Meter create(Ref ref) {
    return otelMeter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(exp_api.Meter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<exp_api.Meter>(value),
    );
  }
}

String _$otelMeterHash() => r'9ec24cc4c8d24498181593bf6f4cbee39371477d';

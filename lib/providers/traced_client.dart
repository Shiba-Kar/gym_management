// ignore_for_file: implementation_imports
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/src/enums.dart';
import 'package:opentelemetry/api.dart';
import 'package:gym_management/providers/signoz_provider.dart';

/// A wrapper for the Appwrite [Client] that automatically intercepts all
/// outgoing API calls and executes them within OpenTelemetry spans.
class TracedClient implements Client {
  final Client _delegate;
  final Tracer _tracer;

  TracedClient(this._delegate, this._tracer);

  @override
  Map<String, String> get config => _delegate.config;

  @override
  set config(Map<String, String> value) => _delegate.config = value;

  @override
  String get endPoint => _delegate.endPoint;

  @override
  String? get endPointRealtime => _delegate.endPointRealtime;

  @override
  Future webAuth(Uri url, {String? callbackUrlScheme}) {
    return _delegate.webAuth(url, callbackUrlScheme: callbackUrlScheme);
  }

  @override
  Future<Response> chunkedUpload({
    required String path,
    required Map<String, dynamic> params,
    required String paramName,
    required String idParamName,
    required Map<String, String> headers,
    Function(UploadProgress)? onProgress,
  }) {
    final operationName = _getOperationName(HttpMethod.post, path);
    return _tracer.traceAppwrite(operationName, () {
      return _delegate.chunkedUpload(
        path: path,
        params: params,
        paramName: paramName,
        idParamName: idParamName,
        headers: headers,
        onProgress: onProgress,
      );
    }, params: params);
  }

  @override
  Client setSelfSigned({bool status = true}) {
    _delegate.setSelfSigned(status: status);
    return this;
  }

  @override
  Client setEndpoint(String endPoint) {
    _delegate.setEndpoint(endPoint);
    return this;
  }

  @override
  Client setEndPointRealtime(String endPoint) {
    _delegate.setEndPointRealtime(endPoint);
    return this;
  }

  @override
  Client setProject(String value) {
    _delegate.setProject(value);
    return this;
  }

  @override
  Client setJWT(String value) {
    _delegate.setJWT(value);
    return this;
  }

  @override
  Client setLocale(String value) {
    _delegate.setLocale(value);
    return this;
  }

  @override
  Client setSession(String value) {
    _delegate.setSession(value);
    return this;
  }

  @override
  Client setDevKey(String value) {
    _delegate.setDevKey(value);
    return this;
  }

  @override
  Client addHeader(String key, String value) {
    _delegate.addHeader(key, value);
    return this;
  }

  @override
  Future<String> ping() {
    return _tracer.traceAppwrite('ping', () {
      return _delegate.ping();
    });
  }

  @override
  Future<Response> call(
    HttpMethod method, {
    String path = '',
    Map<String, String> headers = const {},
    Map<String, dynamic> params = const {},
    ResponseType? responseType,
  }) {
    final operationName = _getOperationName(method, path);
    return _tracer.traceAppwrite(operationName, () {
      return _delegate.call(
        method,
        path: path,
        headers: headers,
        params: params,
        responseType: responseType,
      );
    }, params: params);
  }

  String _getOperationName(HttpMethod method, String path) {
    final segments = path.split('/').where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) return 'call';

    if (segments.contains('tablesdb')) {
      final tableIdx = segments.indexOf('tables');
      final tableName = (tableIdx != -1 && tableIdx + 1 < segments.length)
          ? segments[tableIdx + 1]
          : 'unknown_table';

      final isRow = segments.contains('rows');
      if (isRow) {
        switch (method) {
          case HttpMethod.get:
            return segments.length > segments.indexOf('rows') + 1
                ? 'db.getRow.$tableName'
                : 'db.listRows.$tableName';
          case HttpMethod.post:
            return 'db.createRow.$tableName';
          case HttpMethod.put:
          case HttpMethod.patch:
            return 'db.updateRow.$tableName';
          case HttpMethod.delete:
            return 'db.deleteRow.$tableName';
        }
      }
      return 'db.operation';
    }

    if (segments.contains('storage')) {
      final bucketIdx = segments.indexOf('buckets');
      final bucketName = (bucketIdx != -1 && bucketIdx + 1 < segments.length)
          ? segments[bucketIdx + 1]
          : 'unknown_bucket';

      if (segments.contains('download')) {
        return 'storage.getFileDownload.$bucketName';
      }
      if (segments.contains('view')) {
        return 'storage.getFileView.$bucketName';
      }
      if (segments.contains('files')) {
        if (method == HttpMethod.post) {
          return 'storage.createFile.$bucketName';
        }
        if (method == HttpMethod.delete) {
          return 'storage.deleteFile.$bucketName';
        }
        return 'storage.getFile.$bucketName';
      }
      return 'storage.operation';
    }

    if (segments.contains('functions')) {
      final funcIdx = segments.indexOf('functions');
      final funcId = (funcIdx != -1 && funcIdx + 1 < segments.length)
          ? segments[funcIdx + 1]
          : 'unknown_func';
      return 'functions.createExecution.$funcId';
    }

    if (segments.contains('account')) {
      if (segments.contains('sessions')) {
        return 'account.${method.name().toLowerCase()}Session';
      }
      if (segments.contains('targets')) {
        return 'account.${method.name().toLowerCase()}PushTarget';
      }
      return 'account.${method.name().toLowerCase()}Account';
    }

    return 'call.${segments.join('.')}';
  }
}

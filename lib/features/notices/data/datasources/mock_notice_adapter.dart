import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required this.loadAsset,
    required this.takeLoadFailure,
    required this.takeSaveFailure,
    this.initialReadState = const {},
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 500),
  });

  static final _readOne = RegExp(r'^/notices/([^/]+)/read$');
  static final _unreadOne = RegExp(r'^/notices/([^/]+)/unread$');

  final Future<String> Function() loadAsset;
  final bool Function() takeLoadFailure;
  final bool Function() takeSaveFailure;
  final Duration loadDelay;
  final Duration saveDelay;
  final Map<String, bool> initialReadState;

  String? _serverTime;
  List<Map<String, dynamic>>? _notices;

  final Map<String, bool> _read = {};

  Future<void> _ensureLoaded() async {
    if (_notices != null) return;
    final raw = jsonDecode(await loadAsset()) as Map<String, dynamic>;
    _serverTime = raw['server_time'] as String? ?? '2026-12-09T12:00:00';
    _notices = (raw['notices'] as List).cast<Map<String, dynamic>>();
    for (final n in _notices!) {
      final id = n['id'] as String;
      _read[id] = initialReadState[id] ?? (n['is_read'] as bool);
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      await Future<void>.delayed(loadDelay);
      if (takeLoadFailure()) return _json({'error': 'server_error'}, 500);
      await _ensureLoaded();
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      final list = [
        for (final n in _notices!)
          if (!unreadOnly || _read[n['id']] == false)
            {...n, 'is_read': _read[n['id']]},
      ];
      return _json({'server_time': _serverTime, 'notices': list}, 200);
    }

    if (method == 'POST') {
      await Future<void>.delayed(saveDelay);
      if (takeSaveFailure()) return _json({'error': 'server_error'}, 500);
      await _ensureLoaded();

      if (path == '/notices/read-all') {
        final unread = _read.entries.where((e) => !e.value).map((e) => e.key);
        final count = unread.length;
        _read.updateAll((_, _) => true);
        return _json({'updated': count}, 200);
      }

      final match = _readOne.firstMatch(path);
      if (match != null) {
        final id = match.group(1)!;
        if (!_read.containsKey(id)) return _json({'error': 'not_found'}, 404);
        _read[id] = true;
        return _json({'id': id, 'is_read': true}, 200);
      }

      final unreadMatch = _unreadOne.firstMatch(path);
      if (unreadMatch != null) {
        final id = unreadMatch.group(1)!;
        if (!_read.containsKey(id)) return _json({'error': 'not_found'}, 404);
        _read[id] = false;
        return _json({'id': id, 'is_read': false}, 200);
      }
    }

    return _json({'error': 'not_found'}, 404);
  }

  ResponseBody _json(Map<String, dynamic> body, int status) {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

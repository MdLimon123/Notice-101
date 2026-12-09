import 'package:dio/dio.dart';

import '../models/notice_feed_dto.dart';

class NoticeRemoteDataSource {
  NoticeRemoteDataSource(this._dio);

  final Dio _dio;

  Future<NoticeFeedDto> getNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    return NoticeFeedDto.fromJson(response.data!);
  }

  Future<void> markRead(String id) => _dio.post<void>('/notices/$id/read');

  Future<void> markUnread(String id) => _dio.post<void>('/notices/$id/unread');

  Future<void> markAllRead() => _dio.post<void>('/notices/read-all');
}

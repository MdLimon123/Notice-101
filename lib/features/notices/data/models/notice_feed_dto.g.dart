// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_feed_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeFeedDto _$NoticeFeedDtoFromJson(Map<String, dynamic> json) =>
    _NoticeFeedDto(
      serverTime: json['server_time'] as String,
      notices: (json['notices'] as List<dynamic>)
          .map((e) => NoticeDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticeFeedDtoToJson(_NoticeFeedDto instance) =>
    <String, dynamic>{
      'server_time': instance.serverTime,
      'notices': instance.notices,
    };

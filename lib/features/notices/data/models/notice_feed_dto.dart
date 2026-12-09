// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice_feed.dart';
import 'notice_dto.dart';

part 'notice_feed_dto.freezed.dart';
part 'notice_feed_dto.g.dart';

@freezed
abstract class NoticeFeedDto with _$NoticeFeedDto {
  const NoticeFeedDto._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory NoticeFeedDto({
    required String serverTime,
    required List<NoticeDto> notices,
  }) = _NoticeFeedDto;

  factory NoticeFeedDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeFeedDtoFromJson(json);

  /// [readOverrides] are the locally saved read flags; they win over the API.
  NoticeFeed toEntity(Map<String, bool> readOverrides) => NoticeFeed(
    serverTime: DateTime.parse(serverTime),
    notices: [
      for (final n in notices) n.toEntity(isReadOverride: readOverrides[n.id]),
    ],
  );
}

// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory NoticeDto({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toEntity({bool? isReadOverride}) => Notice(
    id: id,
    category: NoticeCategory.values.firstWhere(
      (c) => c.name == category,
      orElse: () => NoticeCategory.general,
    ),
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: DateTime.parse(publishedAt),
    isRead: isReadOverride ?? isRead,
    link: link,
  );
}

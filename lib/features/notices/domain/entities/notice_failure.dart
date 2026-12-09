enum NoticeFailureType { load, save }


class NoticeFailure implements Exception {
  const NoticeFailure(this.type);

  final NoticeFailureType type;
}

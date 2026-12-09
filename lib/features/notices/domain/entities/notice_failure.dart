enum NoticeFailureType { load, save }

/// A friendly, UI-safe failure. Never carries a raw network error.
class NoticeFailure implements Exception {
  const NoticeFailure(this.type);

  final NoticeFailureType type;
}

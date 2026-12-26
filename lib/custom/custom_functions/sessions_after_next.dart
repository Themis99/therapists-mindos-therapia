

List<dynamic> sessionsAfterNext(List<dynamic>? sessions) {
  if (sessions == null || sessions.length <= 1) {
    return [];
  }
  return sessions.sublist(1);
}

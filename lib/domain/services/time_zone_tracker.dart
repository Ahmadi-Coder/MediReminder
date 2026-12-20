class TimeZoneChangeTracker {
  TimeZoneChangeTracker([this.lastId]);

  String? lastId;

  bool update(String currentId) {
    final changed = lastId != null && lastId != currentId;
    lastId = currentId;
    return changed;
  }
}

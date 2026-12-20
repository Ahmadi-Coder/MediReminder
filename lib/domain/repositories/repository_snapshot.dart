/// A repository value plus Firestore's cache/server state for live snapshots.
class RepositorySnapshot<T> {
  const RepositorySnapshot({required this.data, this.isFromCache = false});

  final T data;
  final bool isFromCache;
}

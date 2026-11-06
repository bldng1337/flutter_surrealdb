class QueryError extends Error {
  final String error;

  QueryError(this.error);

  @override
  String toString() => "QueryError: $error";
}

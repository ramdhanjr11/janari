/// The outcome of an operation that can fail.
///
/// Services and repositories return it instead of throwing across layers.
sealed class Result<T> {
  const Result();

  const factory Result.ok(T value) = Ok<T>;

  const factory Result.error(Exception error) = Error<T>;
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;

  @override
  bool operator ==(Object other) => other is Ok<T> && other.value == value;

  @override
  int get hashCode => Object.hash(Ok, value);
}

final class Error<T> extends Result<T> {
  const Error(this.error);

  final Exception error;

  @override
  bool operator ==(Object other) => other is Error<T> && other.error == error;

  @override
  int get hashCode => Object.hash(Error, error);
}

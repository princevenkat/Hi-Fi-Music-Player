import 'package:flutter/foundation.dart';

/// Typed failure hierarchy across domain and data boundaries.
@immutable
sealed class AppFailure {
  const AppFailure({required this.message, this.code, this.cause});

  final String message;
  final String? code;
  final Object? cause;
}

final class AudioEngineFailure extends AppFailure {
  const AudioEngineFailure({required super.message, super.code, super.cause});
}

final class StorageFailure extends AppFailure {
  const StorageFailure({required super.message, super.code, super.cause});
}

final class PermissionFailure extends AppFailure {
  const PermissionFailure({required super.message, super.code, super.cause});
}

final class DatabaseFailure extends AppFailure {
  const DatabaseFailure({required super.message, super.code, super.cause});
}

final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure({required super.message, super.code, super.cause});
}

/// Lightweight Result type for domain/repository contracts.
@immutable
sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T value) success,
    required R Function(AppFailure failure) failure,
  });
}

final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;

  @override
  R when<R>({
    required R Function(T value) success,
    required R Function(AppFailure failure) failure,
  }) => success(value);
}

final class Failure<T> extends Result<T> {
  const Failure(this.error);

  final AppFailure error;

  @override
  R when<R>({
    required R Function(T value) success,
    required R Function(AppFailure failure) failure,
  }) => failure(error);
}

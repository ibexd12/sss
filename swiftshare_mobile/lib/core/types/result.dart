import 'package:freezed_annotation/freezed_annotation.dart';
import '../error/app_failure.dart';

part 'result.freezed.dart';

@freezed
class Result<T> with _$Result<T> {
  const factory Result.success(T data) = Success<T>;
  const factory Result.failure(AppFailure failure) = Failure<T>;
}

extension ResultExtension<T> on Result<T> {
  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;
  
  T? get data => when(
    success: (data) => data,
    failure: (_) => null,
  );
  
  AppFailure? get failure => when(
    success: (_) => null,
    failure: (failure) => failure,
  );
  
  R fold<R>(
    R Function(T data) onSuccess,
    R Function(AppFailure failure) onFailure,
  ) {
    return when(
      success: onSuccess,
      failure: onFailure,
    );
  }
}
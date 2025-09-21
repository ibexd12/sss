import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_failure.freezed.dart';

@freezed
class AppFailure with _$AppFailure {
  const factory AppFailure.network({
    required String message,
    String? code,
  }) = NetworkFailure;

  const factory AppFailure.server({
    required String message,
    required int statusCode,
    String? code,
  }) = ServerFailure;

  const factory AppFailure.validation({
    required String message,
    Map<String, List<String>>? errors,
  }) = ValidationFailure;

  const factory AppFailure.notFound({
    required String message,
  }) = NotFoundFailure;

  const factory AppFailure.unauthorized({
    required String message,
  }) = UnauthorizedFailure;

  const factory AppFailure.forbidden({
    required String message,
  }) = ForbiddenFailure;

  const factory AppFailure.timeout({
    required String message,
  }) = TimeoutFailure;

  const factory AppFailure.unknown({
    required String message,
  }) = UnknownFailure;
}
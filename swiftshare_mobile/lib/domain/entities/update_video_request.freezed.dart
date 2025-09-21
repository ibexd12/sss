// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_video_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UpdateVideoRequest _$UpdateVideoRequestFromJson(Map<String, dynamic> json) {
  return _UpdateVideoRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateVideoRequest {
  String? get title => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get thumbnailUrl => throw _privateConstructorUsedError;

  /// Serializes this UpdateVideoRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateVideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateVideoRequestCopyWith<UpdateVideoRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateVideoRequestCopyWith<$Res> {
  factory $UpdateVideoRequestCopyWith(
    UpdateVideoRequest value,
    $Res Function(UpdateVideoRequest) then,
  ) = _$UpdateVideoRequestCopyWithImpl<$Res, UpdateVideoRequest>;
  @useResult
  $Res call({
    String? title,
    String? url,
    String? description,
    String? thumbnailUrl,
  });
}

/// @nodoc
class _$UpdateVideoRequestCopyWithImpl<$Res, $Val extends UpdateVideoRequest>
    implements $UpdateVideoRequestCopyWith<$Res> {
  _$UpdateVideoRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateVideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? url = freezed,
    Object? description = freezed,
    Object? thumbnailUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            thumbnailUrl: freezed == thumbnailUrl
                ? _value.thumbnailUrl
                : thumbnailUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UpdateVideoRequestImplCopyWith<$Res>
    implements $UpdateVideoRequestCopyWith<$Res> {
  factory _$$UpdateVideoRequestImplCopyWith(
    _$UpdateVideoRequestImpl value,
    $Res Function(_$UpdateVideoRequestImpl) then,
  ) = __$$UpdateVideoRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? title,
    String? url,
    String? description,
    String? thumbnailUrl,
  });
}

/// @nodoc
class __$$UpdateVideoRequestImplCopyWithImpl<$Res>
    extends _$UpdateVideoRequestCopyWithImpl<$Res, _$UpdateVideoRequestImpl>
    implements _$$UpdateVideoRequestImplCopyWith<$Res> {
  __$$UpdateVideoRequestImplCopyWithImpl(
    _$UpdateVideoRequestImpl _value,
    $Res Function(_$UpdateVideoRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateVideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? url = freezed,
    Object? description = freezed,
    Object? thumbnailUrl = freezed,
  }) {
    return _then(
      _$UpdateVideoRequestImpl(
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbnailUrl: freezed == thumbnailUrl
            ? _value.thumbnailUrl
            : thumbnailUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateVideoRequestImpl implements _UpdateVideoRequest {
  const _$UpdateVideoRequestImpl({
    this.title,
    this.url,
    this.description,
    this.thumbnailUrl,
  });

  factory _$UpdateVideoRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateVideoRequestImplFromJson(json);

  @override
  final String? title;
  @override
  final String? url;
  @override
  final String? description;
  @override
  final String? thumbnailUrl;

  @override
  String toString() {
    return 'UpdateVideoRequest(title: $title, url: $url, description: $description, thumbnailUrl: $thumbnailUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateVideoRequestImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, title, url, description, thumbnailUrl);

  /// Create a copy of UpdateVideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateVideoRequestImplCopyWith<_$UpdateVideoRequestImpl> get copyWith =>
      __$$UpdateVideoRequestImplCopyWithImpl<_$UpdateVideoRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateVideoRequestImplToJson(this);
  }
}

abstract class _UpdateVideoRequest implements UpdateVideoRequest {
  const factory _UpdateVideoRequest({
    final String? title,
    final String? url,
    final String? description,
    final String? thumbnailUrl,
  }) = _$UpdateVideoRequestImpl;

  factory _UpdateVideoRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateVideoRequestImpl.fromJson;

  @override
  String? get title;
  @override
  String? get url;
  @override
  String? get description;
  @override
  String? get thumbnailUrl;

  /// Create a copy of UpdateVideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateVideoRequestImplCopyWith<_$UpdateVideoRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RoomMember _$RoomMemberFromJson(Map<String, dynamic> json) {
  return _RoomMember.fromJson(json);
}

/// @nodoc
mixin _$RoomMember {
  String get userId => throw _privateConstructorUsedError;
  String get roomId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime get joinedAt => throw _privateConstructorUsedError;

  /// Serializes this RoomMember to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoomMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoomMemberCopyWith<RoomMember> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomMemberCopyWith<$Res> {
  factory $RoomMemberCopyWith(
    RoomMember value,
    $Res Function(RoomMember) then,
  ) = _$RoomMemberCopyWithImpl<$Res, RoomMember>;
  @useResult
  $Res call({String userId, String roomId, String status, DateTime joinedAt});
}

/// @nodoc
class _$RoomMemberCopyWithImpl<$Res, $Val extends RoomMember>
    implements $RoomMemberCopyWith<$Res> {
  _$RoomMemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoomMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? roomId = null,
    Object? status = null,
    Object? joinedAt = null,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            roomId: null == roomId
                ? _value.roomId
                : roomId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            joinedAt: null == joinedAt
                ? _value.joinedAt
                : joinedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RoomMemberImplCopyWith<$Res>
    implements $RoomMemberCopyWith<$Res> {
  factory _$$RoomMemberImplCopyWith(
    _$RoomMemberImpl value,
    $Res Function(_$RoomMemberImpl) then,
  ) = __$$RoomMemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String userId, String roomId, String status, DateTime joinedAt});
}

/// @nodoc
class __$$RoomMemberImplCopyWithImpl<$Res>
    extends _$RoomMemberCopyWithImpl<$Res, _$RoomMemberImpl>
    implements _$$RoomMemberImplCopyWith<$Res> {
  __$$RoomMemberImplCopyWithImpl(
    _$RoomMemberImpl _value,
    $Res Function(_$RoomMemberImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RoomMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? roomId = null,
    Object? status = null,
    Object? joinedAt = null,
  }) {
    return _then(
      _$RoomMemberImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        roomId: null == roomId
            ? _value.roomId
            : roomId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        joinedAt: null == joinedAt
            ? _value.joinedAt
            : joinedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomMemberImpl implements _RoomMember {
  const _$RoomMemberImpl({
    required this.userId,
    required this.roomId,
    required this.status,
    required this.joinedAt,
  });

  factory _$RoomMemberImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomMemberImplFromJson(json);

  @override
  final String userId;
  @override
  final String roomId;
  @override
  final String status;
  @override
  final DateTime joinedAt;

  @override
  String toString() {
    return 'RoomMember(userId: $userId, roomId: $roomId, status: $status, joinedAt: $joinedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomMemberImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, roomId, status, joinedAt);

  /// Create a copy of RoomMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomMemberImplCopyWith<_$RoomMemberImpl> get copyWith =>
      __$$RoomMemberImplCopyWithImpl<_$RoomMemberImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomMemberImplToJson(this);
  }
}

abstract class _RoomMember implements RoomMember {
  const factory _RoomMember({
    required final String userId,
    required final String roomId,
    required final String status,
    required final DateTime joinedAt,
  }) = _$RoomMemberImpl;

  factory _RoomMember.fromJson(Map<String, dynamic> json) =
      _$RoomMemberImpl.fromJson;

  @override
  String get userId;
  @override
  String get roomId;
  @override
  String get status;
  @override
  DateTime get joinedAt;

  /// Create a copy of RoomMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoomMemberImplCopyWith<_$RoomMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateMemberStatusRequest _$UpdateMemberStatusRequestFromJson(
  Map<String, dynamic> json,
) {
  return _UpdateMemberStatusRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateMemberStatusRequest {
  String get status => throw _privateConstructorUsedError;

  /// Serializes this UpdateMemberStatusRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateMemberStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateMemberStatusRequestCopyWith<UpdateMemberStatusRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateMemberStatusRequestCopyWith<$Res> {
  factory $UpdateMemberStatusRequestCopyWith(
    UpdateMemberStatusRequest value,
    $Res Function(UpdateMemberStatusRequest) then,
  ) = _$UpdateMemberStatusRequestCopyWithImpl<$Res, UpdateMemberStatusRequest>;
  @useResult
  $Res call({String status});
}

/// @nodoc
class _$UpdateMemberStatusRequestCopyWithImpl<
  $Res,
  $Val extends UpdateMemberStatusRequest
>
    implements $UpdateMemberStatusRequestCopyWith<$Res> {
  _$UpdateMemberStatusRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateMemberStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? status = null}) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UpdateMemberStatusRequestImplCopyWith<$Res>
    implements $UpdateMemberStatusRequestCopyWith<$Res> {
  factory _$$UpdateMemberStatusRequestImplCopyWith(
    _$UpdateMemberStatusRequestImpl value,
    $Res Function(_$UpdateMemberStatusRequestImpl) then,
  ) = __$$UpdateMemberStatusRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status});
}

/// @nodoc
class __$$UpdateMemberStatusRequestImplCopyWithImpl<$Res>
    extends
        _$UpdateMemberStatusRequestCopyWithImpl<
          $Res,
          _$UpdateMemberStatusRequestImpl
        >
    implements _$$UpdateMemberStatusRequestImplCopyWith<$Res> {
  __$$UpdateMemberStatusRequestImplCopyWithImpl(
    _$UpdateMemberStatusRequestImpl _value,
    $Res Function(_$UpdateMemberStatusRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateMemberStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? status = null}) {
    return _then(
      _$UpdateMemberStatusRequestImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateMemberStatusRequestImpl implements _UpdateMemberStatusRequest {
  const _$UpdateMemberStatusRequestImpl({required this.status});

  factory _$UpdateMemberStatusRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateMemberStatusRequestImplFromJson(json);

  @override
  final String status;

  @override
  String toString() {
    return 'UpdateMemberStatusRequest(status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateMemberStatusRequestImpl &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status);

  /// Create a copy of UpdateMemberStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateMemberStatusRequestImplCopyWith<_$UpdateMemberStatusRequestImpl>
  get copyWith =>
      __$$UpdateMemberStatusRequestImplCopyWithImpl<
        _$UpdateMemberStatusRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateMemberStatusRequestImplToJson(this);
  }
}

abstract class _UpdateMemberStatusRequest implements UpdateMemberStatusRequest {
  const factory _UpdateMemberStatusRequest({required final String status}) =
      _$UpdateMemberStatusRequestImpl;

  factory _UpdateMemberStatusRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateMemberStatusRequestImpl.fromJson;

  @override
  String get status;

  /// Create a copy of UpdateMemberStatusRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateMemberStatusRequestImplCopyWith<_$UpdateMemberStatusRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

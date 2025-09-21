// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Room _$RoomFromJson(Map<String, dynamic> json) {
  return _Room.fromJson(json);
}

/// @nodoc
mixin _$Room {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get videoId => throw _privateConstructorUsedError;
  String get hostId => throw _privateConstructorUsedError;
  int get maxMembers => throw _privateConstructorUsedError;
  int get currentMemberCount => throw _privateConstructorUsedError;
  String get currentPosition => throw _privateConstructorUsedError;
  bool get isPlaying => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  Video? get video => throw _privateConstructorUsedError;

  /// Serializes this Room to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoomCopyWith<Room> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomCopyWith<$Res> {
  factory $RoomCopyWith(Room value, $Res Function(Room) then) =
      _$RoomCopyWithImpl<$Res, Room>;
  @useResult
  $Res call({
    String id,
    String title,
    String code,
    String videoId,
    String hostId,
    int maxMembers,
    int currentMemberCount,
    String currentPosition,
    bool isPlaying,
    DateTime createdAt,
    Video? video,
  });

  $VideoCopyWith<$Res>? get video;
}

/// @nodoc
class _$RoomCopyWithImpl<$Res, $Val extends Room>
    implements $RoomCopyWith<$Res> {
  _$RoomCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? code = null,
    Object? videoId = null,
    Object? hostId = null,
    Object? maxMembers = null,
    Object? currentMemberCount = null,
    Object? currentPosition = null,
    Object? isPlaying = null,
    Object? createdAt = null,
    Object? video = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            videoId: null == videoId
                ? _value.videoId
                : videoId // ignore: cast_nullable_to_non_nullable
                      as String,
            hostId: null == hostId
                ? _value.hostId
                : hostId // ignore: cast_nullable_to_non_nullable
                      as String,
            maxMembers: null == maxMembers
                ? _value.maxMembers
                : maxMembers // ignore: cast_nullable_to_non_nullable
                      as int,
            currentMemberCount: null == currentMemberCount
                ? _value.currentMemberCount
                : currentMemberCount // ignore: cast_nullable_to_non_nullable
                      as int,
            currentPosition: null == currentPosition
                ? _value.currentPosition
                : currentPosition // ignore: cast_nullable_to_non_nullable
                      as String,
            isPlaying: null == isPlaying
                ? _value.isPlaying
                : isPlaying // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            video: freezed == video
                ? _value.video
                : video // ignore: cast_nullable_to_non_nullable
                      as Video?,
          )
          as $Val,
    );
  }

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VideoCopyWith<$Res>? get video {
    if (_value.video == null) {
      return null;
    }

    return $VideoCopyWith<$Res>(_value.video!, (value) {
      return _then(_value.copyWith(video: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoomImplCopyWith<$Res> implements $RoomCopyWith<$Res> {
  factory _$$RoomImplCopyWith(
    _$RoomImpl value,
    $Res Function(_$RoomImpl) then,
  ) = __$$RoomImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String code,
    String videoId,
    String hostId,
    int maxMembers,
    int currentMemberCount,
    String currentPosition,
    bool isPlaying,
    DateTime createdAt,
    Video? video,
  });

  @override
  $VideoCopyWith<$Res>? get video;
}

/// @nodoc
class __$$RoomImplCopyWithImpl<$Res>
    extends _$RoomCopyWithImpl<$Res, _$RoomImpl>
    implements _$$RoomImplCopyWith<$Res> {
  __$$RoomImplCopyWithImpl(_$RoomImpl _value, $Res Function(_$RoomImpl) _then)
    : super(_value, _then);

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? code = null,
    Object? videoId = null,
    Object? hostId = null,
    Object? maxMembers = null,
    Object? currentMemberCount = null,
    Object? currentPosition = null,
    Object? isPlaying = null,
    Object? createdAt = null,
    Object? video = freezed,
  }) {
    return _then(
      _$RoomImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        videoId: null == videoId
            ? _value.videoId
            : videoId // ignore: cast_nullable_to_non_nullable
                  as String,
        hostId: null == hostId
            ? _value.hostId
            : hostId // ignore: cast_nullable_to_non_nullable
                  as String,
        maxMembers: null == maxMembers
            ? _value.maxMembers
            : maxMembers // ignore: cast_nullable_to_non_nullable
                  as int,
        currentMemberCount: null == currentMemberCount
            ? _value.currentMemberCount
            : currentMemberCount // ignore: cast_nullable_to_non_nullable
                  as int,
        currentPosition: null == currentPosition
            ? _value.currentPosition
            : currentPosition // ignore: cast_nullable_to_non_nullable
                  as String,
        isPlaying: null == isPlaying
            ? _value.isPlaying
            : isPlaying // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        video: freezed == video
            ? _value.video
            : video // ignore: cast_nullable_to_non_nullable
                  as Video?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomImpl implements _Room {
  const _$RoomImpl({
    required this.id,
    required this.title,
    required this.code,
    required this.videoId,
    required this.hostId,
    required this.maxMembers,
    required this.currentMemberCount,
    required this.currentPosition,
    required this.isPlaying,
    required this.createdAt,
    this.video,
  });

  factory _$RoomImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String code;
  @override
  final String videoId;
  @override
  final String hostId;
  @override
  final int maxMembers;
  @override
  final int currentMemberCount;
  @override
  final String currentPosition;
  @override
  final bool isPlaying;
  @override
  final DateTime createdAt;
  @override
  final Video? video;

  @override
  String toString() {
    return 'Room(id: $id, title: $title, code: $code, videoId: $videoId, hostId: $hostId, maxMembers: $maxMembers, currentMemberCount: $currentMemberCount, currentPosition: $currentPosition, isPlaying: $isPlaying, createdAt: $createdAt, video: $video)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.videoId, videoId) || other.videoId == videoId) &&
            (identical(other.hostId, hostId) || other.hostId == hostId) &&
            (identical(other.maxMembers, maxMembers) ||
                other.maxMembers == maxMembers) &&
            (identical(other.currentMemberCount, currentMemberCount) ||
                other.currentMemberCount == currentMemberCount) &&
            (identical(other.currentPosition, currentPosition) ||
                other.currentPosition == currentPosition) &&
            (identical(other.isPlaying, isPlaying) ||
                other.isPlaying == isPlaying) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.video, video) || other.video == video));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    code,
    videoId,
    hostId,
    maxMembers,
    currentMemberCount,
    currentPosition,
    isPlaying,
    createdAt,
    video,
  );

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomImplCopyWith<_$RoomImpl> get copyWith =>
      __$$RoomImplCopyWithImpl<_$RoomImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomImplToJson(this);
  }
}

abstract class _Room implements Room {
  const factory _Room({
    required final String id,
    required final String title,
    required final String code,
    required final String videoId,
    required final String hostId,
    required final int maxMembers,
    required final int currentMemberCount,
    required final String currentPosition,
    required final bool isPlaying,
    required final DateTime createdAt,
    final Video? video,
  }) = _$RoomImpl;

  factory _Room.fromJson(Map<String, dynamic> json) = _$RoomImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get code;
  @override
  String get videoId;
  @override
  String get hostId;
  @override
  int get maxMembers;
  @override
  int get currentMemberCount;
  @override
  String get currentPosition;
  @override
  bool get isPlaying;
  @override
  DateTime get createdAt;
  @override
  Video? get video;

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoomImplCopyWith<_$RoomImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateRoomRequest _$CreateRoomRequestFromJson(Map<String, dynamic> json) {
  return _CreateRoomRequest.fromJson(json);
}

/// @nodoc
mixin _$CreateRoomRequest {
  String get title => throw _privateConstructorUsedError;
  String get videoId => throw _privateConstructorUsedError;
  int get maxMembers => throw _privateConstructorUsedError;

  /// Serializes this CreateRoomRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateRoomRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateRoomRequestCopyWith<CreateRoomRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateRoomRequestCopyWith<$Res> {
  factory $CreateRoomRequestCopyWith(
    CreateRoomRequest value,
    $Res Function(CreateRoomRequest) then,
  ) = _$CreateRoomRequestCopyWithImpl<$Res, CreateRoomRequest>;
  @useResult
  $Res call({String title, String videoId, int maxMembers});
}

/// @nodoc
class _$CreateRoomRequestCopyWithImpl<$Res, $Val extends CreateRoomRequest>
    implements $CreateRoomRequestCopyWith<$Res> {
  _$CreateRoomRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateRoomRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? videoId = null,
    Object? maxMembers = null,
  }) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            videoId: null == videoId
                ? _value.videoId
                : videoId // ignore: cast_nullable_to_non_nullable
                      as String,
            maxMembers: null == maxMembers
                ? _value.maxMembers
                : maxMembers // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateRoomRequestImplCopyWith<$Res>
    implements $CreateRoomRequestCopyWith<$Res> {
  factory _$$CreateRoomRequestImplCopyWith(
    _$CreateRoomRequestImpl value,
    $Res Function(_$CreateRoomRequestImpl) then,
  ) = __$$CreateRoomRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String videoId, int maxMembers});
}

/// @nodoc
class __$$CreateRoomRequestImplCopyWithImpl<$Res>
    extends _$CreateRoomRequestCopyWithImpl<$Res, _$CreateRoomRequestImpl>
    implements _$$CreateRoomRequestImplCopyWith<$Res> {
  __$$CreateRoomRequestImplCopyWithImpl(
    _$CreateRoomRequestImpl _value,
    $Res Function(_$CreateRoomRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateRoomRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? videoId = null,
    Object? maxMembers = null,
  }) {
    return _then(
      _$CreateRoomRequestImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        videoId: null == videoId
            ? _value.videoId
            : videoId // ignore: cast_nullable_to_non_nullable
                  as String,
        maxMembers: null == maxMembers
            ? _value.maxMembers
            : maxMembers // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateRoomRequestImpl implements _CreateRoomRequest {
  const _$CreateRoomRequestImpl({
    required this.title,
    required this.videoId,
    required this.maxMembers,
  });

  factory _$CreateRoomRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateRoomRequestImplFromJson(json);

  @override
  final String title;
  @override
  final String videoId;
  @override
  final int maxMembers;

  @override
  String toString() {
    return 'CreateRoomRequest(title: $title, videoId: $videoId, maxMembers: $maxMembers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateRoomRequestImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.videoId, videoId) || other.videoId == videoId) &&
            (identical(other.maxMembers, maxMembers) ||
                other.maxMembers == maxMembers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, videoId, maxMembers);

  /// Create a copy of CreateRoomRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateRoomRequestImplCopyWith<_$CreateRoomRequestImpl> get copyWith =>
      __$$CreateRoomRequestImplCopyWithImpl<_$CreateRoomRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateRoomRequestImplToJson(this);
  }
}

abstract class _CreateRoomRequest implements CreateRoomRequest {
  const factory _CreateRoomRequest({
    required final String title,
    required final String videoId,
    required final int maxMembers,
  }) = _$CreateRoomRequestImpl;

  factory _CreateRoomRequest.fromJson(Map<String, dynamic> json) =
      _$CreateRoomRequestImpl.fromJson;

  @override
  String get title;
  @override
  String get videoId;
  @override
  int get maxMembers;

  /// Create a copy of CreateRoomRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateRoomRequestImplCopyWith<_$CreateRoomRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JoinRoomByCodeRequest _$JoinRoomByCodeRequestFromJson(
  Map<String, dynamic> json,
) {
  return _JoinRoomByCodeRequest.fromJson(json);
}

/// @nodoc
mixin _$JoinRoomByCodeRequest {
  String get code => throw _privateConstructorUsedError;

  /// Serializes this JoinRoomByCodeRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JoinRoomByCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JoinRoomByCodeRequestCopyWith<JoinRoomByCodeRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JoinRoomByCodeRequestCopyWith<$Res> {
  factory $JoinRoomByCodeRequestCopyWith(
    JoinRoomByCodeRequest value,
    $Res Function(JoinRoomByCodeRequest) then,
  ) = _$JoinRoomByCodeRequestCopyWithImpl<$Res, JoinRoomByCodeRequest>;
  @useResult
  $Res call({String code});
}

/// @nodoc
class _$JoinRoomByCodeRequestCopyWithImpl<
  $Res,
  $Val extends JoinRoomByCodeRequest
>
    implements $JoinRoomByCodeRequestCopyWith<$Res> {
  _$JoinRoomByCodeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JoinRoomByCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null}) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JoinRoomByCodeRequestImplCopyWith<$Res>
    implements $JoinRoomByCodeRequestCopyWith<$Res> {
  factory _$$JoinRoomByCodeRequestImplCopyWith(
    _$JoinRoomByCodeRequestImpl value,
    $Res Function(_$JoinRoomByCodeRequestImpl) then,
  ) = __$$JoinRoomByCodeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code});
}

/// @nodoc
class __$$JoinRoomByCodeRequestImplCopyWithImpl<$Res>
    extends
        _$JoinRoomByCodeRequestCopyWithImpl<$Res, _$JoinRoomByCodeRequestImpl>
    implements _$$JoinRoomByCodeRequestImplCopyWith<$Res> {
  __$$JoinRoomByCodeRequestImplCopyWithImpl(
    _$JoinRoomByCodeRequestImpl _value,
    $Res Function(_$JoinRoomByCodeRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JoinRoomByCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null}) {
    return _then(
      _$JoinRoomByCodeRequestImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JoinRoomByCodeRequestImpl implements _JoinRoomByCodeRequest {
  const _$JoinRoomByCodeRequestImpl({required this.code});

  factory _$JoinRoomByCodeRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$JoinRoomByCodeRequestImplFromJson(json);

  @override
  final String code;

  @override
  String toString() {
    return 'JoinRoomByCodeRequest(code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JoinRoomByCodeRequestImpl &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code);

  /// Create a copy of JoinRoomByCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JoinRoomByCodeRequestImplCopyWith<_$JoinRoomByCodeRequestImpl>
  get copyWith =>
      __$$JoinRoomByCodeRequestImplCopyWithImpl<_$JoinRoomByCodeRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$JoinRoomByCodeRequestImplToJson(this);
  }
}

abstract class _JoinRoomByCodeRequest implements JoinRoomByCodeRequest {
  const factory _JoinRoomByCodeRequest({required final String code}) =
      _$JoinRoomByCodeRequestImpl;

  factory _JoinRoomByCodeRequest.fromJson(Map<String, dynamic> json) =
      _$JoinRoomByCodeRequestImpl.fromJson;

  @override
  String get code;

  /// Create a copy of JoinRoomByCodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JoinRoomByCodeRequestImplCopyWith<_$JoinRoomByCodeRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

UpdatePlaybackRequest _$UpdatePlaybackRequestFromJson(
  Map<String, dynamic> json,
) {
  return _UpdatePlaybackRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdatePlaybackRequest {
  double get positionSeconds => throw _privateConstructorUsedError;
  bool get isPlaying => throw _privateConstructorUsedError;

  /// Serializes this UpdatePlaybackRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdatePlaybackRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdatePlaybackRequestCopyWith<UpdatePlaybackRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdatePlaybackRequestCopyWith<$Res> {
  factory $UpdatePlaybackRequestCopyWith(
    UpdatePlaybackRequest value,
    $Res Function(UpdatePlaybackRequest) then,
  ) = _$UpdatePlaybackRequestCopyWithImpl<$Res, UpdatePlaybackRequest>;
  @useResult
  $Res call({double positionSeconds, bool isPlaying});
}

/// @nodoc
class _$UpdatePlaybackRequestCopyWithImpl<
  $Res,
  $Val extends UpdatePlaybackRequest
>
    implements $UpdatePlaybackRequestCopyWith<$Res> {
  _$UpdatePlaybackRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdatePlaybackRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? positionSeconds = null, Object? isPlaying = null}) {
    return _then(
      _value.copyWith(
            positionSeconds: null == positionSeconds
                ? _value.positionSeconds
                : positionSeconds // ignore: cast_nullable_to_non_nullable
                      as double,
            isPlaying: null == isPlaying
                ? _value.isPlaying
                : isPlaying // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UpdatePlaybackRequestImplCopyWith<$Res>
    implements $UpdatePlaybackRequestCopyWith<$Res> {
  factory _$$UpdatePlaybackRequestImplCopyWith(
    _$UpdatePlaybackRequestImpl value,
    $Res Function(_$UpdatePlaybackRequestImpl) then,
  ) = __$$UpdatePlaybackRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double positionSeconds, bool isPlaying});
}

/// @nodoc
class __$$UpdatePlaybackRequestImplCopyWithImpl<$Res>
    extends
        _$UpdatePlaybackRequestCopyWithImpl<$Res, _$UpdatePlaybackRequestImpl>
    implements _$$UpdatePlaybackRequestImplCopyWith<$Res> {
  __$$UpdatePlaybackRequestImplCopyWithImpl(
    _$UpdatePlaybackRequestImpl _value,
    $Res Function(_$UpdatePlaybackRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdatePlaybackRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? positionSeconds = null, Object? isPlaying = null}) {
    return _then(
      _$UpdatePlaybackRequestImpl(
        positionSeconds: null == positionSeconds
            ? _value.positionSeconds
            : positionSeconds // ignore: cast_nullable_to_non_nullable
                  as double,
        isPlaying: null == isPlaying
            ? _value.isPlaying
            : isPlaying // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdatePlaybackRequestImpl implements _UpdatePlaybackRequest {
  const _$UpdatePlaybackRequestImpl({
    required this.positionSeconds,
    required this.isPlaying,
  });

  factory _$UpdatePlaybackRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdatePlaybackRequestImplFromJson(json);

  @override
  final double positionSeconds;
  @override
  final bool isPlaying;

  @override
  String toString() {
    return 'UpdatePlaybackRequest(positionSeconds: $positionSeconds, isPlaying: $isPlaying)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdatePlaybackRequestImpl &&
            (identical(other.positionSeconds, positionSeconds) ||
                other.positionSeconds == positionSeconds) &&
            (identical(other.isPlaying, isPlaying) ||
                other.isPlaying == isPlaying));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, positionSeconds, isPlaying);

  /// Create a copy of UpdatePlaybackRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdatePlaybackRequestImplCopyWith<_$UpdatePlaybackRequestImpl>
  get copyWith =>
      __$$UpdatePlaybackRequestImplCopyWithImpl<_$UpdatePlaybackRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdatePlaybackRequestImplToJson(this);
  }
}

abstract class _UpdatePlaybackRequest implements UpdatePlaybackRequest {
  const factory _UpdatePlaybackRequest({
    required final double positionSeconds,
    required final bool isPlaying,
  }) = _$UpdatePlaybackRequestImpl;

  factory _UpdatePlaybackRequest.fromJson(Map<String, dynamic> json) =
      _$UpdatePlaybackRequestImpl.fromJson;

  @override
  double get positionSeconds;
  @override
  bool get isPlaying;

  /// Create a copy of UpdatePlaybackRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdatePlaybackRequestImplCopyWith<_$UpdatePlaybackRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

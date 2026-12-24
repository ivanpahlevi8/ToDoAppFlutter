// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'todo_summary_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ToDoSummary {
  int get numToDo => throw _privateConstructorUsedError;
  int get toDoOnCreated => throw _privateConstructorUsedError;
  int get toDoOnGoing => throw _privateConstructorUsedError;
  int get toDoOnFinished => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ToDoSummaryCopyWith<ToDoSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ToDoSummaryCopyWith<$Res> {
  factory $ToDoSummaryCopyWith(
          ToDoSummary value, $Res Function(ToDoSummary) then) =
      _$ToDoSummaryCopyWithImpl<$Res, ToDoSummary>;
  @useResult
  $Res call(
      {int numToDo, int toDoOnCreated, int toDoOnGoing, int toDoOnFinished});
}

/// @nodoc
class _$ToDoSummaryCopyWithImpl<$Res, $Val extends ToDoSummary>
    implements $ToDoSummaryCopyWith<$Res> {
  _$ToDoSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? numToDo = null,
    Object? toDoOnCreated = null,
    Object? toDoOnGoing = null,
    Object? toDoOnFinished = null,
  }) {
    return _then(_value.copyWith(
      numToDo: null == numToDo
          ? _value.numToDo
          : numToDo // ignore: cast_nullable_to_non_nullable
              as int,
      toDoOnCreated: null == toDoOnCreated
          ? _value.toDoOnCreated
          : toDoOnCreated // ignore: cast_nullable_to_non_nullable
              as int,
      toDoOnGoing: null == toDoOnGoing
          ? _value.toDoOnGoing
          : toDoOnGoing // ignore: cast_nullable_to_non_nullable
              as int,
      toDoOnFinished: null == toDoOnFinished
          ? _value.toDoOnFinished
          : toDoOnFinished // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ToDoSummaryImplCopyWith<$Res>
    implements $ToDoSummaryCopyWith<$Res> {
  factory _$$ToDoSummaryImplCopyWith(
          _$ToDoSummaryImpl value, $Res Function(_$ToDoSummaryImpl) then) =
      __$$ToDoSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int numToDo, int toDoOnCreated, int toDoOnGoing, int toDoOnFinished});
}

/// @nodoc
class __$$ToDoSummaryImplCopyWithImpl<$Res>
    extends _$ToDoSummaryCopyWithImpl<$Res, _$ToDoSummaryImpl>
    implements _$$ToDoSummaryImplCopyWith<$Res> {
  __$$ToDoSummaryImplCopyWithImpl(
      _$ToDoSummaryImpl _value, $Res Function(_$ToDoSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? numToDo = null,
    Object? toDoOnCreated = null,
    Object? toDoOnGoing = null,
    Object? toDoOnFinished = null,
  }) {
    return _then(_$ToDoSummaryImpl(
      numToDo: null == numToDo
          ? _value.numToDo
          : numToDo // ignore: cast_nullable_to_non_nullable
              as int,
      toDoOnCreated: null == toDoOnCreated
          ? _value.toDoOnCreated
          : toDoOnCreated // ignore: cast_nullable_to_non_nullable
              as int,
      toDoOnGoing: null == toDoOnGoing
          ? _value.toDoOnGoing
          : toDoOnGoing // ignore: cast_nullable_to_non_nullable
              as int,
      toDoOnFinished: null == toDoOnFinished
          ? _value.toDoOnFinished
          : toDoOnFinished // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ToDoSummaryImpl implements _ToDoSummary {
  _$ToDoSummaryImpl(
      {required this.numToDo,
      required this.toDoOnCreated,
      required this.toDoOnGoing,
      required this.toDoOnFinished});

  @override
  final int numToDo;
  @override
  final int toDoOnCreated;
  @override
  final int toDoOnGoing;
  @override
  final int toDoOnFinished;

  @override
  String toString() {
    return 'ToDoSummary(numToDo: $numToDo, toDoOnCreated: $toDoOnCreated, toDoOnGoing: $toDoOnGoing, toDoOnFinished: $toDoOnFinished)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToDoSummaryImpl &&
            (identical(other.numToDo, numToDo) || other.numToDo == numToDo) &&
            (identical(other.toDoOnCreated, toDoOnCreated) ||
                other.toDoOnCreated == toDoOnCreated) &&
            (identical(other.toDoOnGoing, toDoOnGoing) ||
                other.toDoOnGoing == toDoOnGoing) &&
            (identical(other.toDoOnFinished, toDoOnFinished) ||
                other.toDoOnFinished == toDoOnFinished));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, numToDo, toDoOnCreated, toDoOnGoing, toDoOnFinished);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ToDoSummaryImplCopyWith<_$ToDoSummaryImpl> get copyWith =>
      __$$ToDoSummaryImplCopyWithImpl<_$ToDoSummaryImpl>(this, _$identity);
}

abstract class _ToDoSummary implements ToDoSummary {
  factory _ToDoSummary(
      {required final int numToDo,
      required final int toDoOnCreated,
      required final int toDoOnGoing,
      required final int toDoOnFinished}) = _$ToDoSummaryImpl;

  @override
  int get numToDo;
  @override
  int get toDoOnCreated;
  @override
  int get toDoOnGoing;
  @override
  int get toDoOnFinished;
  @override
  @JsonKey(ignore: true)
  _$$ToDoSummaryImplCopyWith<_$ToDoSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

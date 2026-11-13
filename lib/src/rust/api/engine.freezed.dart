// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engine.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TableConfig {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TableConfig);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TableConfig()';
  }
}

/// @nodoc
class $TableConfigCopyWith<$Res> {
  $TableConfigCopyWith(TableConfig _, $Res Function(TableConfig) __);
}

/// Adds pattern-matching-related methods to [TableConfig].
extension TableConfigPatterns on TableConfig {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TableConfig_All value)? all,
    TResult Function(TableConfig_None value)? none,
    TResult Function(TableConfig_Some value)? some,
    TResult Function(TableConfig_Exclude value)? exclude,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TableConfig_All() when all != null:
        return all(_that);
      case TableConfig_None() when none != null:
        return none(_that);
      case TableConfig_Some() when some != null:
        return some(_that);
      case TableConfig_Exclude() when exclude != null:
        return exclude(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TableConfig_All value) all,
    required TResult Function(TableConfig_None value) none,
    required TResult Function(TableConfig_Some value) some,
    required TResult Function(TableConfig_Exclude value) exclude,
  }) {
    final _that = this;
    switch (_that) {
      case TableConfig_All():
        return all(_that);
      case TableConfig_None():
        return none(_that);
      case TableConfig_Some():
        return some(_that);
      case TableConfig_Exclude():
        return exclude(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TableConfig_All value)? all,
    TResult? Function(TableConfig_None value)? none,
    TResult? Function(TableConfig_Some value)? some,
    TResult? Function(TableConfig_Exclude value)? exclude,
  }) {
    final _that = this;
    switch (_that) {
      case TableConfig_All() when all != null:
        return all(_that);
      case TableConfig_None() when none != null:
        return none(_that);
      case TableConfig_Some() when some != null:
        return some(_that);
      case TableConfig_Exclude() when exclude != null:
        return exclude(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? all,
    TResult Function()? none,
    TResult Function(List<String> field0)? some,
    TResult Function(ExcludedTables field0)? exclude,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TableConfig_All() when all != null:
        return all();
      case TableConfig_None() when none != null:
        return none();
      case TableConfig_Some() when some != null:
        return some(_that.field0);
      case TableConfig_Exclude() when exclude != null:
        return exclude(_that.field0);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() all,
    required TResult Function() none,
    required TResult Function(List<String> field0) some,
    required TResult Function(ExcludedTables field0) exclude,
  }) {
    final _that = this;
    switch (_that) {
      case TableConfig_All():
        return all();
      case TableConfig_None():
        return none();
      case TableConfig_Some():
        return some(_that.field0);
      case TableConfig_Exclude():
        return exclude(_that.field0);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? all,
    TResult? Function()? none,
    TResult? Function(List<String> field0)? some,
    TResult? Function(ExcludedTables field0)? exclude,
  }) {
    final _that = this;
    switch (_that) {
      case TableConfig_All() when all != null:
        return all();
      case TableConfig_None() when none != null:
        return none();
      case TableConfig_Some() when some != null:
        return some(_that.field0);
      case TableConfig_Exclude() when exclude != null:
        return exclude(_that.field0);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TableConfig_All extends TableConfig {
  const TableConfig_All() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TableConfig_All);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TableConfig.all()';
  }
}

/// @nodoc

class TableConfig_None extends TableConfig {
  const TableConfig_None() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TableConfig_None);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TableConfig.none()';
  }
}

/// @nodoc

class TableConfig_Some extends TableConfig {
  const TableConfig_Some(final List<String> field0)
      : _field0 = field0,
        super._();

  final List<String> _field0;
  List<String> get field0 {
    if (_field0 is EqualUnmodifiableListView) return _field0;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_field0);
  }

  /// Create a copy of TableConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TableConfig_SomeCopyWith<TableConfig_Some> get copyWith =>
      _$TableConfig_SomeCopyWithImpl<TableConfig_Some>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TableConfig_Some &&
            const DeepCollectionEquality().equals(other._field0, _field0));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_field0));

  @override
  String toString() {
    return 'TableConfig.some(field0: $field0)';
  }
}

/// @nodoc
abstract mixin class $TableConfig_SomeCopyWith<$Res>
    implements $TableConfigCopyWith<$Res> {
  factory $TableConfig_SomeCopyWith(
          TableConfig_Some value, $Res Function(TableConfig_Some) _then) =
      _$TableConfig_SomeCopyWithImpl;
  @useResult
  $Res call({List<String> field0});
}

/// @nodoc
class _$TableConfig_SomeCopyWithImpl<$Res>
    implements $TableConfig_SomeCopyWith<$Res> {
  _$TableConfig_SomeCopyWithImpl(this._self, this._then);

  final TableConfig_Some _self;
  final $Res Function(TableConfig_Some) _then;

  /// Create a copy of TableConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? field0 = null,
  }) {
    return _then(TableConfig_Some(
      null == field0
          ? _self._field0
          : field0 // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class TableConfig_Exclude extends TableConfig {
  const TableConfig_Exclude(this.field0) : super._();

  final ExcludedTables field0;

  /// Create a copy of TableConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TableConfig_ExcludeCopyWith<TableConfig_Exclude> get copyWith =>
      _$TableConfig_ExcludeCopyWithImpl<TableConfig_Exclude>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TableConfig_Exclude &&
            (identical(other.field0, field0) || other.field0 == field0));
  }

  @override
  int get hashCode => Object.hash(runtimeType, field0);

  @override
  String toString() {
    return 'TableConfig.exclude(field0: $field0)';
  }
}

/// @nodoc
abstract mixin class $TableConfig_ExcludeCopyWith<$Res>
    implements $TableConfigCopyWith<$Res> {
  factory $TableConfig_ExcludeCopyWith(
          TableConfig_Exclude value, $Res Function(TableConfig_Exclude) _then) =
      _$TableConfig_ExcludeCopyWithImpl;
  @useResult
  $Res call({ExcludedTables field0});
}

/// @nodoc
class _$TableConfig_ExcludeCopyWithImpl<$Res>
    implements $TableConfig_ExcludeCopyWith<$Res> {
  _$TableConfig_ExcludeCopyWithImpl(this._self, this._then);

  final TableConfig_Exclude _self;
  final $Res Function(TableConfig_Exclude) _then;

  /// Create a copy of TableConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? field0 = null,
  }) {
    return _then(TableConfig_Exclude(
      null == field0
          ? _self.field0
          : field0 // ignore: cast_nullable_to_non_nullable
              as ExcludedTables,
    ));
  }
}

// dart format on

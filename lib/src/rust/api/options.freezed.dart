// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CapabilitiesConfig {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CapabilitiesConfig);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CapabilitiesConfig()';
  }
}

/// @nodoc
class $CapabilitiesConfigCopyWith<$Res> {
  $CapabilitiesConfigCopyWith(
      CapabilitiesConfig _, $Res Function(CapabilitiesConfig) __);
}

/// Adds pattern-matching-related methods to [CapabilitiesConfig].
extension CapabilitiesConfigPatterns on CapabilitiesConfig {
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
    TResult Function(CapabilitiesConfig_Bool value)? bool,
    TResult Function(CapabilitiesConfig_Capabilities value)? capabilities,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CapabilitiesConfig_Bool() when bool != null:
        return bool(_that);
      case CapabilitiesConfig_Capabilities() when capabilities != null:
        return capabilities(_that);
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
    required TResult Function(CapabilitiesConfig_Bool value) bool,
    required TResult Function(CapabilitiesConfig_Capabilities value)
        capabilities,
  }) {
    final _that = this;
    switch (_that) {
      case CapabilitiesConfig_Bool():
        return bool(_that);
      case CapabilitiesConfig_Capabilities():
        return capabilities(_that);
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
    TResult? Function(CapabilitiesConfig_Bool value)? bool,
    TResult? Function(CapabilitiesConfig_Capabilities value)? capabilities,
  }) {
    final _that = this;
    switch (_that) {
      case CapabilitiesConfig_Bool() when bool != null:
        return bool(_that);
      case CapabilitiesConfig_Capabilities() when capabilities != null:
        return capabilities(_that);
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
    TResult Function(bool field0)? bool,
    TResult Function(
            bool? scripting,
            bool? guestAccess,
            bool? liveQueryNotifications,
            Targets? functions,
            Targets? networkTargets)?
        capabilities,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CapabilitiesConfig_Bool() when bool != null:
        return bool(_that.field0);
      case CapabilitiesConfig_Capabilities() when capabilities != null:
        return capabilities(
            _that.scripting,
            _that.guestAccess,
            _that.liveQueryNotifications,
            _that.functions,
            _that.networkTargets);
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
    required TResult Function(bool field0) bool,
    required TResult Function(
            bool? scripting,
            bool? guestAccess,
            bool? liveQueryNotifications,
            Targets? functions,
            Targets? networkTargets)
        capabilities,
  }) {
    final _that = this;
    switch (_that) {
      case CapabilitiesConfig_Bool():
        return bool(_that.field0);
      case CapabilitiesConfig_Capabilities():
        return capabilities(
            _that.scripting,
            _that.guestAccess,
            _that.liveQueryNotifications,
            _that.functions,
            _that.networkTargets);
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
    TResult? Function(bool field0)? bool,
    TResult? Function(
            bool? scripting,
            bool? guestAccess,
            bool? liveQueryNotifications,
            Targets? functions,
            Targets? networkTargets)?
        capabilities,
  }) {
    final _that = this;
    switch (_that) {
      case CapabilitiesConfig_Bool() when bool != null:
        return bool(_that.field0);
      case CapabilitiesConfig_Capabilities() when capabilities != null:
        return capabilities(
            _that.scripting,
            _that.guestAccess,
            _that.liveQueryNotifications,
            _that.functions,
            _that.networkTargets);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CapabilitiesConfig_Bool extends CapabilitiesConfig {
  const CapabilitiesConfig_Bool(this.field0) : super._();

  final bool field0;

  /// Create a copy of CapabilitiesConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CapabilitiesConfig_BoolCopyWith<CapabilitiesConfig_Bool> get copyWith =>
      _$CapabilitiesConfig_BoolCopyWithImpl<CapabilitiesConfig_Bool>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CapabilitiesConfig_Bool &&
            (identical(other.field0, field0) || other.field0 == field0));
  }

  @override
  int get hashCode => Object.hash(runtimeType, field0);

  @override
  String toString() {
    return 'CapabilitiesConfig.bool(field0: $field0)';
  }
}

/// @nodoc
abstract mixin class $CapabilitiesConfig_BoolCopyWith<$Res>
    implements $CapabilitiesConfigCopyWith<$Res> {
  factory $CapabilitiesConfig_BoolCopyWith(CapabilitiesConfig_Bool value,
          $Res Function(CapabilitiesConfig_Bool) _then) =
      _$CapabilitiesConfig_BoolCopyWithImpl;
  @useResult
  $Res call({bool field0});
}

/// @nodoc
class _$CapabilitiesConfig_BoolCopyWithImpl<$Res>
    implements $CapabilitiesConfig_BoolCopyWith<$Res> {
  _$CapabilitiesConfig_BoolCopyWithImpl(this._self, this._then);

  final CapabilitiesConfig_Bool _self;
  final $Res Function(CapabilitiesConfig_Bool) _then;

  /// Create a copy of CapabilitiesConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? field0 = null,
  }) {
    return _then(CapabilitiesConfig_Bool(
      null == field0
          ? _self.field0
          : field0 // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class CapabilitiesConfig_Capabilities extends CapabilitiesConfig {
  const CapabilitiesConfig_Capabilities(
      {this.scripting,
      this.guestAccess,
      this.liveQueryNotifications,
      this.functions,
      this.networkTargets})
      : super._();

  final bool? scripting;
  final bool? guestAccess;
  final bool? liveQueryNotifications;
  final Targets? functions;
  final Targets? networkTargets;

  /// Create a copy of CapabilitiesConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CapabilitiesConfig_CapabilitiesCopyWith<CapabilitiesConfig_Capabilities>
      get copyWith => _$CapabilitiesConfig_CapabilitiesCopyWithImpl<
          CapabilitiesConfig_Capabilities>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CapabilitiesConfig_Capabilities &&
            (identical(other.scripting, scripting) ||
                other.scripting == scripting) &&
            (identical(other.guestAccess, guestAccess) ||
                other.guestAccess == guestAccess) &&
            (identical(other.liveQueryNotifications, liveQueryNotifications) ||
                other.liveQueryNotifications == liveQueryNotifications) &&
            (identical(other.functions, functions) ||
                other.functions == functions) &&
            (identical(other.networkTargets, networkTargets) ||
                other.networkTargets == networkTargets));
  }

  @override
  int get hashCode => Object.hash(runtimeType, scripting, guestAccess,
      liveQueryNotifications, functions, networkTargets);

  @override
  String toString() {
    return 'CapabilitiesConfig.capabilities(scripting: $scripting, guestAccess: $guestAccess, liveQueryNotifications: $liveQueryNotifications, functions: $functions, networkTargets: $networkTargets)';
  }
}

/// @nodoc
abstract mixin class $CapabilitiesConfig_CapabilitiesCopyWith<$Res>
    implements $CapabilitiesConfigCopyWith<$Res> {
  factory $CapabilitiesConfig_CapabilitiesCopyWith(
          CapabilitiesConfig_Capabilities value,
          $Res Function(CapabilitiesConfig_Capabilities) _then) =
      _$CapabilitiesConfig_CapabilitiesCopyWithImpl;
  @useResult
  $Res call(
      {bool? scripting,
      bool? guestAccess,
      bool? liveQueryNotifications,
      Targets? functions,
      Targets? networkTargets});

  $TargetsCopyWith<$Res>? get functions;
  $TargetsCopyWith<$Res>? get networkTargets;
}

/// @nodoc
class _$CapabilitiesConfig_CapabilitiesCopyWithImpl<$Res>
    implements $CapabilitiesConfig_CapabilitiesCopyWith<$Res> {
  _$CapabilitiesConfig_CapabilitiesCopyWithImpl(this._self, this._then);

  final CapabilitiesConfig_Capabilities _self;
  final $Res Function(CapabilitiesConfig_Capabilities) _then;

  /// Create a copy of CapabilitiesConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? scripting = freezed,
    Object? guestAccess = freezed,
    Object? liveQueryNotifications = freezed,
    Object? functions = freezed,
    Object? networkTargets = freezed,
  }) {
    return _then(CapabilitiesConfig_Capabilities(
      scripting: freezed == scripting
          ? _self.scripting
          : scripting // ignore: cast_nullable_to_non_nullable
              as bool?,
      guestAccess: freezed == guestAccess
          ? _self.guestAccess
          : guestAccess // ignore: cast_nullable_to_non_nullable
              as bool?,
      liveQueryNotifications: freezed == liveQueryNotifications
          ? _self.liveQueryNotifications
          : liveQueryNotifications // ignore: cast_nullable_to_non_nullable
              as bool?,
      functions: freezed == functions
          ? _self.functions
          : functions // ignore: cast_nullable_to_non_nullable
              as Targets?,
      networkTargets: freezed == networkTargets
          ? _self.networkTargets
          : networkTargets // ignore: cast_nullable_to_non_nullable
              as Targets?,
    ));
  }

  /// Create a copy of CapabilitiesConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TargetsCopyWith<$Res>? get functions {
    if (_self.functions == null) {
      return null;
    }

    return $TargetsCopyWith<$Res>(_self.functions!, (value) {
      return _then(_self.copyWith(functions: value));
    });
  }

  /// Create a copy of CapabilitiesConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TargetsCopyWith<$Res>? get networkTargets {
    if (_self.networkTargets == null) {
      return null;
    }

    return $TargetsCopyWith<$Res>(_self.networkTargets!, (value) {
      return _then(_self.copyWith(networkTargets: value));
    });
  }
}

/// @nodoc
mixin _$Targets {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Targets);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'Targets()';
  }
}

/// @nodoc
class $TargetsCopyWith<$Res> {
  $TargetsCopyWith(Targets _, $Res Function(Targets) __);
}

/// Adds pattern-matching-related methods to [Targets].
extension TargetsPatterns on Targets {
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
    TResult Function(Targets_Bool value)? bool,
    TResult Function(Targets_Array value)? array,
    TResult Function(Targets_Config value)? config,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Targets_Bool() when bool != null:
        return bool(_that);
      case Targets_Array() when array != null:
        return array(_that);
      case Targets_Config() when config != null:
        return config(_that);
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
    required TResult Function(Targets_Bool value) bool,
    required TResult Function(Targets_Array value) array,
    required TResult Function(Targets_Config value) config,
  }) {
    final _that = this;
    switch (_that) {
      case Targets_Bool():
        return bool(_that);
      case Targets_Array():
        return array(_that);
      case Targets_Config():
        return config(_that);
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
    TResult? Function(Targets_Bool value)? bool,
    TResult? Function(Targets_Array value)? array,
    TResult? Function(Targets_Config value)? config,
  }) {
    final _that = this;
    switch (_that) {
      case Targets_Bool() when bool != null:
        return bool(_that);
      case Targets_Array() when array != null:
        return array(_that);
      case Targets_Config() when config != null:
        return config(_that);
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
    TResult Function(bool field0)? bool,
    TResult Function(Set<String> field0)? array,
    TResult Function(TargetsConfig? allow, TargetsConfig? deny)? config,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Targets_Bool() when bool != null:
        return bool(_that.field0);
      case Targets_Array() when array != null:
        return array(_that.field0);
      case Targets_Config() when config != null:
        return config(_that.allow, _that.deny);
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
    required TResult Function(bool field0) bool,
    required TResult Function(Set<String> field0) array,
    required TResult Function(TargetsConfig? allow, TargetsConfig? deny) config,
  }) {
    final _that = this;
    switch (_that) {
      case Targets_Bool():
        return bool(_that.field0);
      case Targets_Array():
        return array(_that.field0);
      case Targets_Config():
        return config(_that.allow, _that.deny);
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
    TResult? Function(bool field0)? bool,
    TResult? Function(Set<String> field0)? array,
    TResult? Function(TargetsConfig? allow, TargetsConfig? deny)? config,
  }) {
    final _that = this;
    switch (_that) {
      case Targets_Bool() when bool != null:
        return bool(_that.field0);
      case Targets_Array() when array != null:
        return array(_that.field0);
      case Targets_Config() when config != null:
        return config(_that.allow, _that.deny);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Targets_Bool extends Targets {
  const Targets_Bool(this.field0) : super._();

  final bool field0;

  /// Create a copy of Targets
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $Targets_BoolCopyWith<Targets_Bool> get copyWith =>
      _$Targets_BoolCopyWithImpl<Targets_Bool>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Targets_Bool &&
            (identical(other.field0, field0) || other.field0 == field0));
  }

  @override
  int get hashCode => Object.hash(runtimeType, field0);

  @override
  String toString() {
    return 'Targets.bool(field0: $field0)';
  }
}

/// @nodoc
abstract mixin class $Targets_BoolCopyWith<$Res>
    implements $TargetsCopyWith<$Res> {
  factory $Targets_BoolCopyWith(
          Targets_Bool value, $Res Function(Targets_Bool) _then) =
      _$Targets_BoolCopyWithImpl;
  @useResult
  $Res call({bool field0});
}

/// @nodoc
class _$Targets_BoolCopyWithImpl<$Res> implements $Targets_BoolCopyWith<$Res> {
  _$Targets_BoolCopyWithImpl(this._self, this._then);

  final Targets_Bool _self;
  final $Res Function(Targets_Bool) _then;

  /// Create a copy of Targets
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? field0 = null,
  }) {
    return _then(Targets_Bool(
      null == field0
          ? _self.field0
          : field0 // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class Targets_Array extends Targets {
  const Targets_Array(final Set<String> field0)
      : _field0 = field0,
        super._();

  final Set<String> _field0;
  Set<String> get field0 {
    if (_field0 is EqualUnmodifiableSetView) return _field0;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_field0);
  }

  /// Create a copy of Targets
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $Targets_ArrayCopyWith<Targets_Array> get copyWith =>
      _$Targets_ArrayCopyWithImpl<Targets_Array>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Targets_Array &&
            const DeepCollectionEquality().equals(other._field0, _field0));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_field0));

  @override
  String toString() {
    return 'Targets.array(field0: $field0)';
  }
}

/// @nodoc
abstract mixin class $Targets_ArrayCopyWith<$Res>
    implements $TargetsCopyWith<$Res> {
  factory $Targets_ArrayCopyWith(
          Targets_Array value, $Res Function(Targets_Array) _then) =
      _$Targets_ArrayCopyWithImpl;
  @useResult
  $Res call({Set<String> field0});
}

/// @nodoc
class _$Targets_ArrayCopyWithImpl<$Res>
    implements $Targets_ArrayCopyWith<$Res> {
  _$Targets_ArrayCopyWithImpl(this._self, this._then);

  final Targets_Array _self;
  final $Res Function(Targets_Array) _then;

  /// Create a copy of Targets
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? field0 = null,
  }) {
    return _then(Targets_Array(
      null == field0
          ? _self._field0
          : field0 // ignore: cast_nullable_to_non_nullable
              as Set<String>,
    ));
  }
}

/// @nodoc

class Targets_Config extends Targets {
  const Targets_Config({this.allow, this.deny}) : super._();

  final TargetsConfig? allow;
  final TargetsConfig? deny;

  /// Create a copy of Targets
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $Targets_ConfigCopyWith<Targets_Config> get copyWith =>
      _$Targets_ConfigCopyWithImpl<Targets_Config>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Targets_Config &&
            (identical(other.allow, allow) || other.allow == allow) &&
            (identical(other.deny, deny) || other.deny == deny));
  }

  @override
  int get hashCode => Object.hash(runtimeType, allow, deny);

  @override
  String toString() {
    return 'Targets.config(allow: $allow, deny: $deny)';
  }
}

/// @nodoc
abstract mixin class $Targets_ConfigCopyWith<$Res>
    implements $TargetsCopyWith<$Res> {
  factory $Targets_ConfigCopyWith(
          Targets_Config value, $Res Function(Targets_Config) _then) =
      _$Targets_ConfigCopyWithImpl;
  @useResult
  $Res call({TargetsConfig? allow, TargetsConfig? deny});

  $TargetsConfigCopyWith<$Res>? get allow;
  $TargetsConfigCopyWith<$Res>? get deny;
}

/// @nodoc
class _$Targets_ConfigCopyWithImpl<$Res>
    implements $Targets_ConfigCopyWith<$Res> {
  _$Targets_ConfigCopyWithImpl(this._self, this._then);

  final Targets_Config _self;
  final $Res Function(Targets_Config) _then;

  /// Create a copy of Targets
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? allow = freezed,
    Object? deny = freezed,
  }) {
    return _then(Targets_Config(
      allow: freezed == allow
          ? _self.allow
          : allow // ignore: cast_nullable_to_non_nullable
              as TargetsConfig?,
      deny: freezed == deny
          ? _self.deny
          : deny // ignore: cast_nullable_to_non_nullable
              as TargetsConfig?,
    ));
  }

  /// Create a copy of Targets
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TargetsConfigCopyWith<$Res>? get allow {
    if (_self.allow == null) {
      return null;
    }

    return $TargetsConfigCopyWith<$Res>(_self.allow!, (value) {
      return _then(_self.copyWith(allow: value));
    });
  }

  /// Create a copy of Targets
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TargetsConfigCopyWith<$Res>? get deny {
    if (_self.deny == null) {
      return null;
    }

    return $TargetsConfigCopyWith<$Res>(_self.deny!, (value) {
      return _then(_self.copyWith(deny: value));
    });
  }
}

/// @nodoc
mixin _$TargetsConfig {
  Object get field0;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TargetsConfig &&
            const DeepCollectionEquality().equals(other.field0, field0));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(field0));

  @override
  String toString() {
    return 'TargetsConfig(field0: $field0)';
  }
}

/// @nodoc
class $TargetsConfigCopyWith<$Res> {
  $TargetsConfigCopyWith(TargetsConfig _, $Res Function(TargetsConfig) __);
}

/// Adds pattern-matching-related methods to [TargetsConfig].
extension TargetsConfigPatterns on TargetsConfig {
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
    TResult Function(TargetsConfig_Bool value)? bool,
    TResult Function(TargetsConfig_Array value)? array,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TargetsConfig_Bool() when bool != null:
        return bool(_that);
      case TargetsConfig_Array() when array != null:
        return array(_that);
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
    required TResult Function(TargetsConfig_Bool value) bool,
    required TResult Function(TargetsConfig_Array value) array,
  }) {
    final _that = this;
    switch (_that) {
      case TargetsConfig_Bool():
        return bool(_that);
      case TargetsConfig_Array():
        return array(_that);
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
    TResult? Function(TargetsConfig_Bool value)? bool,
    TResult? Function(TargetsConfig_Array value)? array,
  }) {
    final _that = this;
    switch (_that) {
      case TargetsConfig_Bool() when bool != null:
        return bool(_that);
      case TargetsConfig_Array() when array != null:
        return array(_that);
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
    TResult Function(bool field0)? bool,
    TResult Function(Set<String> field0)? array,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TargetsConfig_Bool() when bool != null:
        return bool(_that.field0);
      case TargetsConfig_Array() when array != null:
        return array(_that.field0);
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
    required TResult Function(bool field0) bool,
    required TResult Function(Set<String> field0) array,
  }) {
    final _that = this;
    switch (_that) {
      case TargetsConfig_Bool():
        return bool(_that.field0);
      case TargetsConfig_Array():
        return array(_that.field0);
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
    TResult? Function(bool field0)? bool,
    TResult? Function(Set<String> field0)? array,
  }) {
    final _that = this;
    switch (_that) {
      case TargetsConfig_Bool() when bool != null:
        return bool(_that.field0);
      case TargetsConfig_Array() when array != null:
        return array(_that.field0);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TargetsConfig_Bool extends TargetsConfig {
  const TargetsConfig_Bool(this.field0) : super._();

  @override
  final bool field0;

  /// Create a copy of TargetsConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TargetsConfig_BoolCopyWith<TargetsConfig_Bool> get copyWith =>
      _$TargetsConfig_BoolCopyWithImpl<TargetsConfig_Bool>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TargetsConfig_Bool &&
            (identical(other.field0, field0) || other.field0 == field0));
  }

  @override
  int get hashCode => Object.hash(runtimeType, field0);

  @override
  String toString() {
    return 'TargetsConfig.bool(field0: $field0)';
  }
}

/// @nodoc
abstract mixin class $TargetsConfig_BoolCopyWith<$Res>
    implements $TargetsConfigCopyWith<$Res> {
  factory $TargetsConfig_BoolCopyWith(
          TargetsConfig_Bool value, $Res Function(TargetsConfig_Bool) _then) =
      _$TargetsConfig_BoolCopyWithImpl;
  @useResult
  $Res call({bool field0});
}

/// @nodoc
class _$TargetsConfig_BoolCopyWithImpl<$Res>
    implements $TargetsConfig_BoolCopyWith<$Res> {
  _$TargetsConfig_BoolCopyWithImpl(this._self, this._then);

  final TargetsConfig_Bool _self;
  final $Res Function(TargetsConfig_Bool) _then;

  /// Create a copy of TargetsConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? field0 = null,
  }) {
    return _then(TargetsConfig_Bool(
      null == field0
          ? _self.field0
          : field0 // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class TargetsConfig_Array extends TargetsConfig {
  const TargetsConfig_Array(final Set<String> field0)
      : _field0 = field0,
        super._();

  final Set<String> _field0;
  @override
  Set<String> get field0 {
    if (_field0 is EqualUnmodifiableSetView) return _field0;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_field0);
  }

  /// Create a copy of TargetsConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TargetsConfig_ArrayCopyWith<TargetsConfig_Array> get copyWith =>
      _$TargetsConfig_ArrayCopyWithImpl<TargetsConfig_Array>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TargetsConfig_Array &&
            const DeepCollectionEquality().equals(other._field0, _field0));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_field0));

  @override
  String toString() {
    return 'TargetsConfig.array(field0: $field0)';
  }
}

/// @nodoc
abstract mixin class $TargetsConfig_ArrayCopyWith<$Res>
    implements $TargetsConfigCopyWith<$Res> {
  factory $TargetsConfig_ArrayCopyWith(
          TargetsConfig_Array value, $Res Function(TargetsConfig_Array) _then) =
      _$TargetsConfig_ArrayCopyWithImpl;
  @useResult
  $Res call({Set<String> field0});
}

/// @nodoc
class _$TargetsConfig_ArrayCopyWithImpl<$Res>
    implements $TargetsConfig_ArrayCopyWith<$Res> {
  _$TargetsConfig_ArrayCopyWithImpl(this._self, this._then);

  final TargetsConfig_Array _self;
  final $Res Function(TargetsConfig_Array) _then;

  /// Create a copy of TargetsConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? field0 = null,
  }) {
    return _then(TargetsConfig_Array(
      null == field0
          ? _self._field0
          : field0 // ignore: cast_nullable_to_non_nullable
              as Set<String>,
    ));
  }
}

// dart format on

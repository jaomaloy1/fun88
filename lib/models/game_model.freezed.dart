// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Game {
  String get name => throw _privateConstructorUsedError;
  bool get isHotPick => throw _privateConstructorUsedError;

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameCopyWith<Game> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameCopyWith<$Res> {
  factory $GameCopyWith(Game value, $Res Function(Game) then) =
      _$GameCopyWithImpl<$Res, Game>;
  @useResult
  $Res call({String name, bool isHotPick});
}

/// @nodoc
class _$GameCopyWithImpl<$Res, $Val extends Game>
    implements $GameCopyWith<$Res> {
  _$GameCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? isHotPick = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            isHotPick: null == isHotPick
                ? _value.isHotPick
                : isHotPick // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GameImplCopyWith<$Res> implements $GameCopyWith<$Res> {
  factory _$$GameImplCopyWith(
    _$GameImpl value,
    $Res Function(_$GameImpl) then,
  ) = __$$GameImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, bool isHotPick});
}

/// @nodoc
class __$$GameImplCopyWithImpl<$Res>
    extends _$GameCopyWithImpl<$Res, _$GameImpl>
    implements _$$GameImplCopyWith<$Res> {
  __$$GameImplCopyWithImpl(_$GameImpl _value, $Res Function(_$GameImpl) _then)
    : super(_value, _then);

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? isHotPick = null}) {
    return _then(
      _$GameImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        isHotPick: null == isHotPick
            ? _value.isHotPick
            : isHotPick // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$GameImpl implements _Game {
  const _$GameImpl({required this.name, required this.isHotPick});

  @override
  final String name;
  @override
  final bool isHotPick;

  @override
  String toString() {
    return 'Game(name: $name, isHotPick: $isHotPick)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isHotPick, isHotPick) ||
                other.isHotPick == isHotPick));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, isHotPick);

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameImplCopyWith<_$GameImpl> get copyWith =>
      __$$GameImplCopyWithImpl<_$GameImpl>(this, _$identity);
}

abstract class _Game implements Game {
  const factory _Game({
    required final String name,
    required final bool isHotPick,
  }) = _$GameImpl;

  @override
  String get name;
  @override
  bool get isHotPick;

  /// Create a copy of Game
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameImplCopyWith<_$GameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$GameCategory {
  String get name => throw _privateConstructorUsedError;
  List<Game> get games => throw _privateConstructorUsedError;

  /// Create a copy of GameCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameCategoryCopyWith<GameCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameCategoryCopyWith<$Res> {
  factory $GameCategoryCopyWith(
    GameCategory value,
    $Res Function(GameCategory) then,
  ) = _$GameCategoryCopyWithImpl<$Res, GameCategory>;
  @useResult
  $Res call({String name, List<Game> games});
}

/// @nodoc
class _$GameCategoryCopyWithImpl<$Res, $Val extends GameCategory>
    implements $GameCategoryCopyWith<$Res> {
  _$GameCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? games = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            games: null == games
                ? _value.games
                : games // ignore: cast_nullable_to_non_nullable
                      as List<Game>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GameCategoryImplCopyWith<$Res>
    implements $GameCategoryCopyWith<$Res> {
  factory _$$GameCategoryImplCopyWith(
    _$GameCategoryImpl value,
    $Res Function(_$GameCategoryImpl) then,
  ) = __$$GameCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, List<Game> games});
}

/// @nodoc
class __$$GameCategoryImplCopyWithImpl<$Res>
    extends _$GameCategoryCopyWithImpl<$Res, _$GameCategoryImpl>
    implements _$$GameCategoryImplCopyWith<$Res> {
  __$$GameCategoryImplCopyWithImpl(
    _$GameCategoryImpl _value,
    $Res Function(_$GameCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GameCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? games = null}) {
    return _then(
      _$GameCategoryImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        games: null == games
            ? _value._games
            : games // ignore: cast_nullable_to_non_nullable
                  as List<Game>,
      ),
    );
  }
}

/// @nodoc

class _$GameCategoryImpl implements _GameCategory {
  const _$GameCategoryImpl({
    required this.name,
    required final List<Game> games,
  }) : _games = games;

  @override
  final String name;
  final List<Game> _games;
  @override
  List<Game> get games {
    if (_games is EqualUnmodifiableListView) return _games;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_games);
  }

  @override
  String toString() {
    return 'GameCategory(name: $name, games: $games)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameCategoryImpl &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._games, _games));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    const DeepCollectionEquality().hash(_games),
  );

  /// Create a copy of GameCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameCategoryImplCopyWith<_$GameCategoryImpl> get copyWith =>
      __$$GameCategoryImplCopyWithImpl<_$GameCategoryImpl>(this, _$identity);
}

abstract class _GameCategory implements GameCategory {
  const factory _GameCategory({
    required final String name,
    required final List<Game> games,
  }) = _$GameCategoryImpl;

  @override
  String get name;
  @override
  List<Game> get games;

  /// Create a copy of GameCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameCategoryImplCopyWith<_$GameCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$GamesData {
  List<GameCategory> get categories => throw _privateConstructorUsedError;

  /// Create a copy of GamesData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GamesDataCopyWith<GamesData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GamesDataCopyWith<$Res> {
  factory $GamesDataCopyWith(GamesData value, $Res Function(GamesData) then) =
      _$GamesDataCopyWithImpl<$Res, GamesData>;
  @useResult
  $Res call({List<GameCategory> categories});
}

/// @nodoc
class _$GamesDataCopyWithImpl<$Res, $Val extends GamesData>
    implements $GamesDataCopyWith<$Res> {
  _$GamesDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GamesData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? categories = null}) {
    return _then(
      _value.copyWith(
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as List<GameCategory>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GamesDataImplCopyWith<$Res>
    implements $GamesDataCopyWith<$Res> {
  factory _$$GamesDataImplCopyWith(
    _$GamesDataImpl value,
    $Res Function(_$GamesDataImpl) then,
  ) = __$$GamesDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<GameCategory> categories});
}

/// @nodoc
class __$$GamesDataImplCopyWithImpl<$Res>
    extends _$GamesDataCopyWithImpl<$Res, _$GamesDataImpl>
    implements _$$GamesDataImplCopyWith<$Res> {
  __$$GamesDataImplCopyWithImpl(
    _$GamesDataImpl _value,
    $Res Function(_$GamesDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GamesData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? categories = null}) {
    return _then(
      _$GamesDataImpl(
        categories: null == categories
            ? _value._categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as List<GameCategory>,
      ),
    );
  }
}

/// @nodoc

class _$GamesDataImpl implements _GamesData {
  const _$GamesDataImpl({required final List<GameCategory> categories})
    : _categories = categories;

  final List<GameCategory> _categories;
  @override
  List<GameCategory> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  @override
  String toString() {
    return 'GamesData(categories: $categories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GamesDataImpl &&
            const DeepCollectionEquality().equals(
              other._categories,
              _categories,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_categories),
  );

  /// Create a copy of GamesData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GamesDataImplCopyWith<_$GamesDataImpl> get copyWith =>
      __$$GamesDataImplCopyWithImpl<_$GamesDataImpl>(this, _$identity);
}

abstract class _GamesData implements GamesData {
  const factory _GamesData({required final List<GameCategory> categories}) =
      _$GamesDataImpl;

  @override
  List<GameCategory> get categories;

  /// Create a copy of GamesData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GamesDataImplCopyWith<_$GamesDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

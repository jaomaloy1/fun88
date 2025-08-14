// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$HomeState {
  bool get isMenuOpen => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;
  String get selectedCategory => throw _privateConstructorUsedError;
  bool get isSearchExpanded => throw _privateConstructorUsedError;
  GamesData? get gamesData => throw _privateConstructorUsedError;
  List<Game> get filteredGames => throw _privateConstructorUsedError;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeStateCopyWith<HomeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) then) =
      _$HomeStateCopyWithImpl<$Res, HomeState>;
  @useResult
  $Res call({
    bool isMenuOpen,
    int currentPage,
    String searchQuery,
    String selectedCategory,
    bool isSearchExpanded,
    GamesData? gamesData,
    List<Game> filteredGames,
  });

  $GamesDataCopyWith<$Res>? get gamesData;
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res, $Val extends HomeState>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isMenuOpen = null,
    Object? currentPage = null,
    Object? searchQuery = null,
    Object? selectedCategory = null,
    Object? isSearchExpanded = null,
    Object? gamesData = freezed,
    Object? filteredGames = null,
  }) {
    return _then(
      _value.copyWith(
            isMenuOpen: null == isMenuOpen
                ? _value.isMenuOpen
                : isMenuOpen // ignore: cast_nullable_to_non_nullable
                      as bool,
            currentPage: null == currentPage
                ? _value.currentPage
                : currentPage // ignore: cast_nullable_to_non_nullable
                      as int,
            searchQuery: null == searchQuery
                ? _value.searchQuery
                : searchQuery // ignore: cast_nullable_to_non_nullable
                      as String,
            selectedCategory: null == selectedCategory
                ? _value.selectedCategory
                : selectedCategory // ignore: cast_nullable_to_non_nullable
                      as String,
            isSearchExpanded: null == isSearchExpanded
                ? _value.isSearchExpanded
                : isSearchExpanded // ignore: cast_nullable_to_non_nullable
                      as bool,
            gamesData: freezed == gamesData
                ? _value.gamesData
                : gamesData // ignore: cast_nullable_to_non_nullable
                      as GamesData?,
            filteredGames: null == filteredGames
                ? _value.filteredGames
                : filteredGames // ignore: cast_nullable_to_non_nullable
                      as List<Game>,
          )
          as $Val,
    );
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GamesDataCopyWith<$Res>? get gamesData {
    if (_value.gamesData == null) {
      return null;
    }

    return $GamesDataCopyWith<$Res>(_value.gamesData!, (value) {
      return _then(_value.copyWith(gamesData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeStateImplCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory _$$HomeStateImplCopyWith(
    _$HomeStateImpl value,
    $Res Function(_$HomeStateImpl) then,
  ) = __$$HomeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isMenuOpen,
    int currentPage,
    String searchQuery,
    String selectedCategory,
    bool isSearchExpanded,
    GamesData? gamesData,
    List<Game> filteredGames,
  });

  @override
  $GamesDataCopyWith<$Res>? get gamesData;
}

/// @nodoc
class __$$HomeStateImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeStateImpl>
    implements _$$HomeStateImplCopyWith<$Res> {
  __$$HomeStateImplCopyWithImpl(
    _$HomeStateImpl _value,
    $Res Function(_$HomeStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isMenuOpen = null,
    Object? currentPage = null,
    Object? searchQuery = null,
    Object? selectedCategory = null,
    Object? isSearchExpanded = null,
    Object? gamesData = freezed,
    Object? filteredGames = null,
  }) {
    return _then(
      _$HomeStateImpl(
        isMenuOpen: null == isMenuOpen
            ? _value.isMenuOpen
            : isMenuOpen // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentPage: null == currentPage
            ? _value.currentPage
            : currentPage // ignore: cast_nullable_to_non_nullable
                  as int,
        searchQuery: null == searchQuery
            ? _value.searchQuery
            : searchQuery // ignore: cast_nullable_to_non_nullable
                  as String,
        selectedCategory: null == selectedCategory
            ? _value.selectedCategory
            : selectedCategory // ignore: cast_nullable_to_non_nullable
                  as String,
        isSearchExpanded: null == isSearchExpanded
            ? _value.isSearchExpanded
            : isSearchExpanded // ignore: cast_nullable_to_non_nullable
                  as bool,
        gamesData: freezed == gamesData
            ? _value.gamesData
            : gamesData // ignore: cast_nullable_to_non_nullable
                  as GamesData?,
        filteredGames: null == filteredGames
            ? _value._filteredGames
            : filteredGames // ignore: cast_nullable_to_non_nullable
                  as List<Game>,
      ),
    );
  }
}

/// @nodoc

class _$HomeStateImpl implements _HomeState {
  const _$HomeStateImpl({
    this.isMenuOpen = false,
    this.currentPage = 0,
    this.searchQuery = '',
    this.selectedCategory = '',
    this.isSearchExpanded = false,
    this.gamesData,
    final List<Game> filteredGames = const [],
  }) : _filteredGames = filteredGames;

  @override
  @JsonKey()
  final bool isMenuOpen;
  @override
  @JsonKey()
  final int currentPage;
  @override
  @JsonKey()
  final String searchQuery;
  @override
  @JsonKey()
  final String selectedCategory;
  @override
  @JsonKey()
  final bool isSearchExpanded;
  @override
  final GamesData? gamesData;
  final List<Game> _filteredGames;
  @override
  @JsonKey()
  List<Game> get filteredGames {
    if (_filteredGames is EqualUnmodifiableListView) return _filteredGames;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredGames);
  }

  @override
  String toString() {
    return 'HomeState(isMenuOpen: $isMenuOpen, currentPage: $currentPage, searchQuery: $searchQuery, selectedCategory: $selectedCategory, isSearchExpanded: $isSearchExpanded, gamesData: $gamesData, filteredGames: $filteredGames)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeStateImpl &&
            (identical(other.isMenuOpen, isMenuOpen) ||
                other.isMenuOpen == isMenuOpen) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.isSearchExpanded, isSearchExpanded) ||
                other.isSearchExpanded == isSearchExpanded) &&
            (identical(other.gamesData, gamesData) ||
                other.gamesData == gamesData) &&
            const DeepCollectionEquality().equals(
              other._filteredGames,
              _filteredGames,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isMenuOpen,
    currentPage,
    searchQuery,
    selectedCategory,
    isSearchExpanded,
    gamesData,
    const DeepCollectionEquality().hash(_filteredGames),
  );

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      __$$HomeStateImplCopyWithImpl<_$HomeStateImpl>(this, _$identity);
}

abstract class _HomeState implements HomeState {
  const factory _HomeState({
    final bool isMenuOpen,
    final int currentPage,
    final String searchQuery,
    final String selectedCategory,
    final bool isSearchExpanded,
    final GamesData? gamesData,
    final List<Game> filteredGames,
  }) = _$HomeStateImpl;

  @override
  bool get isMenuOpen;
  @override
  int get currentPage;
  @override
  String get searchQuery;
  @override
  String get selectedCategory;
  @override
  bool get isSearchExpanded;
  @override
  GamesData? get gamesData;
  @override
  List<Game> get filteredGames;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

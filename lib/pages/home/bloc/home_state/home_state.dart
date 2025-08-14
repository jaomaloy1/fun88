import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../models/game_model.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default(false) bool isMenuOpen,
    @Default(0) int currentPage,
    @Default('') String searchQuery,
    @Default('') String selectedCategory,
    @Default(false) bool isSearchExpanded,
    GamesData? gamesData,
    @Default([]) List<Game> filteredGames,
  }) = _HomeState;
} 
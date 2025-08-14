import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state/home_state.dart';
import '../../../../models/game_model.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeState()) {
    on<HomeToggleMenu>(_onToggleMenu);
    on<HomeAccessButtonPressed>(_onAccessButtonPressed);
    on<HomeRegisterButtonPressed>(_onRegisterButtonPressed);
    on<HomePageChanged>(_onPageChanged);
    on<HomeSearchQueryChanged>(_onSearchQueryChanged);
    on<HomeCategorySelected>(_onCategorySelected);
    on<HomeToggleSearch>(_onToggleSearch);
    on<HomeLoadGamesData>(_onLoadGamesData);
    
    add(const HomeLoadGamesData());
  }

  void _onToggleMenu(HomeToggleMenu event, Emitter<HomeState> emit) {
    emit(state.copyWith(isMenuOpen: !state.isMenuOpen));
  }

  void _onAccessButtonPressed(HomeAccessButtonPressed event, Emitter<HomeState> emit) {
    debugPrint('Access button pressed');
  }

  void _onRegisterButtonPressed(HomeRegisterButtonPressed event, Emitter<HomeState> emit) {
    debugPrint('Register button pressed');
  }

  void _onPageChanged(HomePageChanged event, Emitter<HomeState> emit) {
    emit(state.copyWith(currentPage: event.pageIndex));
  }

  void _onSearchQueryChanged(HomeSearchQueryChanged event, Emitter<HomeState> emit) {
    final query = event.query;
    emit(state.copyWith(searchQuery: query));
    
    final gamesData = state.gamesData;
    if (gamesData != null) {
      if (query.isEmpty) {
        if (state.selectedCategory.isEmpty) {
          emit(state.copyWith(filteredGames: gamesData.getAllGames()));
        } else {
          emit(state.copyWith(filteredGames: gamesData.getGamesByCategory(state.selectedCategory)));
        }
      } else {
        final filteredGames = gamesData.searchGames(query);
        emit(state.copyWith(filteredGames: filteredGames));
      }
    }
  }

  void _onCategorySelected(HomeCategorySelected event, Emitter<HomeState> emit) {
    final category = event.category;
    emit(state.copyWith(
      selectedCategory: category,
      searchQuery: '',
    ));
    
    final gamesData = state.gamesData;
    if (gamesData != null) {
      if (category.isEmpty) {
        emit(state.copyWith(filteredGames: gamesData.getAllGames()));
      } else if (category == 'hot_picks') {
        emit(state.copyWith(filteredGames: gamesData.getHotPicks()));
      } else {
        emit(state.copyWith(filteredGames: gamesData.getGamesByCategory(category)));
      }
    }
  }

  void _onToggleSearch(HomeToggleSearch event, Emitter<HomeState> emit) {
    emit(state.copyWith(isSearchExpanded: !state.isSearchExpanded));
  }

  Future<void> _onLoadGamesData(HomeLoadGamesData event, Emitter<HomeState> emit) async {
    try {
      final jsonString = await rootBundle.loadString('juegos.json');
      final jsonData = json.decode(jsonString);
      final gamesData = GamesData.fromJson(jsonData);
      
      emit(state.copyWith(
        gamesData: gamesData,
        filteredGames: gamesData.getAllGames(),
      ));
    } catch (e) {
      debugPrint('Error loading games data: $e');
      emit(state.copyWith(
        gamesData: const GamesData(categories: []),
        filteredGames: [],
      ));
    }
  }
} 
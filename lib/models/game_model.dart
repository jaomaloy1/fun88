import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_model.freezed.dart';

@freezed
class Game with _$Game {
  const factory Game({
    required String name,
    required bool isHotPick,
  }) = _Game;

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      name: json['nombre'] as String? ?? '',
      isHotPick: json['hotPick'] as bool? ?? false,
    );
  }
}

@freezed
class GameCategory with _$GameCategory {
  const factory GameCategory({
    required String name,
    required List<Game> games,
  }) = _GameCategory;

  factory GameCategory.fromJson(String name, List<dynamic> gamesJson) {
    final games = gamesJson.map((game) => Game.fromJson(game)).toList();
    return GameCategory(name: name, games: games);
  }
}

@freezed
class GamesData with _$GamesData {
  const factory GamesData({
    required List<GameCategory> categories,
  }) = _GamesData;

  factory GamesData.fromJson(Map<String, dynamic> json) {
    final categories = <GameCategory>[];
    
    if (json['JuegosDeCasinoEnLinea'] != null) {
      final casinoData = json['JuegosDeCasinoEnLinea'] as Map<String, dynamic>;
      
      casinoData.forEach((categoryName, gamesList) {
        if (gamesList is List) {
          categories.add(GameCategory.fromJson(categoryName, gamesList));
        }
      });
    }
    
    return GamesData(categories: categories);
  }
}

extension GamesDataExtension on GamesData {
  List<Game> getAllGames() {
    final allGames = <Game>[];
    for (final category in categories) {
      allGames.addAll(category.games);
    }
    return allGames;
  }

  List<Game> getHotPicks() {
    final allGames = getAllGames();
    return allGames.where((game) => game.isHotPick).toList();
  }

  List<Game> searchGames(String query) {
    final allGames = getAllGames();
    return allGames.where((game) => 
      game.name.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  List<Game> getGamesByCategory(String categoryName) {
    final category = categories.firstWhere(
      (cat) => cat.name == categoryName,
      orElse: () => const GameCategory(name: '', games: []),
    );
    return category.games;
  }
}

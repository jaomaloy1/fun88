import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/bloc.dart';
import '../../../../models/game_model.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildMenuBar(context, state),
              const SizedBox(height: 20),
              _buildGamesGrid(context, state),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuBar(BuildContext context, HomeState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildSearchSection(context, state),
          const SizedBox(width: 20),
          Container(
            width: 1,
            height: 40,
            color: Colors.grey[300],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: _buildCategoriesSection(context, state),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context, HomeState state) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            context.read<HomeBloc>().add(const HomeToggleSearch());
          },
          icon: Icon(
            state.isSearchExpanded ? Icons.close : Icons.search,
            color: Colors.blue,
          ),
        ),
        if (state.isSearchExpanded)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 200,
            child: TextField(
              onChanged: (query) {
                context.read<HomeBloc>().add(HomeSearchQueryChanged(query));
              },
              decoration: const InputDecoration(
                hintText: 'Search games...',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 8),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCategoriesSection(BuildContext context, HomeState state) {
    final gamesData = state.gamesData;
    if (gamesData == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Row(
      children: [
        _buildCategoryChip(
          context,
          '',
          'All Games',
          Icons.games,
          state.selectedCategory.isEmpty,
          () {
            context.read<HomeBloc>().add(const HomeCategorySelected(''));
          },
        ),
        const SizedBox(width: 12),
        ...gamesData.categories.map((category) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _buildCategoryChip(
              context,
              category.name,
              _getCategoryDisplayName(category.name),
              _getCategoryIcon(category.name),
              state.selectedCategory == category.name,
              () {
                context.read<HomeBloc>().add(HomeCategorySelected(category.name));
              },
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCategoryChip(
    BuildContext context,
    String categoryName,
    String displayName,
    IconData icon,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey[300] ?? Colors.grey,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              displayName,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryDisplayName(String categoryName) {
    switch (categoryName) {
      case 'Tragamonedas':
        return 'Slots';
      case 'JuegosDeMesa':
        return 'Table';
      case 'JuegosConCrupierEnVivo':
        return 'Live';
      case 'VideoPókerYRasca':
        return 'Poker';
      case 'JuegosTradicionales':
        return 'Traditional';
      default:
        return categoryName;
    }
  }

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName) {
      case 'Tragamonedas':
        return Icons.casino;
      case 'JuegosDeMesa':
        return Icons.table_bar;
      case 'JuegosConCrupierEnVivo':
        return Icons.videocam;
      case 'VideoPókerYRasca':
        return Icons.style;
      case 'JuegosTradicionales':
        return Icons.emoji_events;
      default:
        return Icons.games;
    }
  }

  Widget _buildGamesGrid(BuildContext context, HomeState state) {
    if (state.gamesData == null) {
      return const Expanded(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.filteredGames.isEmpty) {
      return Expanded(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No games found',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Try adjusting your search or category selection',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Expanded(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.8,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: state.filteredGames.length,
        itemBuilder: (context, index) {
          final game = state.filteredGames[index];
          return _buildGameCard(context, game);
        },
      ),
    );
  }

  Widget _buildGameCard(BuildContext context, Game game) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      Icons.games,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                  ),
                  if (game.isHotPick)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'HOT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  game.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.play_circle_outline,
                      size: 16,
                      color: Colors.blue[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Play Now',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 
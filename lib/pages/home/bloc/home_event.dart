abstract class HomeEvent {
  const HomeEvent();
}

class HomeToggleMenu extends HomeEvent {
  const HomeToggleMenu();
}

class HomeAccessButtonPressed extends HomeEvent {
  const HomeAccessButtonPressed();
}

class HomeRegisterButtonPressed extends HomeEvent {
  const HomeRegisterButtonPressed();
}

class HomePageChanged extends HomeEvent {
  final int pageIndex;
  const HomePageChanged(this.pageIndex);
}

class HomeSearchQueryChanged extends HomeEvent {
  final String query;
  const HomeSearchQueryChanged(this.query);
}

class HomeCategorySelected extends HomeEvent {
  final String category;
  const HomeCategorySelected(this.category);
}

class HomeToggleSearch extends HomeEvent {
  const HomeToggleSearch();
}

class HomeLoadGamesData extends HomeEvent {
  const HomeLoadGamesData();
} 
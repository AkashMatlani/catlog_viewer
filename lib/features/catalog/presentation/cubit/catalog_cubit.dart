import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/item.dart';
import '../../domain/usecases/get_items.dart';
import 'package:shared_preferences/shared_preferences.dart';
class CatalogState {
  final List<Item> items;
  final List<Item> filtered;
  final Set<String> favorites;
  final bool loading;
  final String? error;

  CatalogState({
    this.items = const [],
    this.filtered = const [],
    this.favorites = const {},
    this.loading = false,
    this.error,
  });

  CatalogState copyWith({
    List<Item>? items,
    List<Item>? filtered,
    Set<String>? favorites,
    bool? loading,
    String? error,
  }) {
    return CatalogState(
      items: items ?? this.items,
      filtered: filtered ?? this.filtered,
      favorites: favorites ?? this.favorites,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}

class CatalogCubit extends Cubit<CatalogState> {
  final GetItems getItems;
  static const String favoritesKey = 'favorites';

  CatalogCubit(this.getItems) : super(CatalogState());

  Future<void> load() async {
    emit(state.copyWith(loading: true, error: null));
    final result = await getItems();

    final prefs = await SharedPreferences.getInstance();
    final savedFavs = prefs.getStringList(favoritesKey) ?? [];

    if (result.isLeft) {
      emit(state.copyWith(loading: false, error: result.left!.message));
    } else {
      emit(state.copyWith(
        loading: false,
        items: result.right!,
        filtered: result.right!,
        favorites: savedFavs.toSet(),
      ));
    }
  }

  void search(String query) {
    final filtered = state.items
        .where((e) => e.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
    emit(state.copyWith(filtered: filtered));
  }


  Future<void> toggleFavorite(String itemId) async {
    final newFavs = Set<String>.from(state.favorites);
    if (newFavs.contains(itemId)) {
      newFavs.remove(itemId);
    } else {
      newFavs.add(itemId);
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(favoritesKey, newFavs.toList());

    emit(state.copyWith(favorites: newFavs));
  }

  bool isFavorite(String itemId) => state.favorites.contains(itemId);
}
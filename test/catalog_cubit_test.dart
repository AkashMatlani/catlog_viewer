import 'package:catlog_viewer/features/catalog/data/datasources/local_data_source.dart';
import 'package:catlog_viewer/features/catalog/domain/entities/item.dart';
import 'package:catlog_viewer/features/catalog/domain/usecases/get_items.dart';
import 'package:catlog_viewer/features/catalog/presentation/cubit/catalog_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockGetItems extends Mock implements GetItems {}

void main() {
  late CatalogCubit cubit;
  late MockGetItems mockGetItems;

  final testItems = [
    Item(id: 'bk_001', title: 'The Blue Fox', category: 'Fiction', price: 12.99, rating: 4.4),
    Item(id: 'bk_002', title: 'Data Sketches', category: 'Non-Fiction', price: 32.0, rating: 4.8),
  ];

  setUp(() async {
    SharedPreferences.setMockInitialValues({}); // Reset prefs
    mockGetItems = MockGetItems();
    cubit = CatalogCubit(mockGetItems);
  });

  test('Initial state should be empty', () {
    expect(cubit.state.items, []);
    expect(cubit.state.filtered, []);
    expect(cubit.state.favorites.isEmpty, true);
    expect(cubit.state.loading, false);
    expect(cubit.state.error, null);
  });

  test('Load success populates items and filtered', () async {
    when(() => mockGetItems()).thenAnswer((_) async => Either.right(testItems));

    await cubit.load();

    expect(cubit.state.items, testItems);
    expect(cubit.state.filtered, testItems);
    expect(cubit.state.error, null);
  });

  test('Load failure sets error', () async {
    when(() => mockGetItems()).thenAnswer((_) async => Either.left(const DataFailure('Failed')));

    await cubit.load();

    expect(cubit.state.items.isEmpty, true);
    expect(cubit.state.filtered.isEmpty, true);
    expect(cubit.state.error, 'Failed');
  });

  test('Search filters items correctly', () async {
    cubit.emit(cubit.state.copyWith(items: testItems, filtered: testItems));

    cubit.search('blue');

    expect(cubit.state.filtered.length, 1);
    expect(cubit.state.filtered[0].title, 'The Blue Fox');

    cubit.search('nonexistent');
    expect(cubit.state.filtered.isEmpty, true);
  });

  test('toggleFavorite adds and removes items and persists', () async {
    when(() => mockGetItems()).thenAnswer((_) async => Either.right(testItems));

    // Load Cubit and add first item as favorite
    await cubit.load();
    await cubit.toggleFavorite('bk_001');

    expect(cubit.state.favorites.contains('bk_001'), true);
    expect(cubit.state.favorites.length, 1);

    // Add second item
    await cubit.toggleFavorite('bk_002');
    expect(cubit.state.favorites.contains('bk_002'), true);
    expect(cubit.state.favorites.length, 2);

    // Remove first item
    await cubit.toggleFavorite('bk_001');
    expect(cubit.state.favorites.contains('bk_001'), false);
    expect(cubit.state.favorites.contains('bk_002'), true);
  });

  test('Favorites persist across Cubit reload (simulating app restart)', () async {
    when(() => mockGetItems()).thenAnswer((_) async => Either.right(testItems));

    // Add a favorite
    await cubit.load();
    await cubit.toggleFavorite('bk_001');

    // Simulate app restart with new Cubit
    final newCubit = CatalogCubit(mockGetItems);
    await newCubit.load();

    expect(newCubit.state.favorites.contains('bk_001'), true);
  });
}
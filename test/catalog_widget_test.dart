import 'package:catlog_viewer/features/catalog/data/datasources/local_data_source.dart';
import 'package:catlog_viewer/features/catalog/domain/entities/item.dart';
import 'package:catlog_viewer/features/catalog/domain/usecases/get_items.dart';
import 'package:catlog_viewer/features/catalog/presentation/cubit/catalog_cubit.dart';
import 'package:catlog_viewer/features/catalog/presentation/pages/catalog_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockGetItems extends Mock implements GetItems {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockGetItems mockGetItems;

  final testItems = [
    Item(id: 'bk_001', title: 'The Blue Fox', category: 'Fiction', price: 12.99, rating: 4.4),
    Item(id: 'bk_002', title: 'Data Sketches', category: 'Non-Fiction', price: 32.0, rating: 4.8),
  ];

  setUp(() {
    mockGetItems = MockGetItems();
    SharedPreferences.setMockInitialValues({}); // Reset prefs
  });

  testWidgets('Favorites toggle updates icon and state', (WidgetTester tester) async {
    when(() => mockGetItems()).thenAnswer((_) async => Either.right(testItems));

    final cubit = CatalogCubit(mockGetItems);

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(
          value: cubit..load(),
          child: const CatalogPage(),
        ),
      ),
    );

    await tester.pumpAndSettle(); // wait for loading

    // Check initial state: no favorites
    final favIcons = find.byIcon(Icons.favorite_border);
    expect(favIcons, findsNWidgets(testItems.length));

    // Tap first item's favorite icon
    final firstFavButton = find.widgetWithIcon(IconButton, Icons.favorite_border).first;
    await tester.tap(firstFavButton);
    await tester.pumpAndSettle();

    // Icon should change to filled heart
    expect(find.widgetWithIcon(IconButton, Icons.favorite), findsOneWidget);

    // Tap again to remove favorite
    await tester.tap(find.widgetWithIcon(IconButton, Icons.favorite).first);
    await tester.pumpAndSettle();

    // Icon should revert
    expect(find.widgetWithIcon(IconButton, Icons.favorite_border), findsNWidgets(testItems.length));
  });
}
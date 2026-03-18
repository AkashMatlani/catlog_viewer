import 'package:catlog_viewer/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/catalog/data/datasources/local_data_source.dart';
import 'features/catalog/domain/repositories/catalog_repository_impl.dart';
import 'features/catalog/domain/usecases/get_items.dart';
import 'features/catalog/presentation/cubit/catalog_cubit.dart';
import 'features/catalog/presentation/pages/catalog_page.dart';

void main() {
  final repo = CatalogRepositoryImpl(LocalDataSource());
  runApp(MyApp(GetItems(repo)));
}

class MyApp extends StatelessWidget {
  final GetItems getItems;
  const MyApp(this.getItems, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catalog Viewer',
      theme: AppTheme.light,
      home: BlocProvider(
        create: (_) => CatalogCubit(getItems)..load(),
        child: const CatalogPage(),
      ),
    );
  }
}

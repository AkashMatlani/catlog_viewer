import '../../data/datasources/local_data_source.dart';
import '../entities/item.dart';
import 'catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final LocalDataSource ds;
  CatalogRepositoryImpl(this.ds);

  @override
  Future<Either<Failure, List<Item>>> getItems() async {
    try {
      final items = await ds.getItems();
      return Either.right(items);
    } catch (_) {
      return Either.left(const DataFailure('Failed to load catalog'));
    }
  }
}
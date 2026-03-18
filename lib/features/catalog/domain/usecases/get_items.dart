import '../../data/datasources/local_data_source.dart';
import '../entities/item.dart';
import '../repositories/catalog_repository.dart';

class GetItems {
  final CatalogRepository repo;
  GetItems(this.repo);

  Future<Either<Failure, List<Item>>> call() {
    return repo.getItems();
  }
}
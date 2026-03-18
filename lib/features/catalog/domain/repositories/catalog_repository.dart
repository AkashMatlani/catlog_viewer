import '../../data/datasources/local_data_source.dart';
import '../entities/item.dart';
abstract class CatalogRepository {
  Future<Either<Failure, List<Item>>> getItems();
}
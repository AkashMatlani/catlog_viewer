import '../../domain/entities/item.dart';

class LocalDataSource {
  Future<List<Item>> getItems() async {
    return [
      Item(id: 'bk_001', title: 'The Blue Fox', category: 'Fiction', price: 12.99, rating: 4.4),
      Item(id: 'bk_002', title: 'Data Sketches', category: 'Non-Fiction', price: 32.00, rating: 4.8),
      Item(id: 'bk_003', title: 'Swift Patterns', category: 'Tech', price: 24.50, rating: 4.1),
      Item(id: 'bk_004', title: 'Kotlin by Example', category: 'Tech', price: 21.00, rating: 4.3),
      Item(id: 'bk_005', title: 'Windswept', category: 'Fiction', price: 14.25, rating: 3.9),
    ];
  }
}

class Either<L, R> {
  final L? left;
  final R? right;
  Either.left(this.left) : right = null;
  Either.right(this.right) : left = null;
  bool get isLeft => left != null;
  bool get isRight => right != null;
}

abstract class Failure {
  final String message;
  const Failure(this.message);
}

class DataFailure extends Failure {
  const DataFailure(super.message);
}
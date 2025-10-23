import 'package:uuid/uuid.dart';
import '../features/products/domain/entities/product.dart';
import '../data/repositories/product_repository_impl.dart';
import '../data/datasources/product_local_data_source.dart';

final repo = ProductRepositoryImpl(ProductLocalDataSourceImpl());

Future<void> debugProducts() async {
  final id = const Uuid().v4();
  final resCreate = await repo.create(Product(id: id, name: 'Sample Tee', price: 199.0, stock: 10, imageUrl: null, categoryId: 'shirts'));
  resCreate.fold((f) => print('create fail: \\${f.message}'), (_) => print('created'));

  final all = await repo.fetchAll();
  all.fold((f) => print('fail: \\${f.message}'), (items) => print('items: \\${items.length}'));
}

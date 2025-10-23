import '../data/repositories/product_repository_impl.dart';
import '../data/datasources/product_local_data_source.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../data/datasources/auth_local_data_source.dart';
import '../data/repositories/cart_repository_impl.dart';
import '../data/datasources/cart_local_data_source.dart';
import '../data/repositories/orders_repository_impl.dart';
import '../data/datasources/orders_local_data_source.dart';

/// Manually wired repository instances (simple, explicit wiring)
final productRepo = ProductRepositoryImpl(ProductLocalDataSourceImpl());
final authRepo = AuthRepositoryImpl(AuthLocalDataSourceImpl());
final cartRepo = CartRepositoryImpl(CartLocalDataSource());
final ordersRepo = OrdersRepositoryImpl(OrdersLocalDataSource());

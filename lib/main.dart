import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

// Importaciones de tu aplicación
import 'presentation/theme/app_theme.dart';
import 'presentation/pages/auth/login_page.dart';
import 'presentation/pages/home/home_page.dart';

// Importaciones de autenticación
import 'data/datasources/auth_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/usecases/login_user.dart';
import 'presentation/providers/auth_provider.dart';

// Importaciones para productos
import 'data/datasources/product_remote_datasource.dart';
import 'data/repositories/product_repository_impl.dart';
import 'presentation/providers/product_provider.dart';

// ✅ NUEVO: Importación para notificaciones
import 'core/services/notification_service.dart';

// ✅ NUEVO: Importaciones para carrito
import 'data/datasources/cart_remote_datasource.dart';
import 'data/repositories/cart_repository_impl.dart';
import 'presentation/providers/cart_provider.dart';

// ✅ AGREGAR: GlobalKey para Navigator
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // ✅ INICIALIZAR NOTIFICACIONES
  await NotificationService().initialize();
  NotificationService().setNotificationListeners();
  
  // CONFIGURAR DEPENDENCIAS DE AUTH
  final authRemoteDataSource = AuthRemoteDataSource(client: http.Client());
  final authRepository = AuthRepositoryImpl(remoteDataSource: authRemoteDataSource);
  final loginUser = LoginUser(authRepository);
  final authProvider = AuthProvider(loginUser: loginUser);
  
  // CONFIGURAR DEPENDENCIAS DE PRODUCTOS
  final productRemoteDataSource = ProductRemoteDataSourceImpl(client: http.Client());
  final productRepository = ProductRepositoryImpl(remoteDataSource: productRemoteDataSource);
  final productProvider = ProductProvider(productRepository: productRepository);
  
  // ✅ CONFIGURAR DEPENDENCIAS DEL CARRITO
  final cartRemoteDataSource = CartRemoteDataSourceImpl(client: http.Client());
  final cartRepository = CartRepositoryImpl(remoteDataSource: cartRemoteDataSource);
  final cartProvider = CartProvider(cartRepository: cartRepository);
  
  // INICIALIZAR AUTH (cargar token guardado)
  await authProvider.initialize();

  runApp(MyApp(
    authProvider: authProvider,
    productProvider: productProvider,
    cartProvider: cartProvider,
  ));
}

class MyApp extends StatelessWidget {
  final AuthProvider authProvider;
  final ProductProvider productProvider;
  final CartProvider cartProvider;

  const MyApp({
    super.key, 
    required this.authProvider, 
    required this.productProvider,
    required this.cartProvider,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider.value(value: productProvider),
        ChangeNotifierProvider.value(value: cartProvider),
      ],
      child: MaterialApp(
        title: 'L-Farma',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        navigatorKey: navigatorKey, // ✅ AGREGAR ESTA LÍNEA
        home: Consumer<AuthProvider>(
          builder: (context, auth, child) {
            // MOSTRAR HOME SI ESTÁ AUTENTICADO, LOGIN SI NO
            if (auth.isLoading) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }
            
            // ✅ CORREGIDO MEJORADO: Configurar carrito después del build completo
            if (auth.isAuthenticated && auth.user != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                final cartProvider = Provider.of<CartProvider>(context, listen: false);
                
                // ✅ CONFIGURAR usuarioId primero
                cartProvider.setUsuarioId(auth.user!.username);
                
                // ✅ PEQUEÑO DELAY para asegurar que el estado esté listo
                Future.delayed(const Duration(milliseconds: 100), () {
                  print('🚀 Iniciando carga del carrito para: ${auth.user!.username}');
                  cartProvider.loadCart(auth.user!.username);
                });
              });
            }
            
            return auth.isAuthenticated ? const HomePage() : const LoginPage();
          },
        ),
      ),
    );
  }
}
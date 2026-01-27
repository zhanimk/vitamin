import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/add_edit_address_screen.dart';
import 'package:myapp/add_edit_vitamin_screen.dart';
import 'package:myapp/ai_chat_screen.dart';
import 'package:myapp/auth/login_screen.dart';
import 'package:myapp/auth/register_screen.dart';
import 'package:myapp/cart_screen.dart';
import 'package:myapp/catalog_screen.dart';
import 'package:myapp/checkout_screen.dart';
import 'package:myapp/daily_plan_screen.dart';
import 'package:myapp/edit_profile_screen.dart';
import 'package:myapp/help_support_screen.dart';
import 'package:myapp/models/address.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/models/vitamin.dart';
import 'package:myapp/my_addresses_screen.dart';
import 'package:myapp/order_success_screen.dart';
import 'package:myapp/product_detail_screen.dart';
import 'package:myapp/profile_screen.dart';
import 'package:myapp/providers/address_provider.dart';
import 'package:myapp/providers/cart_provider.dart';
import 'package:myapp/providers/daily_plan_provider.dart';
import 'package:myapp/providers/order_history_provider.dart';
import 'package:myapp/providers/product_provider.dart';
import 'package:myapp/providers/wishlist_provider.dart';
import 'package:myapp/settings_screen.dart';
import 'package:myapp/spin_wheel_screen.dart';
import 'package:myapp/welcome_screen.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/wishlist_screen.dart';
import 'firebase_options.dart';
import 'package:myapp/home_screen.dart';
import 'package:myapp/shell.dart';
import 'package:provider/provider.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void setTheme(ThemeMode themeMode) {
    _themeMode = themeMode;
    notifyListeners();
  }
}

// Custom purple color scheme
const FlexSchemeColor _purpleScheme = FlexSchemeColor(
  primary: Color(0xFF6200EA),
  primaryContainer: Color(0xFFB39DDB),
  secondary: Color(0xFF7E57C2),
  secondaryContainer: Color(0xFFD1C4E9),
  tertiary: Color(0xFF9575CD),
  tertiaryContainer: Color(0xFFE8E2F4),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => WishlistProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => OrderHistoryProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => AddressProvider()),
        ChangeNotifierProvider(create: (context) => DailyPlanProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'Vitamin+',
            theme: FlexThemeData.light(
              colors: _purpleScheme,
              surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
              blendLevel: 7,
              subThemesData: const FlexSubThemesData(
                blendOnLevel: 10,
                blendOnColors: false,
                useM2StyleDividerInM3: true,
                 inputDecoratorRadius: 24,
              ),
              visualDensity: FlexColorScheme.comfortablePlatformDensity,
              useMaterial3: true,
              swapLegacyOnMaterial3: true,
              fontFamily: GoogleFonts.montserrat().fontFamily,
            ),
            darkTheme: FlexThemeData.dark(
              colors: _purpleScheme,
              surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
              blendLevel: 13,
              subThemesData: const FlexSubThemesData(
                blendOnLevel: 20,
                useM2StyleDividerInM3: true,
                 inputDecoratorRadius: 24,
              ),
              visualDensity: FlexColorScheme.comfortablePlatformDensity,
              useMaterial3: true,
              swapLegacyOnMaterial3: true,
              fontFamily: GoogleFonts.montserrat().fontFamily,
            ),
            themeMode: themeProvider.themeMode,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }
  late final StreamSubscription<dynamic> _subscription;
  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final _router = GoRouter(
  refreshListenable: GoRouterRefreshStream(FirebaseAuth.instance.authStateChanges()),
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const WelcomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),
    GoRoute(
      path: '/login',
       pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),
    GoRoute(
      path: '/register',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const RegisterScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),
        GoRoute(
      path: '/checkout',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const CheckoutScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),
    GoRoute(
      path: '/order-success',
      pageBuilder: (context, state) {
        final total = state.extra as double?;
        return CustomTransitionPage(
          key: state.pageKey,
          child: OrderSuccessScreen(total: total),
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              FadeTransition(opacity: animation, child: child),
        );
      },
    ),
      GoRoute(
        path: '/spin-wheel',
        pageBuilder: (context, state) {
          final orderData = state.extra as Map<String, dynamic>? ?? {};
          return CustomTransitionPage(
            key: state.pageKey,
            child: SpinWheelScreen(orderData: orderData),
            transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                FadeTransition(opacity: animation, child: child),
          );
        },
      ),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => const NoTransitionPage(child: HomeScreen()),
          routes: [
            GoRoute(
              path: 'ai-chat',
              pageBuilder: (context, state) {
                return CustomTransitionPage(
                  key: state.pageKey,
                  child: const AiChatScreen(),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                      FadeTransition(opacity: animation, child: child),
                );
              },
            ),
             GoRoute(
              path: 'daily-plan',
              pageBuilder: (context, state) {
                return CustomTransitionPage(
                  key: state.pageKey,
                  child: const DailyPlanScreen(),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                      FadeTransition(opacity: animation, child: child),
                );
              },
              routes: [
                GoRoute(
                  path: 'add-vitamin',
                  pageBuilder: (context, state) {
                    return CustomTransitionPage(
                      key: state.pageKey,
                      child: const AddEditVitaminScreen(),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                          FadeTransition(opacity: animation, child: child),
                    );
                  },
                ),
                GoRoute(
                  path: 'edit-vitamin',
                  pageBuilder: (context, state) {
                    final vitamin = state.extra as Vitamin?;
                    return CustomTransitionPage(
                      key: state.pageKey,
                      child: AddEditVitaminScreen(vitamin: vitamin),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                          FadeTransition(opacity: animation, child: child),
                    );
                  },
                ),
              ]
            ),
          ]
        ),
         GoRoute(
          path: '/catalog',
           pageBuilder: (context, state) => const NoTransitionPage(child: CatalogScreen()),
           routes: [
             GoRoute(
                path: 'product-detail',
                pageBuilder: (context, state) {
                  final product = state.extra as Product;
                  return CustomTransitionPage(
                    key: state.pageKey,
                    child: ProductDetailScreen(product: product),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                        FadeTransition(opacity: animation, child: child),
                  );
                },
              ),
           ]
        ),
         GoRoute(
          path: '/wishlist',
           pageBuilder: (context, state) => const NoTransitionPage(child: WishlistScreen()),
        ),
         GoRoute(
          path: '/profile',
           pageBuilder: (context, state) => const NoTransitionPage(child: ProfileScreen()),
           routes: [
             GoRoute(
                path: 'edit',
                pageBuilder: (context, state) {
                  return CustomTransitionPage(
                    key: state.pageKey,
                    child: const EditProfileScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                        FadeTransition(opacity: animation, child: child),
                  );
                },
              ),
              GoRoute(
                path: 'settings',
                pageBuilder: (context, state) {
                  return CustomTransitionPage(
                    key: state.pageKey,
                    child: const SettingsScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                        FadeTransition(opacity: animation, child: child),
                  );
                },
              ),
              GoRoute(
                path: 'help',
                pageBuilder: (context, state) {
                  return CustomTransitionPage(
                    key: state.pageKey,
                    child: const HelpSupportScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                        FadeTransition(opacity: animation, child: child),
                  );
                },
              ),
               GoRoute(
                path: 'addresses',
                pageBuilder: (context, state) {
                  return CustomTransitionPage(
                    key: state.pageKey,
                    child: const MyAddressesScreen(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                        FadeTransition(opacity: animation, child: child),
                  );
                },
                routes: [
                  GoRoute(
                    path: 'add',
                    pageBuilder: (context, state) {
                      return CustomTransitionPage(
                        key: state.pageKey,
                        child: const AddEditAddressScreen(),
                        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                            FadeTransition(opacity: animation, child: child),
                      );
                    },
                  ),
                  GoRoute(
                    path: 'edit',
                    pageBuilder: (context, state) {
                      final address = state.extra as Address?;
                      return CustomTransitionPage(
                        key: state.pageKey,
                        child: AddEditAddressScreen(address: address),
                        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                            FadeTransition(opacity: animation, child: child),
                      );
                    },
                  ),
                ]
              ),
           ]
        ),
         GoRoute(
          path: '/cart',
          pageBuilder: (context, state) => const NoTransitionPage(child: CartScreen()),
        ),
      ],
    ),
  ],
  redirect: (BuildContext context, GoRouterState state) {
    final bool loggedIn = FirebaseAuth.instance.currentUser != null;
    final bool onAuthScreen = state.matchedLocation == '/login' || state.matchedLocation == '/register' || state.matchedLocation == '/';

    if (!loggedIn && !onAuthScreen) {
      return '/';
    }

    if (loggedIn && onAuthScreen) {
      return '/home';
    }

    return null;
  },
);   
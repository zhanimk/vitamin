import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatefulWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/home')) {
      return 0;
    }
    if (location.startsWith('/catalog')) {
      return 1;
    }
    if (location.startsWith('/wishlist')) {
      return 2;
    }
    if (location.startsWith('/cart')) {
      return 3;
    }
    if (location.startsWith('/profile')) {
      return 4;
    }
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/catalog');
        break;
      case 2:
        context.go('/wishlist');
        break;
      case 3:
        context.go('/cart');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentLocation = GoRouter.of(context).routerDelegate.currentConfiguration.fullPath;
    final isHomeScreen = currentLocation == '/home';

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: theme.brightness == Brightness.dark
              ? [
                  const Color(0xFF2E1F42),
                  const Color(0xFF1A1024),
                ]
              : [
                  const Color(0xFFF3E5F5).withAlpha(153), // 0.6 opacity
                  const Color(0xFFE1BEE7).withAlpha(102), // 0.4 opacity
                ],
        ),
      ),
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.transparent,
            extendBody: true, // Make body extend behind the navigation bar
            body: widget.child,
            bottomNavigationBar: Container(
              margin: const EdgeInsets.all(20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: NavigationBar(
                    backgroundColor: theme.bottomAppBarTheme.color?.withOpacity(0.7),
                    selectedIndex: _calculateSelectedIndex(context),
                    onDestinationSelected: (index) => _onItemTapped(index, context),
                    destinations: const <Widget>[
                      NavigationDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.grid_view_outlined),
                        selectedIcon: Icon(Icons.grid_view_rounded),
                        label: 'Catalog',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.favorite_border),
                        selectedIcon: Icon(Icons.favorite),
                        label: 'Wishlist',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.shopping_cart_outlined),
                        selectedIcon: Icon(Icons.shopping_cart),
                        label: 'Cart',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.person_outlined),
                        selectedIcon: Icon(Icons.person),
                        label: 'Profile',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (isHomeScreen)
            Positioned(
              bottom: 90, 
              right: 20,
              child: _buildAIAssistantFAB(context),
            ),
        ],
      ),
    );
  }

  Widget _buildAIAssistantFAB(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: 'AI Health Assistant',
      preferBelow: false,
      child: FloatingActionButton(
        onPressed: () => context.go('/home/ai-chat'),
        backgroundColor: colorScheme.secondary,
        child: Icon(
          Icons.bubble_chart_outlined,
          color: colorScheme.onSecondary,
        ),
      ),
    );
  }
}

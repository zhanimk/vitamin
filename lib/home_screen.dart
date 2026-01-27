import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'package:myapp/models/product.dart';
import 'package:myapp/providers/daily_plan_provider.dart';
import 'package:myapp/providers/product_provider.dart';
import 'package:myapp/widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _staggeredController;

  @override
  void initState() {
    super.initState();
    _staggeredController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _staggeredController.forward();
  }

  @override
  void dispose() {
    _staggeredController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final colorScheme = Theme.of(context).colorScheme;
    final productProvider = Provider.of<ProductProvider>(context);
    final featuredProducts = productProvider.featuredProducts;

    final dashboardItems = [
      _buildDashboardItem(
        context,
        icon: Icons.storefront_outlined,
        title: 'Explore Catalog',
        subtitle: 'Find the best vitamins for you',
        route: '/catalog',
      ),
      _buildDashboardItem(
        context,
        icon: Icons.history_outlined,
        title: 'Order History',
        subtitle: 'Review your past purchases',
        route: '/profile',
      ),
      _buildDashboardItem(
        context,
        icon: Icons.favorite_border_outlined,
        title: 'My Wishlist',
        subtitle: 'See your saved products',
        route: '/wishlist',
      ),
    ];

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          pinned: true,
          automaticallyImplyLeading: false,
          flexibleSpace: FlexibleSpaceBar(
            title: _buildHeader(user, context),
            titlePadding: const EdgeInsets.only(left: 16, bottom: 16, right: 16),
          ),
          expandedHeight: 120,
           actions: [
            IconButton(
              icon: Icon(Icons.logout, color: colorScheme.onSurface, size: 28),
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (context.mounted) context.go('/login');
              },
              tooltip: 'Logout',
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _AnimatedListItem(
                index: 0,
                controller: _staggeredController,
                child: _buildDailyPlanCard(context),
              ),
              const SizedBox(height: 24),
               _AnimatedListItem(
                index: 1,
                controller: _staggeredController,
                child: _buildFeaturedProductsCarousel(context, featuredProducts),
              ),
              const SizedBox(height: 24),
              ...List.generate(dashboardItems.length, (index) {
                return _AnimatedListItem(
                  index: index + 2, 
                  controller: _staggeredController, 
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: dashboardItems[index]
                  )
                );
              }),
               const SizedBox(height: 100), // Add space for the bottom nav bar and FAB
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(User? user, BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'Welcome Back,',
           style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w300, 
            color: theme.colorScheme.onSurface.withAlpha(178) // 0.7 opacity
          ),
        ),
        Text(
          user?.displayName ?? user?.email?.split('@').first ?? 'Friend',
          style: theme.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface
          ),
        ),
      ],
    );
  }

  Widget _buildDailyPlanCard(BuildContext context) {
    final planProvider = Provider.of<DailyPlanProvider>(context);
    final progress = planProvider.dailyProgress;
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () => context.go('/home/daily-plan'),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.primary,
              colorScheme.primary.blend(colorScheme.tertiary, 40),
            ],
          ),
          boxShadow: [BoxShadow(color: colorScheme.primary.withAlpha(76), blurRadius: 25, offset: const Offset(0, 15))], // 0.3 opacity
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(
                  'Your Daily Plan',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                 CircularPercentIndicator(
                  radius: 35.0,
                  lineWidth: 8.0,
                  percent: progress,
                  center: Text(
                    '${(progress * 100).toInt()}%',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  progressColor: Colors.white,
                  backgroundColor: colorScheme.onPrimary.withAlpha(76), // 0.3 opacity
                  circularStrokeCap: CircularStrokeCap.round,
                  animation: true,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                       '${planProvider.vitamins.where((v) => v.isTaken).length} of ${planProvider.vitamins.length} completed today',
                       style: TextStyle(color: Colors.white.withAlpha(230), fontSize: 15), // 0.9 opacity
                     ),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 24),
                ],
              ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildFeaturedProductsCarousel(BuildContext context, List<Product> products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommended For You',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        CarouselSlider.builder(
          itemCount: products.length,
          itemBuilder: (context, index, realIndex) {
            final product = products[index];
            return ProductCard(product: product);
          },
          options: CarouselOptions(
            height: 220,
            autoPlay: true,
            viewportFraction: 0.5,
            enlargeCenterPage: true,
            enlargeFactor: 0.2,
            autoPlayInterval: const Duration(seconds: 5),
             padEnds: false,
          ),
        ),
      ],
    );
  }

  Widget _buildDashboardItem(BuildContext context, {required IconData icon, required String title, required String subtitle, required String route}) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surface.withAlpha(178), // 0.7 opacity
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: () => context.go(route),
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Row(
            children: [
              Icon(icon, size: 32, color: colorScheme.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    Text(subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.onSurface.withAlpha(178))), // 0.7 opacity
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, color: colorScheme.onSurface.withAlpha(128), size: 18), // 0.5 opacity
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedListItem extends StatelessWidget {
  final int index;
  final Widget child;
  final AnimationController controller;

  const _AnimatedListItem({required this.index, required this.child, required this.controller});

  @override
  Widget build(BuildContext context) {
    final double interval = 1.0 / 5; // 5 items now
    final double start = index * interval * 0.5;
    final double end = start + interval * 2.5;
    final curve = Curves.easeOutCubic;

    final animation = CurvedAnimation(
      parent: controller,
      curve: Interval(start.clamp(0.0, 1.0), end.clamp(0.0, 1.0), curve: curve),
    );

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.0, 0.3),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }
}

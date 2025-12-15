import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/components/side_menu.dart';
import 'package:flutter_application_1/theme/theme.dart';
import 'package:flutter_application_1/routes/routes.dart';
import 'package:flutter_application_1/screens/forms/login_form.dart';
import 'package:flutter_application_1/screens/forms/register_form.dart';
import 'package:flutter_application_1/screens/profile/profile_screen.dart';
import 'package:flutter_application_1/screens/examples/change_color_app.dart';
import 'package:flutter_application_1/screens/examples/count_time.dart';
import 'package:flutter_application_1/screens/examples/count_number.dart';
import 'package:flutter_application_1/screens/products/product_list_page.dart';
import 'package:flutter_application_1/screens/products/product_list_page_2.dart';
import 'package:flutter_application_1/screens/products/my_product.dart';
import 'package:flutter_application_1/screens/home/my_home_page.dart';
import 'package:flutter_application_1/screens/examples/lesson_1.dart';
import 'package:flutter_application_1/booking.dart' as booking;
import 'package:flutter_application_1/season.dart' as season;
import 'package:flutter_application_1/class_room.dart' as class_room;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Learning App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.login: (context) => LoginForm(),
        AppRoutes.register: (context) => RegisterForm(),
        AppRoutes.profile: (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          return ProfileScreen(
            accessToken: args is String ? args : 'demo_token',
          );
        },
        AppRoutes.changeColor: (context) => ChangeColorApp(),
        AppRoutes.countTime: (context) => const ChangeTime(),
        AppRoutes.countNumber: (context) => const CounterApp(),
        AppRoutes.lesson1: (context) => const Lesson1HomePage(),
        AppRoutes.productList: (context) => const ProductListPage(),
        AppRoutes.productList2: (context) => const ProductListPage2(),
        AppRoutes.myProduct: (context) => const MyProduct(),
        AppRoutes.myHomePage: (context) => const MyHomePage(),
        AppRoutes.booking: (context) => const booking.MyHomePage(),
        AppRoutes.season: (context) => const season.MyHomePage(),
        AppRoutes.classRoom: (context) => const class_room.ClassRoomPage(),
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController? _animationController;
  late Animation<double> _sidebarAnim;

  final springDesc = const SpringDescription(
    mass: 0.1,
    stiffness: 40,
    damping: 5,
  );

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      upperBound: 1,
      vsync: this,
    );

    _sidebarAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _animationController!,
      curve: Curves.linear,
    ));
  }

  @override
  void dispose() {
    _animationController?.dispose();
    super.dispose();
  }

  void onMenuPress() {
    if (_animationController!.value == 0) {
      final springAnim = SpringSimulation(springDesc, 0, 1, 0);
      _animationController?.animateWith(springAnim);
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    } else {
      _animationController?.reverse();
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    }
  }

  void _navigateToScreen(BuildContext context, String routeName) {
    Navigator.pushNamed(context, routeName);
  }

  Widget _buildCategoryCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color backgroundColor,
    required String routeName,
  }) {
    return InkWell(
      onTap: () => _navigateToScreen(context, routeName),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: color.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: backgroundColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 24,
                color: color,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
                height: 1.2,
                letterSpacing: -0.2,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: AppTheme.textSecondary,
                height: 1.2,
                letterSpacing: -0.1,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: const Text(
          'Flutter Learning App',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
          ),
        ),
        backgroundColor: AppTheme.background2,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, size: 22),
          onPressed: onMenuPress,
          padding: const EdgeInsets.all(12),
        ),
      ),
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Container(color: AppTheme.background),
          ),
          // Side Menu
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _sidebarAnim,
              builder: (BuildContext context, Widget? child) {
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY(((1 - _sidebarAnim.value) * -30) * math.pi / 180)
                    ..translate((1 - _sidebarAnim.value) * -300),
                  child: child,
                );
              },
              child: FadeTransition(
                opacity: _sidebarAnim,
                child: const SideMenu(),
              ),
            ),
          ),
          // Main Content
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _sidebarAnim,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1 - (_sidebarAnim.value * 0.1),
                  child: Transform.translate(
                    offset: Offset(_sidebarAnim.value * 265, 0),
                    child: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY((_sidebarAnim.value * 30) * math.pi / 180),
                      child: child,
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.background,
                ),
                child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.background2,
                      AppTheme.background2.withOpacity(0.9),
                      AppTheme.accentBlue.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.background2.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                           'lib/img/avt.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.white.withOpacity(0.2),
                              child: const Icon(
                                Icons.person,
                                size: 24,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Chào mừng!',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Khám phá các tính năng Flutter',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.85),
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Forms & Auth Section
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: AppTheme.accentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      Icons.app_registration,
                      size: 14,
                      color: AppTheme.accentColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Forms & Authentication',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _buildCategoryCard(
                    context: context,
                    title: 'Đăng Nhập',
                    subtitle: 'Login Form',
                    icon: Icons.login_rounded,
                    color: Colors.blue.shade700,
                    backgroundColor: Colors.blue.shade50,
                    routeName: AppRoutes.login,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Đăng Ký',
                    subtitle: 'Register Form',
                    icon: Icons.person_add_rounded,
                    color: Colors.purple.shade700,
                    backgroundColor: Colors.purple.shade50,
                    routeName: AppRoutes.register,
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // StatefulWidget Examples
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      Icons.widgets_rounded,
                      size: 14,
                      color: Colors.orange.shade700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'StatefulWidget Examples',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _buildCategoryCard(
                    context: context,
                    title: 'Đổi Màu Nền',
                    subtitle: 'Change Color',
                    icon: Icons.color_lens_rounded,
                    color: Colors.orange.shade700,
                    backgroundColor: Colors.orange.shade50,
                    routeName: AppRoutes.changeColor,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Đếm Thời Gian',
                    subtitle: 'Countdown Timer',
                    icon: Icons.timer_rounded,
                    color: Colors.green.shade700,
                    backgroundColor: Colors.green.shade50,
                    routeName: AppRoutes.countTime,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Đếm Số',
                    subtitle: 'Counter App',
                    icon: Icons.add_circle_outline_rounded,
                    color: Colors.blue.shade700,
                    backgroundColor: Colors.blue.shade50,
                    routeName: AppRoutes.countNumber,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Booking',
                    subtitle: 'Hotel Booking',
                    icon: Icons.hotel_rounded,
                    color: Colors.orange.shade700,
                    backgroundColor: Colors.orange.shade50,
                    routeName: AppRoutes.booking,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Season',
                    subtitle: 'Season App',
                    icon: Icons.wb_sunny_rounded,
                    color: Colors.teal.shade700,
                    backgroundColor: Colors.teal.shade50,
                    routeName: AppRoutes.season,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Product Management
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.teal.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      Icons.shopping_bag_rounded,
                      size: 14,
                      color: Colors.teal.shade700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Product Management',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _buildCategoryCard(
                    context: context,
                    title: 'Sản Phẩm',
                    subtitle: 'Grid View',
                    icon: Icons.grid_view_rounded,
                    color: Colors.teal.shade700,
                    backgroundColor: Colors.teal.shade50,
                    routeName: AppRoutes.productList,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Sản Phẩm 2',
                    subtitle: 'List View',
                    icon: Icons.list_rounded,
                    color: Colors.cyan.shade700,
                    backgroundColor: Colors.cyan.shade50,
                    routeName: AppRoutes.productList2,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Sản Phẩm Đơn',
                    subtitle: 'Simple List',
                    icon: Icons.view_list_rounded,
                    color: Colors.lightBlue.shade700,
                    backgroundColor: Colors.lightBlue.shade50,
                    routeName: AppRoutes.myProduct,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Demo & Lessons
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      Icons.school_rounded,
                      size: 14,
                      color: Colors.red.shade700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Demo & Lessons',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _buildCategoryCard(
                    context: context,
                    title: 'Home Page',
                    subtitle: 'My Home Page',
                    icon: Icons.home_rounded,
                    color: Colors.red.shade700,
                    backgroundColor: Colors.red.shade50,
                    routeName: AppRoutes.myHomePage,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Lesson 1',
                    subtitle: 'StatefulWidget',
                    icon: Icons.menu_book_rounded,
                    color: Colors.deepOrange.shade700,
                    backgroundColor: Colors.deepOrange.shade50,
                    routeName: AppRoutes.lesson1,
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Apps & Features Section
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.purple.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      Icons.apps_rounded,
                      size: 20,
                      color: Colors.purple.shade700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Apps & Features',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _buildCategoryCard(
                    context: context,
                    title: 'Lớp học',
                    subtitle: 'Class Room',
                    icon: Icons.class_rounded,
                    color: Colors.purple.shade700,
                    backgroundColor: Colors.purple.shade50,
                    routeName: AppRoutes.classRoom,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Booking',
                    subtitle: 'Hotel Booking',
                    icon: Icons.hotel_rounded,
                    color: Colors.orange.shade700,
                    backgroundColor: Colors.orange.shade50,
                    routeName: AppRoutes.booking,
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Season',
                    subtitle: 'Season App',
                    icon: Icons.wb_sunny_rounded,
                    color: Colors.teal.shade700,
                    backgroundColor: Colors.teal.shade50,
                    routeName: AppRoutes.season,
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/menu_row.dart';
import 'package:flutter_application_1/models/menu_item.dart';
import 'package:flutter_application_1/theme.dart';
import 'package:flutter_application_1/form_dang_nhap.dart';
import 'package:flutter_application_1/form_register.dart';
import 'package:flutter_application_1/profile_screen.dart';
import 'package:flutter_application_1/change_color_app.dart';
import 'package:flutter_application_1/count_time.dart';
import 'package:flutter_application_1/count_numer.dart';
import 'package:flutter_application_1/product_list_page.dart';
import 'package:flutter_application_1/product_list_page_2.dart'
    as product_list_page_2;
import 'package:flutter_application_1/my_product.dart';
import 'package:flutter_application_1/MyHomePage.dart';
import 'package:flutter_application_1/lesson_1.dart' as lesson_1;

class SideMenu extends StatefulWidget {
  const SideMenu({Key? key}) : super(key: key);

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  final List<MenuItemModel> _formsMenuItems = [
    MenuItemModel(
      title: "Đăng Nhập",
      icon: Icons.login,
      screen: LoginForm(),
      enabled: true,
    ),
    MenuItemModel(
      title: "Đăng Ký",
      icon: Icons.person_add,
      screen: RegisterForm(),
      enabled: true,
    ),
    MenuItemModel(
      title: "Hồ Sơ",
      icon: Icons.person,
      screen: const ProfileScreen(accessToken: 'demo_token'),
      enabled: false,
    ),
  ];

  final List<MenuItemModel> _statefulMenuItems = [
    MenuItemModel(
      title: "Đổi Màu Nền",
      icon: Icons.color_lens,
      screen: ChangeColorApp(),
      enabled: true,
    ),
    MenuItemModel(
      title: "Bộ Đếm Thời Gian",
      icon: Icons.timer,
      screen: const ChangeTime(),
      enabled: true,
    ),
    MenuItemModel(
      title: "Đếm Số",
      icon: Icons.add_circle_outline,
      screen: const CounterApp(),
      enabled: true,
    ),
  ];

  final List<MenuItemModel> _productMenuItems = [
    MenuItemModel(
      title: "Danh Sách Sản Phẩm",
      icon: Icons.grid_view,
      screen: const ProductListPage(),
      enabled: true,
    ),
    MenuItemModel(
      title: "Danh Sách Sản Phẩm 2",
      icon: Icons.list,
      screen: product_list_page_2.ProductListPage(),
      enabled: true,
    ),
    MenuItemModel(
      title: "Sản Phẩm Đơn Giản",
      icon: Icons.view_list,
      screen: const MyProduct(),
      enabled: true,
    ),
  ];

  final List<MenuItemModel> _demoMenuItems = [
    MenuItemModel(
      title: "Home Page",
      icon: Icons.home,
      screen: const MyHomePage(),
      enabled: true,
    ),
    MenuItemModel(
      title: "Lesson 1",
      icon: Icons.menu_book,
      screen: const lesson_1.MyHomePage(),
      enabled: true,
    ),
  ];

  String _selectedMenu = "";
  bool _isNavigating = false; // Flag để tránh navigate nhiều lần

  void onMenuPress(MenuItemModel menu) {
    // Ngăn chặn navigate nếu đang trong quá trình navigate
    if (_isNavigating) return;
    
    setState(() {
      _selectedMenu = menu.title;
    });
    
    if (menu.screen != null && menu.enabled) {
      _isNavigating = true;
      
      // Lưu NavigatorState trước khi pop
      final navigator = Navigator.of(context);
      
      // Đóng side menu
      navigator.pop();
      
      // Đơn giản hóa: dùng delay ngắn như drawer_main.dart
      Future.delayed(const Duration(milliseconds: 150), () {
        // Reset flag ngay lập tức
        _isNavigating = false;
        
        // Kiểm tra widget vẫn mounted trước khi navigate
        if (!mounted) return;
        
        // Sử dụng NavigatorState đã lưu - nó vẫn còn valid
        navigator.push(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => menu.screen!,
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;

              var tween = Tween(begin: begin, end: end).chain(
                CurveTween(curve: curve),
              );

              return SlideTransition(
                position: animation.drive(tween),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            transitionDuration: const Duration(milliseconds: 300),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top,
          bottom: (MediaQuery.of(context).padding.bottom - 60).clamp(0.0, double.infinity)),
      constraints: const BoxConstraints(maxWidth: 288),
      decoration: BoxDecoration(
        color: AppTheme.background2,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.2),
                  foregroundColor: Colors.white,
                  radius: 28,
                  child: ClipOval(
                    child: Image.asset(
                      'lib/img/avt.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.person_outline, size: 28);
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Flutter Learning",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontFamily: "Inter",
                            fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "StatefulWidget Examples",
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 15,
                            fontFamily: "Inter"),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  MenuButtonSection(
                      title: "FORMS & AUTH",
                      selectedMenu: _selectedMenu,
                      menuItems: _formsMenuItems,
                      onMenuPress: onMenuPress),
                  MenuButtonSection(
                      title: "STATEFUL WIDGET",
                      selectedMenu: _selectedMenu,
                      menuItems: _statefulMenuItems,
                      onMenuPress: onMenuPress),
                  MenuButtonSection(
                      title: "PRODUCT MANAGEMENT",
                      selectedMenu: _selectedMenu,
                      menuItems: _productMenuItems,
                      onMenuPress: onMenuPress),
                  MenuButtonSection(
                      title: "DEMO & LESSONS",
                      selectedMenu: _selectedMenu,
                      menuItems: _demoMenuItems,
                      onMenuPress: onMenuPress),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuButtonSection extends StatelessWidget {
  const MenuButtonSection({
    Key? key,
    required this.title,
    required this.menuItems,
    this.selectedMenu = "",
    this.onMenuPress,
  }) : super(key: key);

  final String title;
  final String selectedMenu;
  final List<MenuItemModel> menuItems;
  final Function(MenuItemModel menu)? onMenuPress;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.only(left: 24, right: 24, top: 40, bottom: 8),
          child: Text(
            title,
            style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 15,
                fontFamily: "Inter",
                fontWeight: FontWeight.w600),
          ),
        ),
        Container(
          margin: const EdgeInsets.all(8),
          child: Column(
            children: [
              for (var menu in menuItems) ...[
                Divider(
                    color: Colors.white.withOpacity(0.1),
                    thickness: 1,
                    height: 1,
                    indent: 16,
                    endIndent: 16),
                MenuRow(
                  menu: menu,
                  selectedMenu: selectedMenu,
                  onMenuPress: () => onMenuPress!(menu),
                ),
              ]
            ],
          ),
        ),
      ],
    );
  }
}


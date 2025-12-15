import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/menu_row.dart';
import 'package:flutter_application_1/models/menu_item.dart';
import 'package:flutter_application_1/theme/theme.dart';
import 'package:flutter_application_1/routes/routes.dart';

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
      routeName: AppRoutes.login,
      enabled: true,
    ),
    MenuItemModel(
      title: "Đăng Ký",
      icon: Icons.person_add,
      routeName: AppRoutes.register,
      enabled: true,
    ),
    MenuItemModel(
      title: "Hồ Sơ",
      icon: Icons.person,
      routeName: AppRoutes.profile,
      enabled: false,
    ),
  ];

  final List<MenuItemModel> _statefulMenuItems = [
    MenuItemModel(
      title: "Đổi Màu Nền",
      icon: Icons.color_lens,
      routeName: AppRoutes.changeColor,
      enabled: true,
    ),
    MenuItemModel(
      title: "Bộ Đếm Thời Gian",
      icon: Icons.timer,
      routeName: AppRoutes.countTime,
      enabled: true,
    ),
    MenuItemModel(
      title: "Đếm Số",
      icon: Icons.add_circle_outline,
      routeName: AppRoutes.countNumber,
      enabled: true,
    ),
  ];

  final List<MenuItemModel> _productMenuItems = [
    MenuItemModel(
      title: "Danh Sách Sản Phẩm",
      icon: Icons.grid_view,
      routeName: AppRoutes.productList,
      enabled: true,
    ),
    MenuItemModel(
      title: "Danh Sách Sản Phẩm 2",
      icon: Icons.list,
      routeName: AppRoutes.productList2,
      enabled: true,
    ),
    MenuItemModel(
      title: "Sản Phẩm Đơn Giản",
      icon: Icons.view_list,
      routeName: AppRoutes.myProduct,
      enabled: true,
    ),
  ];

  final List<MenuItemModel> _appsMenuItems = [
    MenuItemModel(
      title: "Lớp học",
      icon: Icons.class_,
      routeName: AppRoutes.classRoom,
      enabled: true,
    ),
    MenuItemModel(
      title: "Booking",
      icon: Icons.hotel,
      routeName: AppRoutes.booking,
      enabled: true,
    ),
    MenuItemModel(
      title: "Season",
      icon: Icons.wb_sunny,
      routeName: AppRoutes.season,
      enabled: true,
    ),
  ];

  final List<MenuItemModel> _demoMenuItems = [
    MenuItemModel(
      title: "Home Page",
      icon: Icons.home,
      routeName: AppRoutes.myHomePage,
      enabled: true,
    ),
    MenuItemModel(
      title: "Lesson 1",
      icon: Icons.menu_book,
      routeName: AppRoutes.lesson1,
      enabled: true,
    ),
  ];

  String _selectedMenu = "";

  void onMenuPress(MenuItemModel menu) {
    setState(() {
      _selectedMenu = menu.title;
    });
    if (menu.routeName != null && menu.enabled) {
      Navigator.pop(context); // Đóng side menu
      Future.delayed(const Duration(milliseconds: 150), () {
        Navigator.pushNamed(context, menu.routeName!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 8,
          bottom: (MediaQuery.of(context).padding.bottom - 40).clamp(0.0, double.infinity)),
      constraints: const BoxConstraints(maxWidth: 280),
      decoration: BoxDecoration(
        color: AppTheme.background2,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.15),
                  foregroundColor: Colors.white,
                  radius: 24,
                  child: ClipOval(
                    child: Image.asset(
                      'lib/img/avt.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.person_outline, size: 20);
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Flutter Learning",
                        style: TextStyle(
                            color: AppTheme.textWhite,
                            fontSize: 16,
                            fontFamily: "Inter",
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "StatefulWidget Examples",
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.65),
                            fontSize: 13,
                            fontFamily: "Inter",
                            letterSpacing: -0.2),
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
                      title: "APPS & FEATURES",
                      selectedMenu: _selectedMenu,
                      menuItems: _appsMenuItems,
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
          padding: const EdgeInsets.only(left: 20, right: 20, top: 32, bottom: 10),
          child: Text(
            title,
            style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 13,
                fontFamily: "Inter",
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              for (var menu in menuItems) ...[
                Divider(
                    color: Colors.white.withOpacity(0.08),
                    thickness: 0.5,
                    height: 0.5,
                    indent: 12,
                    endIndent: 12),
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


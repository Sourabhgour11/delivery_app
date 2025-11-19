import 'package:blinkit_clone/app/constants/app_color.dart';
import 'package:blinkit_clone/app/modules/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bottom_nav_screen_controller.dart';

class StylishBottomNavBar extends StatelessWidget {
  final BottomNavController controller = Get.put(BottomNavController());

  final List<Widget> screens = [
    HomeScreen(),
    CategoriesScreen(),
    CartScreen(),
    OrdersScreen(),
    ProfileScreen(),
  ];

  // Store IconData & label separately
  final List<Map<String, dynamic>> navItems = [
    {'icon': Icons.home, 'label': 'Home'},
    {'icon': Icons.list, 'label': 'Categories'},
    {'icon': Icons.shopping_cart, 'label': 'Cart'},
    {'icon': Icons.receipt_long, 'label': 'Orders'},
    {'icon': Icons.person, 'label': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        body: screens[controller.selectedIndex.value],
        bottomNavigationBar: Container(
          margin: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: BottomNavigationBar(
              currentIndex: controller.selectedIndex.value,
              onTap: controller.changeIndex,
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: AppColors.primaryColor,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: true,selectedFontSize: 12,
              elevation: 0,
              items: navItems.map((item) {
                int index = navItems.indexOf(item);
                bool isSelected = controller.selectedIndex.value == index;
                return BottomNavigationBarItem(
                  icon: Container(
                    padding: EdgeInsets.all(6),
                    decoration: isSelected
                        ? BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primaryColor.withOpacity(0.7),
                          AppColors.primaryColor,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    )
                        : null,
                    child: Icon(
                      item['icon'],
                      color: isSelected ? Colors.white : Colors.grey,
                    ),
                  ),
                  label: item['label'],
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class CategoriesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Categories Screen"));
  }
}

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Cart Screen"));
  }
}

class OrdersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Orders Screen"));
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Profile Screen"));
  }
}
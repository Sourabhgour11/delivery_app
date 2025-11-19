import 'package:blinkit_clone/app/constants/app_style.dart';
import 'package:blinkit_clone/app/modules/home_screen/home_screen_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => CustomScrollView(
        slivers: [
          // AppBar with search
          SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: true,
            expandedHeight: AppStyle.heightPercent(context, 10),
            backgroundColor: Colors.orange.shade700,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 16, bottom: 48),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('Nehru Place, Delhi Division', style: TextStyle(fontSize: 14)),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                  SizedBox(height: 10,),
                ],
              ),
              background: Container(color: Colors.orange.shade700),
            ),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  onChanged: controller.onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search "diaper xxl"',
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: Icon(Icons.mic),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Tabs as pinned header
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverAppBarDelegate(
              TabBar(
                padding: EdgeInsets.zero,
                controller: controller.tabController,
                isScrollable: true,
                dividerColor: Colors.blue,
                dragStartBehavior: DragStartBehavior.start,
                indicatorColor: Colors.orange.shade700,
                labelColor: Colors.orange.shade700,
                // labelPadding: EdgeInsets.symmetric(horizontal: 8),
                unselectedLabelColor: Colors.grey,
                tabs: controller.tabs.map((tab) {
                  // Assuming controller.tabIcons is a List<IconData> corresponding to tabs
                  int index = controller.tabs.indexOf(tab);
                  return Tab(
                    icon: Image.asset(
                      controller.tabImages[index],
                      height: 20,
                      width: 20,
                    ),
                    text: tab,
                  );

                }).toList(),
              ),
            ),
          ),


          // Content changes based on selected tab
          ..._buildContentForSelectedTab(controller),

          // You can add other slivers here like offers or bestsellers below
          // SliverToBoxAdapter(
          //   child: SizedBox(height: AppStyle.heightPercent(context, 30)),
          // ),
        ],
      )),
    );
  }

  // This returns a list of Slivers for each tab content
  List<Widget> _buildContentForSelectedTab(HomeController controller) {
    final selectedIndex = controller.selectedTabIndex.value;

    switch (selectedIndex) {
      case 0: // Example: List of vegetables & fruits
        return [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final item = controller.vegetablesFruits[index];
                  return Column(
                    children: [
                      ListTile(
                        leading: SizedBox(
                            height: 30,
                            width: 20,
                            child: Image.asset("asstes/images/splash_image.jpg", width: 50, height: 50)),
                        title: Text(item['title'] ?? "title"),
                        subtitle: Text(item['subtitle'] ?? "subtitle"),
                      ),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                      Text("text i sher "),
                    ],
                  );
                },
                childCount: controller.vegetablesFruits.length,
              ),
            ),
          ),
        ];

      case 1: // Example: Grid of oil, ghee & masala
        return [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final item = controller.oilGheeMasala[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.network(item['image'] ?? "image", height: 60, width: 60),
                        SizedBox(height: 8),
                        Text(item['title'] ?? "title", textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
                childCount: controller.oilGheeMasala.length,
              ),
            ),
          ),
        ];

      case 2: // Example: Dairy, bread & eggs list
        return [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final item = controller.dairyBreadEggs[index];
                  return ListTile(
                    leading: Image.network(item['image'] ?? "", width: 50, height: 50),
                    title: Text(item['title'] ?? "title"),
                    subtitle: Text(item['subtitle'] ?? "subtitle"),
                  );
                },
                childCount: controller.dairyBreadEggs.length,
              ),
            ),
          ),
        ];

    // Add more cases if you have more tabs

      default:
        return [
          SliverToBoxAdapter(
            child: Center(child: Text('No data found for this tab')),
          ),
        ];
    }
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;

  _SliverAppBarDelegate(this._tabBar);

  @override
  double get minExtent => 50;

  @override
  double get maxExtent => 60;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      padding: EdgeInsets.zero,
      margin: EdgeInsets.zero,
      // padding: EdgeInsets.symmetric(vertical: 0,horizontal: 0),
      color: Colors.white,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}

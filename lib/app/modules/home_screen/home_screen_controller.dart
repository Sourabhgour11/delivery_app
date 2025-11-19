import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController with SingleGetTickerProviderMixin {
  var searchText = ''.obs;
  var selectedTabIndex = 0.obs;

  late TabController tabController;

  final List<String> tabs = [
    "All",
    "Wedding",
    "Winter",
    "Electronics",
    "Beauty",
    "Pharmacy",
    "Decor",
    "Kids",
    "Gifting",
    "Premium"
  ];

  final List<String> tabImages = [
    "asstes/icons/all.png",         // All
    "asstes/icons/wedding.png",     // Wedding
    "asstes/icons/snowflake.png",      // Winter
    "asstes/icons/headphones.png", // Electronics
    "asstes/icons/makeover.png",      // Beauty
    "asstes/icons/medicine.png",      // Beauty
    "asstes/icons/wedding-arch.png",      // Beauty
    "asstes/icons/playing.png",
    "asstes/icons/gift-box.png",
    "asstes/icons/premium.png",
  ];

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this); // 'this' is important here
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        selectedTabIndex.value = tabController.index;
      }
    });
    super.onInit();
  }


  void onSearchChanged(String value) {
    searchText.value = value;
  }

  void onTabChanged(int index) {
    selectedTabIndex.value = index;
    tabController.animateTo(index);
  }

  var vegetablesFruits = [
    {'image': 'https://...', 'title': 'Bananas', 'subtitle': 'Fresh'},
    {'image': 'https://...', 'title': 'Carrots', 'subtitle': 'Organic'},
    // Add more items
  ];

  var oilGheeMasala = [
    {'image': 'https://...', 'title': 'Mustard Oil'},
    {'image': 'https://...', 'title': 'Turmeric Powder'},
    // Add more items
  ];

  var dairyBreadEggs = [
    {'image': 'https://...', 'title': 'Milk', 'subtitle': 'Full Cream'},
    {'image': 'https://...', 'title': 'Eggs', 'subtitle': 'Farm Fresh'},
    // Add more items
  ];

}
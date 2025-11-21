import 'package:flutter/material.dart';
import '../../Constants/app_text.dart';
import 'Tabviews/all_tabview.dart';
import 'home_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pageController = PageController();
    final style = AppTextStyle();
    return Scaffold(
      backgroundColor: color.kBackgroundColor,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          const SliverToBoxAdapter(child: SizedBox(height: 10)), // Space Gap

          // First AppBar
          FirstSliverAppBar(style: style),

          // Second ApBar
          const SecondSliverAppBar(),

          const SliverToBoxAdapter(child: SizedBox(height: 15)), // Space Gap

          // Categories  &  See All Text
          buildCatAndSeeAll(style),

          // Tab Categories
          TabCategories(tabController: _tabController, style: style),

          const SliverToBoxAdapter(child: SizedBox(height: 50)) // Space Gap
        ],

        body: TabBarView(
          controller: _tabController,
          children: [
            // First tab: All Items Tab
            MyAllTabView(pageController: pageController, style: style),

            // Other tabs
            const Center(child: Icon(Icons.directions_transit)),
            const Center(child: Icon(Icons.directions_bike)),
            const Center(child: Icon(Icons.directions_car)),
            const Center(child: Icon(Icons.directions_transit)),
            const Center(child: Icon(Icons.directions_bike)),
          ],
        ),
      ),
    );
  }}










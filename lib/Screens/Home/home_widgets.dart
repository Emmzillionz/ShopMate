import 'package:appmate/Models/auth_model.dart';
import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Components/icon_box.dart';
import '../../Components/my_search_bar.dart';
import '../../Constants/app_text.dart';

// First AppBar
class FirstSliverAppBar extends StatelessWidget {
  const FirstSliverAppBar({
    super.key,
    required this.style,
  });

  final AppTextStyle style;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final displayName = user?.displayName; // this is the stored name


    return SliverAppBar(
        elevation: 0,
        backgroundColor: color.kBackgroundColor,
        title: Consumer<AuthModel>(
          builder: (context, provider, child) {
            final name = provider.nameController.text.trim();
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconBox(
                  icon: Icons.account_circle_outlined,
                ),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.start,
                  alignment: WrapAlignment.spaceBetween,
                  direction: Axis.vertical,
                  verticalDirection: VerticalDirection.down,
                  children: [
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width/3,
                       child: FutureBuilder<DocumentSnapshot>(
                         future: FirebaseFirestore.instance.collection('users')
                             .doc(FirebaseAuth.instance.currentUser!.uid)
                             .get(),
                         builder: (context, snapshot) {
                           if (!snapshot.hasData) return const CircularProgressIndicator();
                           final data = snapshot.data!.data() as Map<String, dynamic>;
                           return Text("Welcome, ${data['name']}");
                         },
                       ),

                      //Text(
                      //   "Hello ${FirebaseAuth.instance.currentUser?.displayName ?? 'User'}",maxLines: 1,textAlign: TextAlign.start,
                      //   overflow: TextOverflow.clip,
                      //   style: style.kTextGrey.copyWith(),
                      // ),
                    ),
                    const SizedBox(height: 0),
                    Text(
                      "Good Morning!",
                      style: style.kTextLarge,
                    ),
                  ],
                ),
              ],
            );
          },
        ),
        actions: const [
          IconBox(
            icon: Icons.notifications_outlined,
          ),
          IconBox(icon: Icons.shopping_bag_outlined),
        ]);
  }
}

// Second AppBar
class SecondSliverAppBar extends StatelessWidget {
  const SecondSliverAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      // floating: true,
      backgroundColor: color.kBackgroundColor,
      shape: const Border.symmetric(
          horizontal: BorderSide.none, vertical: BorderSide.none),
      elevation: 1,
      toolbarHeight: 45,
      title: const MySearchBar(),
      actions: const [
        IconBox(
          icon: Icons.tune_outlined,
        ),
      ],
    );
  }
}

// Categories and See ALL Text
SliverToBoxAdapter buildCatAndSeeAll(AppTextStyle style) {
  return SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Categories",
            style: style.kTextLarge,
          ),
          Text(
            "See All",
            style: style.kTextGrey,
          ),
        ],
      ),
    ),
  );
}

// Tab Categories
class TabCategories extends StatelessWidget {
  const TabCategories({
    super.key,
    required TabController tabController,
    required this.style,
  }) : _tabController = tabController;

  final TabController _tabController;
  final AppTextStyle style;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      title: DefaultTabController(
        length: 6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            ButtonsTabBar(
              controller: _tabController,
              backgroundColor: color.kSecondaryColor,
              radius: 15,
              height: 50,
              elevation: 0,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              buttonMargin: const EdgeInsets.symmetric(horizontal: 22),
              unselectedDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: color.kAshColor),
              unselectedLabelStyle: style.kTextLarge,
              labelStyle: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
              tabs: const [
                Tab(text: "All"),
                Tab(text: "Men"),
                Tab(text: "Women"),
                Tab(text: "Girls"),
                Tab(text: "Babies"),
                Tab(text: "Unisex"),
              ],
            ),
          ],
        ),
      ),
      backgroundColor: color.kBackgroundColor,
      elevation: 1,
      collapsedHeight: 60,
    );
  }
}

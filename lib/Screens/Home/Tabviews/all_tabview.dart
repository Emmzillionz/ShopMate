import 'dart:async';
import 'package:appmate/Models/carousel_model.dart';
import 'package:appmate/Tests/prod/prod_models.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../Components/my_carousel.dart';
import '../../../Components/my_product_container.dart';
import '../../../Constants/app_text.dart';

class MyAllTabView extends StatefulWidget {
  const MyAllTabView({
    super.key,
    required this.style,
  });

  final AppTextStyle style;

  @override
  State<MyAllTabView> createState() => _MyAllTabViewState();
}

class _MyAllTabViewState extends State<MyAllTabView> {
  final pageController = PageController();
  late Timer _timer;
  int _currentPage = 0;
  bool _forward = true;

  // Timer controller
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_forward) {
        if (_currentPage < 4) {
          _currentPage++;
        } else {
          _forward = false;
          _currentPage--;
        }
      } else {
        if (_currentPage > 0) {
          _currentPage--;
        } else {
          _forward = true;
          _currentPage++;
        }
      }

      pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle();
    return Scaffold(
      backgroundColor: color.kBackgroundColor,
      body: CustomScrollView(
        slivers: [
          Consumer<CarouselModel>(builder: (context, provider, child) {
            return SliverToBoxAdapter(
              child: Center(
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 190,
                          width: MediaQuery
                              .sizeOf(context)
                              .width,
                          child: PageView.builder(
                            allowImplicitScrolling: true,
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            controller: pageController,
                            itemBuilder: (context, index) {
                              return MyCarousel(
                                style: style,
                                imagePath: provider.carousel[index],
                              );
                            },
                            itemCount: 5,
                            scrollDirection: Axis.horizontal,
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 170,
                      left: 130,
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: SmoothPageIndicator(
                          controller: pageController,
                          count: 5,
                          axisDirection: Axis.horizontal,
                          effect: ExpandingDotsEffect(
                            spacing: 4,
                            activeDotColor: color.kPrimaryColor,
                            dotHeight: 7,
                            dotWidth: 15,
                            dotColor: color.kBackgroundColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Popular Product", style: widget.style.kTextLarge),
                  Text("See All", style: widget.style.kTextGrey),
                ],
              ),
            ),
          ),
          Consumer<ProductModel>(
            builder: (context, provider, child) {
              return SliverAnimatedGrid(
                initialItemCount: provider.products.length,
                itemBuilder: (context, index, animation) {
                  final value = context.watch<ProductModel>();
                  final product = value.products[index];

                  return FadeTransition(
                    opacity: animation,
                    child:  MyProductContainer(products: product),
                  );
                },
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1 / 1.3,
                  mainAxisSpacing: 15,
                ),
              );
            },
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 20,
            ),
          )
        ],
      ),
    );
  }
}

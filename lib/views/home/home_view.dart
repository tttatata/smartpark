import 'package:app/common/widgets/appbar/appbar.dart';
import 'package:app/common/widgets/appbar/tabbar.dart';
import 'package:app/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:app/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:app/common/widgets/layouts/grid_layout.dart';
import 'package:app/common/widgets/product_cards/product_card_vertical.dart';
import 'package:app/common/widgets/texts/section_heading.dart';
import 'package:app/controllers/user_controller.dart';
import 'package:app/util/constans/colors.dart';
import 'package:app/util/constans/image_strings.dart';
import 'package:app/util/constans/sizes.dart';
import 'package:app/util/helpers/helper_functions.dart';

import 'package:app/views/Taddvehicletab.dart';
import 'package:app/views/all_product/all_product_view.dart';
import 'package:app/views/createcard.dart';
import 'package:app/views/home/components/home_appbar.dart';
import 'package:app/views/home/components/home_categories.dart';
import 'package:app/views/home/components/promo_slider.dart';
import 'package:app/views/store/components/category_tab.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
// import model
import 'package:app/models/home/home_model.dart';
// import controller
import 'package:app/controllers/home/home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    HomeController viewController = HomeController();
    final controller = Get.put(UserController());
    return ChangeNotifierProvider<HomeModel>(
      create: (context) => HomeModel.instance(),
      child: Consumer<HomeModel>(
        builder: (context, viewModel, child) {
          return DefaultTabController(
            length: 4,
            child: Scaffold(
              body: NestedScrollView(
                headerSliverBuilder: (_, innerBoxIsScrolled) {
                  return [
                    SliverAppBar(
                      automaticallyImplyLeading: false,
                      pinned: true,
                      floating: true,
                      backgroundColor: THelperFunctions.isDarkMode(context)
                          ? TColors.black
                          : TColors.white,
                      expandedHeight: 320,
                      flexibleSpace: ListView(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          // ✅ Tách TPrimaryHeaderContainer ra khỏi Padding
                          const TPrimaryHeaderContainer(
                            child: Column(
                              children: [
                                THomeAppBar(),
                                SizedBox(height: TSizes.spaceBtwSections),
                              ],
                            ),
                          ),

                          // ✅ Phần còn lại nằm trong Padding
                          Padding(
                            padding: const EdgeInsets.all(TSizes.defaultSpace),
                            child: Column(
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(left: 10),
                                  child: TSectionHeading(
                                    title: 'Trạng thái bãi xe',
                                    showActionButton: false,
                                    showActionStatus: true,
                                  ),
                                ),
                                const SizedBox(height: TSizes.spaceBtwItems),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const SizedBox(width: TSizes.spaceBtwItems),
                                    Expanded(
                                      child: TRoundedContainer(
                                        showBorder: false,
                                        backgroundColor: Colors.lightBlue,
                                        padding:
                                            const EdgeInsets.all(TSizes.md),
                                        margin: const EdgeInsets.only(
                                            bottom: TSizes.spaceBtwItems),
                                        child: Column(
                                          children: [
                                            Text(
                                              'Tổng chỗ đỗ',
                                              style: TextStyle(
                                                color: Colors.blue[800],
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(
                                                height:
                                                    TSizes.spaceBtwItems / 2),
                                            Text(
                                              '20',
                                              style: TextStyle(
                                                color: Colors.blue[800],
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: TSizes.spaceBtwItems),
                                    Expanded(
                                      child: TRoundedContainer(
                                        showBorder: false,
                                        backgroundColor: Colors.lightGreen,
                                        padding:
                                            const EdgeInsets.all(TSizes.md),
                                        margin: const EdgeInsets.only(
                                            bottom: TSizes.spaceBtwItems),
                                        child: Column(
                                          children: [
                                            Text(
                                              'Chỗ trống',
                                              style: TextStyle(
                                                color: Colors.green[800],
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(
                                                height:
                                                    TSizes.spaceBtwItems / 2),
                                            Text(
                                              '15',
                                              style: TextStyle(
                                                color: Colors.green[800],
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: TSizes.spaceBtwItems),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      bottom: const TTabBar(
                        tabs: [
                          Tab(text: 'Giữ xe'),
                          Tab(text: 'Lấy xe'),
                          Tab(text: 'Lịch sử'),
                          Tab(text: 'tạo thẻ giữ xe'),
                        ],
                      ),
                    ),
                  ];
                },
                body: TabBarView(
                  children: [
                    TAddVehicleTab(),
                    TCreateCardTab(),
                    TCreateCardTab(),
                    TCreateCardTab()
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

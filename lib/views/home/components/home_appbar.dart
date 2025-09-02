import 'package:app/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:app/common/widgets/time/tDataTimeDisplay.dart';
import 'package:app/common/widgets/tshimmer.dart';
import 'package:app/controllers/user_controller.dart';

import 'package:app/util/constans/colors.dart';
import 'package:app/util/constans/text_strings.dart';
import 'package:app/views/cart/cart_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/appbar/appbar.dart';

class THomeAppBar extends StatelessWidget {
  const THomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return TAppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(TTexts.homeAppbarTitle,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .apply(color: TColors.grey)),
              Obx(() {
                if (controller.profileLoading.value) {
                  return const TShimmerEffect(width: 80, height: 15);
                } else {
                  return Text(controller.user.value.fullName,
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .apply(color: TColors.white));
                }
              }),
            ],
          ),
          TDateTimeDisplay(),
        ],
      ),
    );
  }
}

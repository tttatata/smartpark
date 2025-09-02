import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:app/util/helpers/helper_functions.dart';
import 'package:app/util/constans/sizes.dart';
import 'package:app/util/constans/text_strings.dart';
import 'package:app/common/styles/spacing_styles.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.onPressed,
    this.autoNavigate = true,
    this.delay = const Duration(seconds: 4),
  });

  final String image, title, subtitle;
  final VoidCallback onPressed;
  final bool autoNavigate;
  final Duration delay;

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.autoNavigate) {
      Future.delayed(widget.delay, widget.onPressed);
    }
  }

  Widget buildImage(String path) {
    if (path.endsWith('.json')) {
      return Lottie.asset(
        path,
        width: THelperFunctions.screenWidth() * 0.6,
        repeat: false,
      );
    } else {
      return Image.asset(
        path,
        width: THelperFunctions.screenWidth() * 0.6,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight * 2,
          child: Column(
            children: [
              buildImage(widget.image),
              const SizedBox(height: TSizes.spaceBtwSections),
              Text(
                widget.title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              Text(
                widget.subtitle,
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              Text(
                TTexts.yourAccountCreatedSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: widget.onPressed,
                  child: const Text(TTexts.tContinue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

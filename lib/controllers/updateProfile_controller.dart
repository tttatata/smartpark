import 'package:app/common/widgets/loaders/loader.dart';
import 'package:app/controllers/user_controller.dart';
import 'package:app/data/repositories/user/user_repository.dart';
import 'package:app/util/constans/image_strings.dart';
import 'package:app/util/helpers/network_manager.dart';
import 'package:app/util/popups/full_screen_loader.dart';
import 'package:app/views/profile/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateNameController extends GetxController {
  static UpdateNameController get instance => Get.find();
  final firstName = TextEditingController();

  final lastName = TextEditingController();
  final userController = UserController.instance;
  final userRepository = Get.put(UserRepository());
  GlobalKey<FormState> updateUserNameFormkey = GlobalKey<FormState>();

  @override
  void onInit() {
    initializeNames();
    super.onInit();
  }

  Future<void> initializeNames() async {
    firstName.text = userController.user.value.firstName;
    lastName.text = userController.user.value.lastName;
  }

  /// [EmailAndPasswordLogin]
  Future<void> updateUserName() async {
    try {
      TFullScreenLoader.openLoadingDialog(
          'We are processing your information', TImages.docerAnimation);

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        print('No internet connection');
        return;
      }

      if (!updateUserNameFormkey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        print('Form validation failed');
        return;
      }
      Map<String, dynamic> name = {
        'FirstName': firstName.text.trim(),
        'LastName': lastName.text.trim()
      };
      await userRepository.updateSingleField(name);
      userController.user.value.firstName = firstName.text.trim();
      userController.user.value.lastName = lastName.text.trim();
      TFullScreenLoader.stopLoading();
      TLoaders.succesSnackbar(
          title: 'Congratulations', message: 'Your Name has been updated');
      Get.off(() => ProfileView());
    } catch (e) {
      TFullScreenLoader.stopLoading();
      TLoaders.warningSnackbar(title: 'Oh Snap', message: 'somethin');
    }
  }
}

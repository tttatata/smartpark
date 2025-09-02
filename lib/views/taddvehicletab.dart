import 'dart:io';
import 'package:app/controllers/addvehcle_controller.dart';
import 'package:app/util/constans/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class TAddVehicleTab extends StatelessWidget {
  const TAddVehicleTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddVehicleController());

    return ListView(
      padding: const EdgeInsets.all(TSizes.defaultSpace),
      children: [
        Text(
          'Thêm xe mới',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: TSizes.spaceBtwItems),
        // Hiển thị ảnh đã chụp
        Obx(() {
          final image = controller.licensePlateImage.value;
          return image != null
              ? Column(
                  children: [
                    Image.file(image, height: 120),
                    const SizedBox(height: 8),
                    const Text('Ảnh biển số đã chụp'),
                  ],
                )
              : const SizedBox();
        }),
        const SizedBox(height: TSizes.spaceBtwItems),
        // Biển số xe
        TextField(
          controller: controller.licensePlateController,
          decoration: InputDecoration(
            labelText: 'Biển số xe',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              icon: const Icon(Icons.camera_alt),
              onPressed: () => controller.showImageSourceOptions(context),
              tooltip: 'Chụp ảnh biển số',
            ),
          ),
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        // Loại xe
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            labelText: 'Loại xe',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: 'Xe máy', child: Text('Xe máy')),
            DropdownMenuItem(value: 'Ô tô', child: Text('Ô tô')),
          ],
          onChanged: (value) {
            if (value != null) controller.vehicleType.value = value;
          },
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        // Obx(() => Row(
        //       children: [
        //         const Icon(Icons.nfc, color: Colors.blue),
        //         const SizedBox(width: 8),
        //         Expanded(
        //           child: Text(
        //             controller.nfcUid.value != null
        //                 ? 'Thẻ đã quét: ${controller.nfcUid.value}'
        //                 : 'Chưa quét thẻ giữ xe',
        //             style: const TextStyle(fontSize: 16),
        //           ),
        //         ),
        //         ElevatedButton(
        //           onPressed: controller.scanNfcCard,
        //           child: const Text('Quét thẻ'),
        //         ),
        //       ],
        //     )),

        Obx(() => Row(
              children: [
                const Icon(Icons.nfc, color: Colors.blue),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    controller.nfcUid.value != null
                        ? 'Thẻ đã quét: ${controller.nfcUid.value}'
                        : controller.isScanning.value
                            ? 'Đang quét thẻ...'
                            : 'Chưa quét thẻ giữ xe',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                ElevatedButton(
                  onPressed: controller.scanNfcCard,
                  child:
                      Text(controller.isScanning.value ? 'Dừng' : 'Quét thẻ'),
                ),
              ],
            )),

        const SizedBox(height: TSizes.spaceBtwItems),

        // Nút xác nhận
        ElevatedButton.icon(
          onPressed: controller.confirmSendVehicle,
          icon: const Icon(Iconsax.add),
          label: const Text('Xác nhận gửi xe'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ],
    );
  }
}

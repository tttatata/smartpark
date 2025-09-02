import 'package:app/controllers/createcard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TCreateCardTab extends StatelessWidget {
  const TCreateCardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CreateCardController());

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Tạo thẻ giữ xe',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.nfc, color: Colors.green),
            const SizedBox(width: 8),
            Expanded(
              child: Obx(() => Text(
                    controller.nfcUid.isNotEmpty
                        ? 'Thẻ UID: ${controller.nfcUid}\nMã đã ghi: ${controller.smartParkId}'
                        : 'Chưa ghi thẻ',
                    style: const TextStyle(fontSize: 16),
                  )),
            ),
            ElevatedButton(
              onPressed: controller.writeSmartParkIdToCard,
              child: const Text('Ghi thẻ'),
            ),
          ],
        ),
      ],
    );
  }
}

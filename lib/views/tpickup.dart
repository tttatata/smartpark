import 'package:app/util/constans/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TPickupVehicleTab extends StatefulWidget {
  const TPickupVehicleTab({super.key});

  @override
  State<TPickupVehicleTab> createState() => _TPickupVehicleTabState();
}

class _TPickupVehicleTabState extends State<TPickupVehicleTab> {
  String? licensePlate;
  String? nfcUid;

  Future<void> _scanLicensePlate() async {
    // Giả lập kết quả OCR từ ảnh
    // Thực tế bạn sẽ dùng package như google_ml_kit để nhận diện
    setState(() {
      licensePlate = '59A1-12345'; // ví dụ kết quả từ ảnh
    });
  }

  Future<void> _scanNfcCard() async {
    try {
      // final tag = await FlutterNfcKit.poll();
      // setState(() {
      //   nfcUid = tag.id;
      // });
      // await FlutterNfcKit.finish();
    } catch (e) {
      print('Lỗi NFC: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(TSizes.defaultSpace),
      children: [
        Text(
          'Lấy xe',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        // ✅ Quét biển số xe bằng ảnh
        Row(
          children: [
            const Icon(Icons.camera_alt, color: Colors.blue),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                licensePlate != null
                    ? 'Biển số: $licensePlate'
                    : 'Chưa quét biển số xe',
                style: const TextStyle(fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: _scanLicensePlate,
              child: const Text('Quét ảnh'),
            ),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        // ✅ Quét thẻ NFC
        Row(
          children: [
            const Icon(Icons.nfc, color: Colors.green),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                nfcUid != null
                    ? 'Thẻ đã quét: $nfcUid'
                    : 'Chưa quét thẻ giữ xe',
                style: const TextStyle(fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: _scanNfcCard,
              child: const Text('Quét thẻ'),
            ),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        // ✅ Nút xác nhận lấy xe
        ElevatedButton.icon(
          onPressed: () {
            // xử lý xác thực và lấy xe
            if (licensePlate != null && nfcUid != null) {
              // kiểm tra dữ liệu và thực hiện lấy xe
              print('Lấy xe với biển số $licensePlate và thẻ $nfcUid');
            } else {
              // thông báo thiếu thông tin
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Vui lòng quét đủ thông tin')),
              );
            }
          },
          icon: const Icon(Iconsax.security_safe),
          label: const Text('Xác nhận lấy xe'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ],
    );
  }
}

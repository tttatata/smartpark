import 'dart:math';
import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';
import 'package:get/get.dart';
import 'package:ndef/ndef.dart' as ndef;
import 'dart:convert';
import 'dart:typed_data';

class CreateCardController extends GetxController {
  var nfcUid = ''.obs;
  var smartParkId = ''.obs;

  String generateSmartParkId() {
    const prefix = 'SP';
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    final randomPart =
        List.generate(12, (_) => chars[rand.nextInt(chars.length)]).join();
    return '$prefix$randomPart';
  }

  Future<void> writeSmartParkIdToCard() async {
    try {
      // Bắt đầu phiên NFC
      final tag = await FlutterNfcKit.poll(
          timeout: Duration(seconds: 10),
          iosAlertMessage: "Đưa thẻ lại gần để ghi mã");

      final id = generateSmartParkId(); // Tạo mã giữ xe
      final payload = Uint8List.fromList(utf8.encode("idSmartPark:$id"));

      // Ghi bản ghi MIME kiểu nhị phân
      await FlutterNfcKit.writeNDEFRecords([
        ndef.MimeRecord(
          decodedType: "application/octet-stream", // MIME không phổ biến
          payload: payload,
        )
      ]);

      // Lưu UID và mã vào biến
      nfcUid.value = tag.id ?? 'Không có UID';
      smartParkId.value = id;

      await FlutterNfcKit.finish();
      Get.snackbar('✅ Thành công', 'Đã ghi mã $id vào thẻ UID: ${tag.id}');
    } catch (e) {
      await FlutterNfcKit.finish();
      Get.snackbar('❌ Lỗi ghi thẻ', e.toString());
    }
  }
}

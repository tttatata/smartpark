import 'dart:io';
import 'package:app/util/formatters/formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tesseract_ocr/tesseract_ocr.dart';
import 'package:image/image.dart' as img;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'dart:convert';
import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';
import 'package:ndef/ndef.dart' as ndef;

class AddVehicleController extends GetxController {
  // Biển số xe
  final licensePlateController = TextEditingController();

  // Loại xe
  final vehicleType = ''.obs;

  // Vị trí đỗ
  final parkingLocationController = TextEditingController();

  // Ảnh biển số xe
  final Rxn<File> licensePlateImage = Rxn<File>();
  final extractedPlate = RxnString(); // 👈 Thêm biến này
  final ImagePicker _picker = ImagePicker();
  final rawOcrText = RxnString(); // 👈 Thêm vào controller

  // /// 📸 Chọn ảnh từ camera hoặc thư viện và nhận diện biển số
  //
  final nfcUid = RxnString();
  final scannedTag = Rxn<NFCTag>();
  final isScanning = false.obs;
  final hasActiveSession = false.obs;
  final smartParkId = ''.obs;

  Future<void> pickImageAndRecognizeText(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image == null) {
        Get.snackbar('Hủy bỏ', 'Không có ảnh nào được chọn');
        return;
      }

      final originalFile = File(image.path);
      licensePlateImage.value = originalFile;

      Get.snackbar('Đang xử lý', 'Đang nhận diện biển số xe...');

      final processedFile = await preprocessImage(originalFile);
      if (!processedFile.existsSync()) {
        Get.snackbar('Lỗi ảnh', 'Không thể xử lý ảnh này',
            backgroundColor: Colors.red);
        return;
      }

      final inputImage = InputImage.fromFile(processedFile);
      final textRecognizer =
          TextRecognizer(script: TextRecognitionScript.latin);
      final recognizedText = await textRecognizer.processImage(inputImage);

      rawOcrText.value = recognizedText.text; // 👈 Lưu văn bản OCR gốc

      print('OCR raw text: ${recognizedText.text}');

      final plate = extractLicensePlate(recognizedText.text);
      print('Extracted plate: $plate');

      // 👉 Nếu regex không bắt được, vẫn hiển thị bản đã làm sạch
      final fallback = recognizedText.text
          .replaceAll(RegExp(r'[^A-Z0-9]'), '')
          .toUpperCase();

      licensePlateController.text = plate.isNotEmpty ? plate : fallback;
      final snackbar = licensePlateController.text;
      if (extractLicensePlate(recognizedText.text).isEmpty) {
        Get.snackbar(
            'Cảnh báo', 'Không tìm thấy biển số hợp lệ. Vui lòng kiểm tra lại.',
            backgroundColor: Colors.orange);
      } else {
        Get.snackbar('Thành công', 'Đã nhận diện biển số: $snackbar');
      }
    } catch (e) {
      print('OCR error: $e');
      Get.snackbar('Lỗi OCR', e.toString(), backgroundColor: Colors.red);
    }
  }

  Future<File> preprocessImage(File file) async {
    try {
      final bytes = await file.readAsBytes();
      final image = img.decodeImage(bytes);
      if (image == null) return file;

      final grayscale = img.grayscale(image);
      final contrast = img.adjustColor(grayscale, contrast: 1.5);

      final processedPath = '${file.path}_processed.jpg';
      final processedFile = File(processedPath)
        ..writeAsBytesSync(img.encodeJpg(contrast));
      return processedFile;
    } catch (e) {
      print('Preprocess error: $e');
      return file;
    }
  }

  String extractLicensePlate(String rawText) {
    final normalized = rawText
        .replaceAll('\n', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .toUpperCase();

    // Regex linh hoạt hơn, không dùng \b
    final regex = RegExp(r'[0-9]{2}[A-Z0-9]{1,3}[- ]?[0-9]{4,5}');

    final match = regex.firstMatch(normalized);
    if (match == null) return '';

    final cleaned = match.group(0)!.replaceAll(RegExp(r'[^A-Z0-9]'), '');
    return cleaned;
  }

  /// 📥 Hiển thị lựa chọn nguồn ảnh
  void showImageSourceOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.photo),
            title: const Text('Chọn từ thư viện'),
            onTap: () {
              Navigator.pop(context);
              pickImageAndRecognizeText(ImageSource.gallery);
            },
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text('Chụp ảnh'),
            onTap: () {
              Navigator.pop(context);
              pickImageAndRecognizeText(ImageSource.camera);
            },
          ),
        ],
      ),
    );
  }

  /// 📤 Xác nhận gửi xe
  void confirmSendVehicle() {
    if (nfcUid.value == null) {
      Get.snackbar('Lỗi', 'Vui lòng quét thẻ giữ xe trước khi gửi');
      return;
    }

    final plate = licensePlateController.text.trim();
    final type = vehicleType.value;
    final location = parkingLocationController.text.trim();
    final image = licensePlateImage.value;

    if (plate.isEmpty || plate.length < 7 || plate.length > 9) {
      Get.snackbar('Lỗi', 'Biển số không hợp lệ', backgroundColor: Colors.red);
      return;
    }

    // TODO: Gửi dữ liệu lên server hoặc lưu vào DB

    Get.snackbar('Thành công', 'Xe đã được gửi thành công');
  }

  Future<void> scanNfcCard() async {
    try {
      Get.snackbar('Đang quét thẻ', 'Vui lòng đưa thẻ lại gần thiết bị...');

      final tag =
          await FlutterNfcKit.poll(timeout: const Duration(seconds: 10));
      nfcUid.value = tag.id;
      scannedTag.value = tag; // ✅ Lưu toàn bộ thông tin thẻ

      await FlutterNfcKit.finish();

      // ✅ Hiển thị thông tin thẻ trong snackbar
      final info = '''
UID: ${tag.id}
Loại: ${tag.type}
Tiêu chuẩn: ${tag.standard}
Dung lượng: ${tag.ndefAvailable == true ? '${tag.ndefCapacity} bytes' : 'Không hỗ trợ NDEF'}
''';

      Get.snackbar('Thẻ đã quét', info, duration: const Duration(seconds: 5));
    } catch (e) {
      Get.snackbar('Lỗi NFC', e.toString(), backgroundColor: Colors.red);
    }
  }
}
  /// Quét NFC liên tục trong 10 giây hoặc cho đến khi người dùng dừng


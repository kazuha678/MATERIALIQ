import 'dart:async';

import 'package:mobile_scanner/mobile_scanner.dart';

import '../../domain/models/domain_models.dart';
import 'barcode_scanner_service.dart';

BarcodeFormatType mapMobileScannerFormat(BarcodeFormat format) {
  return switch (format) {
    BarcodeFormat.code128 => BarcodeFormatType.code128,
    BarcodeFormat.code39 => BarcodeFormatType.code39,
    BarcodeFormat.ean13 => BarcodeFormatType.ean13,
    BarcodeFormat.upcA => BarcodeFormatType.upcA,
    BarcodeFormat.qrCode => BarcodeFormatType.qr,
    _ => BarcodeFormatType.manual,
  };
}

class MobileScannerBarcodeService implements BarcodeScannerService {
  MobileScannerBarcodeService({MobileScannerController? controller})
      : controller = controller ??
            MobileScannerController(
              formats: const [
                BarcodeFormat.code128,
                BarcodeFormat.code39,
                BarcodeFormat.ean13,
                BarcodeFormat.upcA,
                BarcodeFormat.qrCode,
              ],
              detectionSpeed: DetectionSpeed.normal,
              autoStart: false,
            ) {
    _subscription = this.controller.barcodes.listen(_handleCapture);
  }

  final MobileScannerController controller;
  final StreamController<ScannedBarcodeEvent> _controller =
      StreamController<ScannedBarcodeEvent>.broadcast();
  late final StreamSubscription<BarcodeCapture> _subscription;
  bool _torchOn = false;

  @override
  List<BarcodeFormatType> get supportedFormats => const [
        BarcodeFormatType.code128,
        BarcodeFormatType.code39,
        BarcodeFormatType.ean13,
        BarcodeFormatType.upcA,
        BarcodeFormatType.qr,
      ];

  @override
  Stream<ScannedBarcodeEvent> get detections => _controller.stream;

  @override
  bool get isTorchOn => _torchOn;

  void _handleCapture(BarcodeCapture capture) {
    for (final barcode in capture.barcodes) {
      final raw = barcode.rawValue;
      if (raw == null || raw.trim().isEmpty) continue;
      _controller.add(
        ScannedBarcodeEvent(
          rawValue: raw,
          format: mapMobileScannerFormat(barcode.format),
          timestamp: DateTime.now().toUtc(),
        ),
      );
      break;
    }
  }

  @override
  Future<void> start() async {
    if (controller.value.isRunning) return;
    await controller.start();
  }

  @override
  Future<void> stop() async {
    if (!controller.value.isRunning) return;
    await controller.stop();
    _torchOn = false;
  }

  @override
  Future<void> toggleTorch() async {
    if (!controller.value.isRunning) return;
    await controller.toggleTorch();
    _torchOn = !_torchOn;
  }

  @override
  void dispose() {
    _subscription.cancel();
    _controller.close();
    controller.dispose();
  }
}

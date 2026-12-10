import '../../domain/models/domain_models.dart';

class ScannedBarcodeEvent {
  const ScannedBarcodeEvent({
    required this.rawValue,
    required this.format,
    required this.timestamp,
  });

  final String rawValue;
  final BarcodeFormatType format;
  final DateTime timestamp;
}

abstract interface class BarcodeScannerService {
  List<BarcodeFormatType> get supportedFormats;
  Stream<ScannedBarcodeEvent> get detections;
  bool get isTorchOn;
  Future<void> start();
  Future<void> stop();
  Future<void> toggleTorch();
  void dispose();
}

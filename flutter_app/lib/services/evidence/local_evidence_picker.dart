class PickedEvidenceFile {
  const PickedEvidenceFile({
    required this.localFilePath,
    required this.mimeType,
  });

  final String localFilePath;
  final String mimeType;
}

abstract interface class LocalEvidencePicker {
  bool get isDevicePickerAvailable;
  Future<PickedEvidenceFile?> pickEvidence();
}

/// Offline metadata fallback when native device file/camera picker is not wired.
class ManualMetadataEvidencePicker implements LocalEvidencePicker {
  @override
  bool get isDevicePickerAvailable => false;

  @override
  Future<PickedEvidenceFile?> pickEvidence() async => null;
}

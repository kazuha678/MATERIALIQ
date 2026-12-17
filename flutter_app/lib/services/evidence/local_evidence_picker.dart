import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

enum EvidenceSource { camera, gallery }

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

  Future<PickedEvidenceFile?> pickEvidence({required EvidenceSource source});
}

/// Picks an image and copies it into permanent app-private storage.
class DeviceLocalEvidencePicker implements LocalEvidencePicker {
  DeviceLocalEvidencePicker({
    ImagePicker? imagePicker,
    Future<Directory> Function()? documentsDirectoryProvider,
  }) : _imagePicker = imagePicker ?? ImagePicker(),
       _documentsDirectoryProvider =
           documentsDirectoryProvider ?? getApplicationDocumentsDirectory;

  final ImagePicker _imagePicker;
  final Future<Directory> Function() _documentsDirectoryProvider;

  @override
  bool get isDevicePickerAvailable => Platform.isAndroid || Platform.isIOS;

  @override
  Future<PickedEvidenceFile?> pickEvidence({
    required EvidenceSource source,
  }) async {
    final picked = await _imagePicker.pickImage(
      source:
          source == EvidenceSource.camera
              ? ImageSource.camera
              : ImageSource.gallery,
      imageQuality: 85,
    );

    if (picked == null) return null;

    final documentsDirectory = await _documentsDirectoryProvider();
    final evidenceDirectory = Directory(
      p.join(documentsDirectory.path, 'evidence'),
    );

    await evidenceDirectory.create(recursive: true);

    final extension = p.extension(picked.name).toLowerCase();
    final safeExtension = extension.isEmpty ? '.jpg' : extension;

    final fileName = 'evidence_${const Uuid().v4()}$safeExtension';
    final permanentPath = p.join(evidenceDirectory.path, fileName);

    await File(picked.path).copy(permanentPath);

    return PickedEvidenceFile(
      localFilePath: permanentPath,
      mimeType: _mimeTypeFor(safeExtension),
    );
  }

  String _mimeTypeFor(String extension) {
    switch (extension) {
      case '.png':
        return 'image/png';
      case '.webp':
        return 'image/webp';
      case '.gif':
        return 'image/gif';
      case '.heic':
        return 'image/heic';
      case '.jpg':
      case '.jpeg':
      default:
        return 'image/jpeg';
    }
  }
}

/// Manual metadata fallback for tests and unsupported platforms.
class ManualMetadataEvidencePicker implements LocalEvidencePicker {
  @override
  bool get isDevicePickerAvailable => false;

  @override
  Future<PickedEvidenceFile?> pickEvidence({
    required EvidenceSource source,
  }) async => null;
}

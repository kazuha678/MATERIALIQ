import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/config/app_theme.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../domain/models/domain_models.dart';
import '../../../router/route_paths.dart';
import '../../../services/scanner/barcode_scanner_service.dart';
import '../../../services/scanner/mobile_scanner_barcode_service.dart';

class BarcodeScanScreen extends ConsumerStatefulWidget {
  const BarcodeScanScreen({super.key});

  @override
  ConsumerState<BarcodeScanScreen> createState() => _BarcodeScanScreenState();
}

class _BarcodeScanScreenState extends ConsumerState<BarcodeScanScreen> {
  final TextEditingController _manualController = TextEditingController();
  late final BarcodeScannerService _scanner;
  StreamSubscription<ScannedBarcodeEvent>? _scanSub;
  BarcodeFormatType _selectedFormat = BarcodeFormatType.manual;
  bool _cameraActive = false;
  bool _isTogglingCamera = false;
  bool _isLookingUp = false;
  BarcodeLookupResult? _lastErrorResult;

  @override
  void initState() {
    super.initState();
    _scanner = ref.read(barcodeScannerServiceProvider);
    _scanSub = _scanner.detections.listen((event) {
      if (!mounted || _isLookingUp) return;
      _performLookup(
        rawValue: event.rawValue,
        format: event.format,
        source: ScanSource.camera,
      );
    });
  }

  @override
  void dispose() {
    _scanSub?.cancel();
    if (_cameraActive) {
      _scanner.stop();
    }
    _manualController.dispose();
    super.dispose();
  }

  Future<void> _toggleCamera() async {
    if (_isTogglingCamera) return;
    _isTogglingCamera = true;

    try {
      if (_cameraActive) {
        if (mounted) setState(() => _cameraActive = false);
        await _scanner.stop();
      } else {
        if (mounted) {
          setState(() {
            _cameraActive = true;
            _lastErrorResult = null;
          });
        }
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          if (!mounted || !_cameraActive) {
            _isTogglingCamera = false;
            return;
          }
          try {
            await _scanner.start();
          } catch (_) {
            if (mounted) {
              setState(() {
                _cameraActive = false;
                _lastErrorResult = BarcodeLookupResult(
                  outcome: ScanLookupOutcome.invalid,
                  rawValue: '',
                  normalizedValue: '',
                  format: BarcodeFormatType.manual,
                  source: ScanSource.camera,
                  message:
                      'Camera unavailable on this device. Use Manual Barcode Entry below.',
                  scannedAt: DateTime.now().toUtc(),
                );
              });
            }
          } finally {
            _isTogglingCamera = false;
          }
        });
        return;
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _cameraActive = false;
          _lastErrorResult = BarcodeLookupResult(
            outcome: ScanLookupOutcome.invalid,
            rawValue: '',
            normalizedValue: '',
            format: BarcodeFormatType.manual,
            source: ScanSource.camera,
            message:
                'Camera unavailable on this device. Use Manual Barcode Entry below.',
            scannedAt: DateTime.now().toUtc(),
          );
        });
      }
    } finally {
      if (!_cameraActive) {
        _isTogglingCamera = false;
      }
    }
  }

  Future<void> _performLookup({
    required String rawValue,
    required BarcodeFormatType format,
    required ScanSource source,
  }) async {
    if (_isLookingUp) return;
    setState(() {
      _isLookingUp = true;
      _lastErrorResult = null;
    });

    try {
      final actor = ref.read(sessionControllerProvider);
      final repo = ref.read(barcodeLookupRepositoryProvider);
      final result = await repo.lookupAndRecordScan(
        actor: actor,
        eventId: IdGenerator.newEventId(),
        rawValue: rawValue,
        format: format,
        source: source,
      );

      if (!mounted) return;
      if (result.isMatch) {
        // Immediately open matching shipment or material details without confirmation.
        context.go(RoutePaths.scanResult, extra: result);
        return;
      }

      setState(() => _lastErrorResult = result);
    } finally {
      if (mounted) {
        setState(() => _isLookingUp = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scanner = ref.watch(barcodeScannerServiceProvider);
    final recentScansAsync = ref.watch(recentScansStreamProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    StatusBadge(label: 'Code 128', tone: StatusTone.info, compact: true),
                    StatusBadge(label: 'Code 39', tone: StatusTone.info, compact: true),
                    StatusBadge(label: 'EAN-13', tone: StatusTone.info, compact: true),
                    StatusBadge(label: 'UPC-A', tone: StatusTone.info, compact: true),
                    StatusBadge(label: 'QR Code', tone: StatusTone.info, compact: true),
                    StatusBadge(label: 'Offline Drift', tone: StatusTone.success, compact: true),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Barcode & QR Material Lookup',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Scan industrial 1D/2D labels or enter an identifier manually. Matched shipments or materials open immediately.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (_lastErrorResult != null) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _lastErrorResult!.outcome == ScanLookupOutcome.duplicateIgnored
                  ? AppColors.amberBg
                  : AppColors.crimsonBg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _lastErrorResult!.outcome == ScanLookupOutcome.duplicateIgnored
                    ? AppColors.amberBorder
                    : AppColors.crimsonBorder,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 18,
                  color: _lastErrorResult!.outcome == ScanLookupOutcome.duplicateIgnored
                      ? AppColors.amberText
                      : AppColors.crimsonText,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _lastErrorResult!.message,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: _lastErrorResult!.outcome ==
                              ScanLookupOutcome.duplicateIgnored
                          ? AppColors.amberText
                          : AppColors.crimsonText,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.qr_code_scanner,
                      size: 18,
                      color: AppColors.navyPrimary,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'CAMERA SCANNER',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    if (_cameraActive)
                      IconButton(
                        tooltip: 'Toggle Torch',
                        icon: Icon(
                          scanner.isTorchOn ? Icons.flash_on : Icons.flash_off,
                          size: 20,
                        ),
                        onPressed: () async {
                          await scanner.toggleTorch();
                          if (mounted) setState(() {});
                        },
                      ),
                    OutlinedButton.icon(
                      onPressed: _toggleCamera,
                      icon: Icon(
                        _cameraActive ? Icons.videocam_off : Icons.videocam,
                        size: 16,
                      ),
                      label: Text(_cameraActive ? 'Stop Camera' : 'Start Camera'),
                    ),
                  ],
                ),
                if (_cameraActive && scanner is MobileScannerBarcodeService) ...[
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      height: 220,
                      width: double.infinity,
                      child: MobileScanner(controller: scanner.controller),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'MANUAL BARCODE ENTRY',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _manualController,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (val) => _performLookup(
                    rawValue: val,
                    format: _selectedFormat,
                    source: ScanSource.manual,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Shipment QR, Shipment Ref, Material QR, or Code',
                    hintText: 'e.g. QR-SHP-0898-MAT104 or AL-PT-4402',
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<BarcodeFormatType>(
                        initialValue: _selectedFormat,
                        decoration: const InputDecoration(labelText: 'Format'),
                        items: BarcodeFormatType.values
                            .map(
                              (f) => DropdownMenuItem(
                                value: f,
                                child: Text(f.label),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _selectedFormat = val);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: _isLookingUp
                          ? null
                          : () => _performLookup(
                                rawValue: _manualController.text,
                                format: _selectedFormat,
                                source: ScanSource.manual,
                              ),
                      icon: const Icon(Icons.search, size: 18),
                      label: const Text('Lookup'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    'QR-SHP-0898-MAT104',
                    'SHP-2026-0894',
                    'QR-MAT-ALPT4402-2026',
                    'AL-PT-4402',
                  ]
                      .map(
                        (sample) => ActionChip(
                          label: Text(
                            sample,
                            style: const TextStyle(fontSize: 11),
                          ),
                          onPressed: () {
                            _manualController.text = sample;
                            _performLookup(
                              rawValue: sample,
                              format: BarcodeFormatType.manual,
                              source: ScanSource.manual,
                            );
                          },
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'RECENT SCAN HISTORY',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: recentScansAsync.when(
            data: (scans) {
              if (scans.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'No barcode scans recorded yet.',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12.5),
                  ),
                );
              }
              return Column(
                children: scans
                    .map(
                      (s) => ListTile(
                        dense: true,
                        title: Text(
                          '${s.rawValue} · ${s.format.label}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          '${s.notes}\n${DateFormatter.dateTime(s.scannedAt)}',
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        isThreeLine: true,
                        trailing: StatusBadge(
                          label: s.outcome.label,
                          tone: s.outcome == ScanLookupOutcome.matchedShipment ||
                                  s.outcome == ScanLookupOutcome.matchedMaterial
                              ? StatusTone.success
                              : StatusTone.warning,
                          compact: true,
                        ),
                      ),
                    )
                    .toList(),
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (err, _) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Error loading scan history: $err'),
            ),
          ),
        ),
      ],
    );
  }
}

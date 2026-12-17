import 'dart:io';

import 'package:material_ui/material_ui.dart';

class ResizableEvidenceViewer extends StatefulWidget {
  const ResizableEvidenceViewer({
    super.key,
    required this.imageFile,
    required this.title,
    required this.onClose,
  });

  final File imageFile;
  final String title;
  final VoidCallback onClose;

  @override
  State<ResizableEvidenceViewer> createState() =>
      _ResizableEvidenceViewerState();
}

class _ResizableEvidenceViewerState extends State<ResizableEvidenceViewer> {
  final TransformationController _transformationController =
      TransformationController();

  bool _zoomed = false;

  void _toggleZoom() {
    setState(() {
      _zoomed = !_zoomed;
      _transformationController.value =
          _zoomed ? Matrix4.diagonal3Values(2.5, 2.5, 1) : Matrix4.identity();
    });
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFF080D14),
      child: Column(
        children: [
          SizedBox(
            height: 52,
            child: Row(
              children: [
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Close image',
                  onPressed: widget.onClose,
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
                const SizedBox(width: 8),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFF394653)),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return GestureDetector(
                  onDoubleTap: _toggleZoom,
                  child: InteractiveViewer(
                    transformationController: _transformationController,
                    minScale: 0.5,
                    maxScale: 8,
                    panEnabled: true,
                    scaleEnabled: true,
                    boundaryMargin: const EdgeInsets.all(100),
                    clipBehavior: Clip.hardEdge,
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: constraints.maxWidth,
                      height: constraints.maxHeight,
                      child: Image.file(
                        widget.imageFile,
                        fit: BoxFit.contain,
                        errorBuilder:
                            (context, error, stackTrace) => const Center(
                              child: Text(
                                'Unable to display this evidence image.',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

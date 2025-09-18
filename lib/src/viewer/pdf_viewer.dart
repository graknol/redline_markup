import 'package:flutter/widgets.dart';

class PDFViewerWidget extends StatelessWidget {
  final String pdfPath;
  const PDFViewerWidget({super.key, required this.pdfPath});

  @override
  Widget build(BuildContext context) {
    // TODO: Implement PDF rendering and annotation overlay
    return Center(
      child: Text('PDF Viewer for:\n$pdfPath'),
    );
  }
}

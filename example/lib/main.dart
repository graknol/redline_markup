import 'package:flutter/material.dart';
import 'package:redline_markup/redline_markup.dart';
import 'package:file_picker/file_picker.dart';

void main() => runApp(const RedlineMarkupExampleApp());

class RedlineMarkupExampleApp extends StatelessWidget {
  const RedlineMarkupExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Redline Markup Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PDFPreviewPage(),
    );
  }
}

class PDFPreviewPage extends StatefulWidget {
  const PDFPreviewPage({super.key});

  @override
  State<PDFPreviewPage> createState() => _PDFPreviewPageState();
}

class _PDFPreviewPageState extends State<PDFPreviewPage> {
  String? _pdfPath;

  Future<void> _pickPDF() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);
    if (result != null && result.files.single.path != null) {
      setState(() {
        _pdfPath = result.files.single.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Redline Markup PDF Preview')),
      body: _pdfPath == null
          ? Center(
              child: ElevatedButton(
                onPressed: _pickPDF,
                child: const Text('Pick PDF'),
              ),
            )
          : PDFViewerWidget(pdfPath: _pdfPath!),
    );
  }
}

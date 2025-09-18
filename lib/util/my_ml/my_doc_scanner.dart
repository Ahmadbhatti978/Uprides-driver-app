import 'dart:io';
import 'package:cunning_document_scanner/cunning_document_scanner.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
class MyDocScanner {
  /// Scans the ID card and returns a single [File].
  /// If multiple images are scanned, it will return the first one.
  static Future<File?> scanSingle() async {
    try {
      final List<String>? pictures =
      await CunningDocumentScanner.getPictures(
          iosScannerOptions: IosScannerOptions(
            imageFormat: IosImageFormat.jpg,
            jpgCompressionQuality: 0.5,

          )
      );

      if (pictures == null || pictures.isEmpty) return null;

      return File(pictures.first);// Take the first scanned image

    } catch (e) {
      print("Error scanning document: $e");
      return null;
    }
  }

  /// Scans and returns multiple images (useful if you want both front & back).
  static Future<List<File>> scanMultiple() async {
    try {
      final List<String> pictures =
      await  CunningDocumentScanner.getPictures(
          iosScannerOptions: IosScannerOptions(
            imageFormat: IosImageFormat.jpg,
            jpgCompressionQuality: 0.5,

          )) ??
          [];

      if ( pictures.isEmpty) return [];

      return pictures.map((path) => File(path)).toList();
    } catch (e) {
      print("Error scanning documents: $e");
      return [];
    }
  }
  /// Scans multiple pages and returns a single PDF file.
  static Future<File?> scanToPdf() async {
    try {
      final List<String> pictures =
          await CunningDocumentScanner.getPictures(
            iosScannerOptions: IosScannerOptions(
              imageFormat: IosImageFormat.jpg,
              jpgCompressionQuality: 0.5,
            ),
          ) ??
              [];

      if (pictures.isEmpty) return null;

      final pdf = pw.Document();

      for (final path in pictures) {
        final image = pw.MemoryImage(File(path).readAsBytesSync());
        pdf.addPage(
          pw.Page(
            build: (pw.Context context) => pw.Center(
              child: pw.Image(image, fit: pw.BoxFit.contain),
            ),
          ),
        );
      }

      final outputDir = await getTemporaryDirectory();
      final outputFile = File("${outputDir.path}/scanned_document.pdf");

      await outputFile.writeAsBytes(await pdf.save());
      return outputFile;
    } catch (e) {
      print("Error scanning documents: $e");
      return null;
    }
  }


  /// Scans documents.
  /// - If only 1 page → returns JPG file
  /// - If multiple pages → returns PDF file
  static Future<File?> scanDocument() async {
    try {
      final List<String> pictures =
          await CunningDocumentScanner.getPictures(
            isGalleryImportAllowed:true,
            noOfPages: 4,
            iosScannerOptions: IosScannerOptions(
              imageFormat: IosImageFormat.jpg,
              jpgCompressionQuality: 0.8,
            ),
          ) ??
              [];

      if (pictures.isEmpty) return null;

      // Case 1: Single page → return JPG file
      if (pictures.length == 1) {
        return File(pictures.first);
      }

      // Case 2: Multiple pages → create PDF
      final pdf = pw.Document();
      for (final path in pictures) {
        final image = pw.MemoryImage(File(path).readAsBytesSync());
        pdf.addPage(
          pw.Page(
            build: (pw.Context context) => pw.Center(
              child: pw.Image(image, fit: pw.BoxFit.contain),
            ),
          ),
        );
      }

      final outputDir = await getTemporaryDirectory();
      final outputFile = File("${outputDir.path}/scanned_document.pdf");
      print("Output file path: ${outputFile.path}");
      await outputFile.writeAsBytes(await pdf.save());
      return outputFile;
    } catch (e) {
      print("Error scanning documents: $e");
      return null;
    }
  }
}

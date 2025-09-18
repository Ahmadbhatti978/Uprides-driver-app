import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'dart:io';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

import '../utils.dart';


class MyMLKit{



 static Future<Map<String, dynamic>> scanIdCard(String imagePath) async {
    final InputImage inputImage = InputImage.fromFilePath(imagePath);
    final textRecognizer = TextRecognizer();
    final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);

    String? name;
    String? expiryDate;
    bool? isExpired;

    for (TextBlock block in recognizedText.blocks) {
      final text = block.text;

      // Check for expiry date (dd/mm/yyyy or dd-mm-yyyy)
      final expiryMatch = RegExp(r'(\d{2}[/-]\d{2}[/-]\d{4})').firstMatch(text);
      if (expiryMatch != null && expiryDate == null) {
        expiryDate = expiryMatch.group(0);

        try {
          // Normalize date format
          final normalized = expiryDate!.replaceAll("-", "/");
          final parts = normalized.split("/");
          final day = int.parse(parts[0]);
          final month = int.parse(parts[1]);
          final year = int.parse(parts[2]);

          final expDate = DateTime(year, month, day);
          isExpired = expDate.isBefore(DateTime.now());
        } catch (_) {
          isExpired = null; // parsing failed
        }
      }

      // Simple heuristic for name: line with alphabets only
      if (RegExp(r'^[A-Z\s]+$').hasMatch(text) && name == null) {
        name = text.trim();
      }
    }

    await textRecognizer.close();

    return {
      "name": name,
      "expiryDate": expiryDate,
      "isExpired": isExpired,
    };
  }

 static Future<bool> containsValidFace(File imageFile) async {
   final options = FaceDetectorOptions(
     enableContours: true,
     enableClassification: true,
   );
   final faceDetector = FaceDetector(options: options);

   final inputImage = InputImage.fromFile(imageFile);
   final faces = await faceDetector.processImage(inputImage);

   await faceDetector.close();

   // ❌ Reject if no face or more than 1 face
   if (faces.length != 1) {
     showGetxSnackBar(
       "Invalid Profile Photo",
       "Please make sure only your face is visible in the picture.",
     );
     return false;
   }

   final face = faces.first;
   final box = face.boundingBox;

   // ❌ Reject if face is too small
   if (box.width < 100 || box.height < 100) {
     showGetxSnackBar(
       "Face Too Small",
       "Please take the picture closer so your face and clearly visible.",
     );
     return false;
   }

   final imageSize = inputImage.metadata?.size;
   if (imageSize != null) {
     final faceCenterX = box.center.dx;
     final faceCenterY = box.center.dy;
     final imageCenterX = imageSize.width / 2;
     final imageCenterY = imageSize.height / 2;

     // Tighter tolerance: 20% of width/height
     final toleranceX = imageSize.width * 0.20;
     final toleranceY = imageSize.height * 0.20;

     final isCenteredX = (faceCenterX - imageCenterX).abs() <= toleranceX;
     final isCenteredY = (faceCenterY - imageCenterY).abs() <= toleranceY;

     // Also check face not touching edges
     final margin = 40; // at least 40px away from top/bottom/left/right
     final notTouchingEdges = box.left > margin &&
         box.top > margin &&
         (imageSize.width - box.right) > margin &&
         (imageSize.height - box.bottom) > margin;

     if (!(isCenteredX && isCenteredY && notTouchingEdges)) {
       showGetxSnackBar(
         "Face Not Centered",
         "Please position your face in the middle of the picture, not too close to the edges.",
       );
       return false;
     }
   }


// ❌ Reject if blurry / not recognizable
   bool tooBlurry = false;

// If all classification values are missing → very poor quality
   if (face.leftEyeOpenProbability == null &&
       face.rightEyeOpenProbability == null &&
       face.smilingProbability == null) {
     tooBlurry = true;
   }

// If probabilities exist but confidence is too low (< 0.3)
   if ((face.leftEyeOpenProbability != null &&
       face.leftEyeOpenProbability! < 0.3) ||
       (face.rightEyeOpenProbability != null &&
           face.rightEyeOpenProbability! < 0.3)) {
     tooBlurry = true;
   }

   if (tooBlurry) {
     showGetxSnackBar(
       "Face Not Clear",
       "Your face is blurry or poorly lit. Please retake the picture in good lighting and keep the camera steady.",
     );
     return false;
   }


   return true; // ✅ Passed all checks
 }


 static Future<bool> containsValidFaceSimpler(File imageFile) async {
    final options = FaceDetectorOptions(
      enableContours: true,
      enableClassification: true,
    );
    final faceDetector = FaceDetector(options: options);

    final inputImage = InputImage.fromFile(imageFile);
    final faces = await faceDetector.processImage(inputImage);

    await faceDetector.close();

    if (faces.length == 1) {
      final face = faces.first;
      final box = face.boundingBox;

      if (box.width > 100 && box.height > 100) {
        return true; // ✅ Exactly one face and big enough
      }
    }

    return false; // ❌ No valid face found
  }

}
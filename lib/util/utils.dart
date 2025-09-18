import 'dart:io';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/my_ml/my_doc_scanner.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:table_calendar/table_calendar.dart';

final String appStoreLink =
    "https://apps.apple.com/us/app/uprides-driver/id6633440648";
final String playStoreLink =
    "https://play.google.com/store/apps/details?id=com.app.bold_driver";
final String singularSDKKey="unanimeplanet_9c65bdc8";
final String singularSDKSecret="803c9b7cf2829d9fa8acf0de2d5a3624";
String rgbToHex(Color color) {
  return '${color.red.toRadixString(16).padLeft(2, '0')}${color.green.toRadixString(16).padLeft(2, '0')}${color.blue.toRadixString(16).padLeft(2, '0')}';
}

Color hexToColor(String hex) {
  return Color(int.parse(hex, radix: 16) + 0xFF000000);
}

void showGetxSnackBar(String? title, String? content) {
  Get.snackbar(
    title ?? '', // Title can be empty if you don't want to show a title
    content ?? '', // Message content
    snackPosition:
        SnackPosition.BOTTOM, // You can set the position (TOP, BOTTOM)
    margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
    borderRadius: 10,
    backgroundColor: Colors.grey[900], // Set the background color
    colorText: Colors.white, // Set the text color
    isDismissible: true, // Allows the snackbar to be dismissed
    duration: const Duration(
        seconds: 3), // Duration for which the snackbar is visible
    snackStyle: SnackStyle.FLOATING, // Make it floating
    barBlur: 20, // Adds blur effect to the background
  );
}

void showSnackBar(BuildContext context, String content) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        content: Text(
          content,
          style: const TextStyle(fontFamily: "Open"),
        ),
      ),
    );
}

Future<File?> dialogImageOption(BuildContext context,
    {bool? showCameraOption = true,
    bool? showGalleryOption = true,
    bool? showFilesOption = true,
    List<String>? allowedExtensions}) async {
  return await Get.dialog<File?>(
    AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showCameraOption == true)
            GestureDetector(
              onTap: () async {

                 Get.back(result: await scanUsingMyScanner());
                 // Get.back(result: await openCamera());
              },
              child: Container(
                padding: const EdgeInsets.only(
                  top: 16,
                  bottom: 16,
                ),
                decoration: BoxDecoration(color: Color(0xFF18C4B8)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                    ),
                    Gap(9),
                    Text(
                      'Scan using camera'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (showGalleryOption == true) Gap(16),
          if (showGalleryOption == true)
            GestureDetector(
              onTap: () async {
                Get.back(result: await openPickerGallery());
              },
              child: Container(
                padding: const EdgeInsets.only(
                  top: 16,
                  bottom: 16,
                ),
                decoration: ShapeDecoration(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: Color(0xFF18C4B8)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.photo,
                      color: Color(0xFF18C4B8),
                    ),
                    Gap(9),
                    Text(
                      'Go to gallery'.tr,
                      style: TextStyle(
                        color: Color(0xFF18C4B8),
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          if (showFilesOption == true) Gap(16),
          if (showFilesOption == true)
            GestureDetector(
              onTap: () async {
                Get.back(
                    result:
                        await pickImage(allowedExtensions: allowedExtensions));
              },
              child: Container(
                padding: const EdgeInsets.only(
                  top: 16,
                  bottom: 16,
                ),
                decoration: ShapeDecoration(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: Color(0xFF18C4B8)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.file_copy_outlined,
                      color: Color(0xFF18C4B8),
                    ),
                    Gap(9),
                    Text(
                      'Attach from files'.tr,
                      style: TextStyle(
                        color: Color(0xFF18C4B8),
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

Future<File?> openCamera() async {
  final ImagePicker picker = ImagePicker();

  try {
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85, // Initial capture quality
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      final int fileSize = await file.length();
      final String fileExtension =
          pickedFile.path.split('.').last.toLowerCase();

      print('Original File size: ${fileSize / (1024 * 1024)} MB');

      if (fileExtension != 'jpeg' &&
          fileExtension != 'jpg' &&
          fileExtension != 'png') {
        return null; // Unsupported type
      }

      if (fileSize > 7 * 1024 * 1024) {
        final Directory tempDir = await getTemporaryDirectory();
        final String targetPath = path.join(
          tempDir.path,
          "compressed_${DateTime.now().millisecondsSinceEpoch}.$fileExtension",
        );

        final XFile? compressedFile =
            await FlutterImageCompress.compressAndGetFile(
          file.absolute.path,
          targetPath,
          quality: 70, // Adjust for desired final size
        );

        if (compressedFile != null) {
          final compressedSize = await compressedFile.length();
          print('Compressed File size: ${compressedSize / (1024 * 1024)} MB');
          return File(compressedFile.path);
        } else {
          return null; // Compression failed
        }
      }

      return file; // Under 7MB, return original
    }

    return null; // No file picked
  } catch (e) {
    print("Error opening the camera: $e");
    return null;
  }
}



Future<File?> scanUsingMyScanner() async {
  try {
    final File? pickedFile= await MyDocScanner.scanDocument();

    if (pickedFile != null) {
      if (pickedFile.path.endsWith(".pdf")) {
        print("Got PDF: ${pickedFile.path}");
      } else {
        print("Got JPG: ${pickedFile.path}");
      }
    }

    if (pickedFile != null) {
      final file = pickedFile;
      final int fileSize = await file.length();
      final String fileExtension =
      pickedFile.path.split('.').last.toLowerCase();

      print('Original File size: ${fileSize / (1024 * 1024)} MB');

      if (fileExtension != 'jpeg' &&
          fileExtension != 'jpg' &&
          fileExtension != 'png'&&fileExtension != 'pdf') {

        return null; // Unsupported type
      }

      if (fileSize > 7 * 1024 * 1024) {
        final Directory tempDir = await getTemporaryDirectory();
        final String targetPath = path.join(
          tempDir.path,
          "compressed_${DateTime.now().millisecondsSinceEpoch}.$fileExtension",
        );

        final XFile? compressedFile =
        await FlutterImageCompress.compressAndGetFile(
          file.absolute.path,
          targetPath,
          quality: 70, // Adjust for desired final size
        );

        if (compressedFile != null) {
          final compressedSize = await compressedFile.length();
          print('Compressed File size: ${compressedSize / (1024 * 1024)} MB');
          return File(compressedFile.path);
        } else {
          return null; // Compression failed
        }
      }

      return file; // Under 7MB, return original
    }

    return null; // No file picked
  } catch (e) {
    print("Error opening the camera: $e");
    return null;
  }
}


Future<File?> openCameraCompress() async {
  final ImagePicker picker = ImagePicker();

  try {
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      final File originalFile = File(pickedFile.path);
      final int fileSize = await originalFile.length();
      final String fileExtension =
          pickedFile.path.split('.').last.toLowerCase();

      print('Original file size: ${fileSize / (1024 * 1024)} MB');

      if (!['jpeg', 'jpg', 'png'].contains(fileExtension)) {
        print("Unsupported file type: $fileExtension");
        showSnackBar(Get.context!, 'Only JPEG, JPG, and PNG are allowed.');
        return null;
      }

      if (fileSize > 2 * 1024 * 1024) {
        // Compress the image
        final dir = await getTemporaryDirectory();
        final targetPath = path.join(
          dir.path,
          'compressed_${DateTime.now().millisecondsSinceEpoch}.$fileExtension',
        );

        final XFile? compressedFile =
            await FlutterImageCompress.compressAndGetFile(
          originalFile.path,
          targetPath,
          quality: 70,
        );

        if (compressedFile != null) {
          final compressedSize = await compressedFile.length();
          print('Compressed file size: ${compressedSize / (1024 * 1024)} MB');
          return File(compressedFile.path);
        } else {
          print("Compression failed.");
          return null;
        }
      }

      // File size is already acceptable
      return originalFile;
    }

    return null;
  } catch (e) {
    print("Error opening the camera: $e");
    return null;
  }
}

Future<File?> openPickerGallery() async {
  final ImagePicker picker = ImagePicker();

  try {
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      final int fileSize = await file.length();
      final String fileExtension =
          pickedFile.path.split('.').last.toLowerCase();

      print('Original File size: ${fileSize / (1024 * 1024)} MB');
      print('File extension: $fileExtension');

      if (!(fileExtension == 'jpeg' ||
          fileExtension == 'jpg' ||
          fileExtension == 'png')) {
        return null; // Only allow jpeg, jpg, png
      }

      if (fileSize > 7 * 1024 * 1024) {
        final Directory tempDir = await getTemporaryDirectory();
        final String targetPath = path.join(
          tempDir.path,
          "compressed_${DateTime.now().millisecondsSinceEpoch}.$fileExtension",
        );

        final XFile? compressedFile =
            await FlutterImageCompress.compressAndGetFile(
          file.absolute.path,
          targetPath,
          quality: 70,
        );

        if (compressedFile != null) {
          final compressedSize = await compressedFile.length();
          print('Compressed File size: ${compressedSize / (1024 * 1024)} MB');
          return File(compressedFile.path);
        } else {
          return null;
        }
      }

      return file;
    }

    return null;
  } catch (e) {
    print("Error opening gallery: $e");
    return null;
  }
}

Future<File?> pickImage({List<String>? allowedExtensions}) async {
  try {
    final filePickerRes = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: allowedExtensions ??
          [
            'pdf',
            'doc',
            'docx',
            'txt',
          ],
    );

    if (filePickerRes != null && filePickerRes.files.single.path != null) {
      final file = File(filePickerRes.files.single.path!);
      final int fileSize = await file.length();
      final String fileExtension = file.path.split('.').last.toLowerCase();

      print('File size: ${fileSize / (1024 * 1024)} MB');
      print('File extension: $fileExtension');

      if (![
        'pdf',
        'doc',
        'docx',
        'txt',
      ].contains(fileExtension)) {
        showSnackBar(
            Get.context!, 'Only PDF, DOC, DOCX, and TXT are allowed.'.tr);
        return null;
      }

      // Only compress if PNG and larger than 7MB
      if (fileExtension == 'png' && fileSize > 7 * 1024 * 1024) {
        final dir = await getTemporaryDirectory();
        final targetPath = path.join(
          dir.path,
          '${DateTime.now().millisecondsSinceEpoch}_compressed.png',
        );

        final compressedFile = await FlutterImageCompress.compressAndGetFile(
          file.absolute.path,
          targetPath,
          quality: 70, // adjust quality to meet size requirement
          format: CompressFormat.png,
        );

        if (compressedFile != null) {
          print(
              "Compressed PNG size: ${(await compressedFile.length()) / (1024 * 1024)} MB");
          return File(compressedFile.path);
        } else {
          return null;
        }
      }

      return file; // Either a valid PDF or PNG within size limit
    }

    return null;
  } catch (e) {
    print("Error picking/compressing file: $e");
    return null;
  }
}

Future<File?> openGallery({required List<String> allowedExtensions}) async {
  try {
    final filePickerRes = await FilePicker.platform.pickFiles(
      type: FileType.custom, // Specify custom file types
      allowedExtensions: allowedExtensions, // Allow only PDF files
    );

    if (filePickerRes != null) {
      return File(
          filePickerRes.files.single.path!); // Return the selected PDF file
    }
    return null; // User canceled file picking
  } catch (e) {
    print('Error picking PDF file: $e');
    return null; // Return null in case of an error
  }
}

Future<File?> pickPdfFile() async {
  try {
    final filePickerRes = await FilePicker.platform.pickFiles(
      type: FileType.custom, // Specify custom file types
      allowedExtensions: ['pdf'], // Allow only PDF files
    );

    if (filePickerRes != null) {
      return File(
          filePickerRes.files.single.path!); // Return the selected PDF file
    }
    return null; // User canceled file picking
  } catch (e) {
    print('Error picking PDF file: $e');
    return null; // Return null in case of an error
  }
}

Future<String> selectTime(BuildContext context) async {
  TimeOfDay selectedTime = TimeOfDay.now();

  final TimeOfDay? pickedTime = await showTimePicker(
    context: context,
    initialTime: selectedTime,
    builder: (BuildContext context, Widget? child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
        child: child!,
      );
    },
  );

  if (pickedTime != null && pickedTime != selectedTime) {
    selectedTime = pickedTime;

    // Format the selected time to a string (if needed)
    final formattedTime = formatTime(selectedTime);

    // Print the formatted time
    print("Selected Time: $formattedTime");

    // Return the formatted time string
    return formattedTime;
  }

  // If no time was picked, return an empty string or some default value
  return '';
}

String formatTime(TimeOfDay time) {
  final now = DateTime.now();
  final selectedDateTime =
      DateTime(now.year, now.month, now.day, time.hour, time.minute);
  final formattedTime = DateFormat('hh:mm a')
      .format(selectedDateTime); // Format as 12-hour clock with AM/PM
  return formattedTime;
}

Future<String?> pickDateString(BuildContext context) async {
  DateTime? selectedDate = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
    builder: (BuildContext context, Widget? child) {
      return Theme(
        data: ThemeData.light().copyWith(
          primaryColor: Colors.black,
          colorScheme: const ColorScheme.light(
            primary: Colors.black,
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: Colors.black,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: Colors.black, // Button color
            ),
          ),
          dialogTheme: DialogThemeData(backgroundColor: Colors.white),
        ),
        child: child!,
      );
    },
  );

  if (selectedDate != null) {
    // Return the date in ISO8601 format
    return DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(selectedDate);
  }

  return null; // Return null if no date was selected
}

Future<DateTime?> pickDate(BuildContext context) async {
  DateTime? selectedDate = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
    builder: (BuildContext context, Widget? child) {
      return Theme(
        data: ThemeData.light().copyWith(
          primaryColor: Colors.black,
          colorScheme: const ColorScheme.light(
            primary: Colors.black,
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: Colors.black,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
            ),
          ),
          dialogTheme: DialogThemeData(
            backgroundColor: Colors.white,
          ),
        ),
        child: child!,
      );
    },
  );

  if (selectedDate != null) {
    // Strip time and return only the date
    return DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
  }

  return null;
}

Future<DateTime?> showCustomDatePicker(
    BuildContext context, DateTime? fromDate) async {
  DateTime? selectedDate;

  await showDialog(
    context: context,
    builder: (context) {
      DateTime focusedDay = DateTime.now();

      return AlertDialog(
        backgroundColor: Colors.white,
        contentPadding: const EdgeInsets.all(8),
        content: StatefulBuilder(
          builder: (context, setState) {
            return SizedBox(
              width: 350,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TableCalendar(
                    firstDay: DateTime(2000),
                    lastDay: DateTime(2100),
                    focusedDay: focusedDay,
                    selectedDayPredicate: (day) =>
                        selectedDate != null &&
                        day.year == selectedDate!.year &&
                        day.month == selectedDate!.month &&
                        day.day == selectedDate!.day,
                    onDaySelected: (selected, focused) {
                      setState(() {
                        selectedDate = selected;

                        // If user taps a day outside current month, update focusedDay
                        if (selected.month != focusedDay.month) {
                          focusedDay = selected;
                        } else {
                          focusedDay = focused;
                        }
                      });
                    },
                    calendarStyle: const CalendarStyle(
                      outsideDaysVisible: true,
                      todayDecoration: BoxDecoration(
                        color: Colors.black12,
                        shape: BoxShape.circle,
                      ),
                      cellMargin: EdgeInsets.all(2),
                      selectedDecoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      selectedTextStyle: TextStyle(color: Colors.white),
                    ),
                    headerStyle: const HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                    ),
                    startingDayOfWeek: StartingDayOfWeek.monday,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            selectedDate = null;
                            Navigator.pop(context);
                          },
                          child: Text(
                            "Cancel".tr,
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 30,
                      ),
                      Expanded(
                        flex: 1,
                        child: Visibility(
                          visible: selectedDate != null,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: Text("OK".tr,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      );
    },
  );

  return selectedDate != null
      ? DateTime(selectedDate!.year, selectedDate!.month, selectedDate!.day)
      : null;
}

Future<DateTime?> pickMonth(BuildContext context) async {
  DateTime? selectedMonth = await showMonthPicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
    monthPickerDialogSettings: MonthPickerDialogSettings(
      dateButtonsSettings: PickerDateButtonsSettings(
          selectedMonthBackgroundColor: Colorx.primary),
      headerSettings: PickerHeaderSettings(
          headerIconsColor: Colors.black,
          headerBackgroundColor: Colorx.primary),
    ),
  );

  return selectedMonth;
}

Future<File?> pickAudio() async {
  try {
    final filePickerRes = await FilePicker.platform.pickFiles(
      type: FileType.audio,
    );

    if (filePickerRes != null) {
      return File(filePickerRes.files.first.xFile.path);
    }
    return null;
  } catch (e) {
    return null;
  }
}

Future<void> checkLocationPermission(BuildContext context) async {
  // Step 1: Check location permission
  PermissionStatus permission = await Permission.location.status;

  if (permission.isDenied || permission.isPermanentlyDenied) {
    permission = await Permission.location.request();
  }

  if (!permission.isGranted) {
    // Permission denied, show alert and exit or block access
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Location Permission Required"),
        content: Text("This app cannot function without location access."),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text("OK"),
          ),
        ],
      ),
    );
    return;
  }

  // Step 2: Check if location services are enabled
  bool locationServiceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!locationServiceEnabled) {
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Enable Location Services"),
        content: Text("Please enable GPS/location services to continue."),
        actions: [
          TextButton(
            onPressed: () async {
              await Geolocator.openLocationSettings();
              Navigator.of(context).pop();
            },
            child: Text("Open Settings"),
          ),
        ],
      ),
    );
    return;
  }

  // If both permission and service are OK, continue using app
  print("Location permission granted and service enabled");
}

Widget buildProfileImage({
  required String? imageUrl,
  required String? fullName,
  double size = 32,
}) {
  String getInitials(String? name) {
    if (name == null || name.trim().isEmpty) return '';
    List<String> names = name.trim().split(' ');
    if (names.length == 1) return names[0][0].toUpperCase();
    return '${names[0][0]}${names[1][0]}'.toUpperCase();
  }

  return Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
    ),
    child: ClipOval(
      child: imageUrl == null || imageUrl.isEmpty
          ? Container(
              color: const Color(0xFFCCCCCC),
              alignment: Alignment.center,
              child: Text(
                getInitials(fullName),
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: size * 0.4,
                ),
              ),
            )
          : CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              width: size,
              height: size,
              errorWidget: (context, url, error) => Container(
                color: const Color(0xFFCCCCCC),
                alignment: Alignment.center,
                child: Text(
                  getInitials(fullName),
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: size * 0.4,
                  ),
                ),
              ),
            ),
    ),
  );
}

Widget customRadioSearchableDropdown({
  required List<String> options,
  required String? selectedValue,
  required Widget customButton,
  required void Function(String) onSelected,
  double dropdownWidth = 250,
  double maxHeight = 400,
}) {
  final TextEditingController searchController = TextEditingController();
  List<String> filteredOptions = options;

  return DropdownButtonHideUnderline(
    child: DropdownButton2<String>(
      isExpanded: true,
      customButton: customButton,
      value: options.contains(selectedValue) ? selectedValue : null,
      items: filteredOptions.map((item) {
        final isSelected = item == selectedValue;
        return DropdownMenuItem<String>(
          value: item,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFF0F0F0) : Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildProfileImage(
                      imageUrl: '',
                      fullName: item,
                      size: 32,
                    ),
                    Gap(8),
                    Text(
                      item,
                      style: TextStyle(
                        color: isSelected ? Colors.black : Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                  ],
                ),
                if (isSelected)
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Icon(
                      Icons.check,
                      color: Colorx.primary,
                    ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          onSelected(value);
        }
      },
      dropdownSearchData: DropdownSearchData(
        searchController: searchController,
        searchInnerWidgetHeight: 60,
        searchInnerWidget: Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'Search...',
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onChanged: (value) {},
          ),
        ),
        searchMatchFn: (item, searchValue) {
          return item.value
                  ?.toLowerCase()
                  .contains(searchValue.toLowerCase()) ??
              false;
        },
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        offset: const Offset(0, -10),
        width: dropdownWidth,
        maxHeight: maxHeight,
        padding: EdgeInsets.zero,
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.zero,
      ),
    ),
  );
}

Widget customRadioDropdown({
  required List<String> options,
  required String? selectedValue,
  required Widget customButton,
  required void Function(String) onSelected,
  double dropdownWidth = 180,
}) {
  return DropdownButtonHideUnderline(
    child: DropdownButton2<String>(
      isExpanded: true,
      customButton: customButton,
      value: options.contains(selectedValue) ? selectedValue : null,
      items: options.map((item) {
        final isSelected = item == selectedValue;
        return DropdownMenuItem<String>(
          value: item,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFF0F0F0) : Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.tr,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 600.0),
                    ],
                  ),
                ),
                SizedBox(
                  width: 20,
                  height: 20,
                  child: customCircleRadio(isSelected: item == selectedValue),
                )
              ],
            ),
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          onSelected(value);
        }
      },
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        offset: const Offset(0, 5),
        width: dropdownWidth,
        padding: EdgeInsets.zero,
        scrollPadding: EdgeInsets.zero,
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.zero,
      ),
    ),
  );
}

Widget customCircleRadio({
  required bool isSelected,
  Color selectedColor = Colors.teal,
  Color unselectedColor = Colors.grey,
}) {
  return Container(
    width: 20,
    height: 20,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(
        color: isSelected ? selectedColor : unselectedColor,
        width: 2,
      ),
    ),
    child: isSelected
        ? Center(
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: selectedColor,
                shape: BoxShape.circle,
              ),
            ),
          )
        : null,
  );
}

showAvailableMaps({required double lat, required double long}) async {
  final Coords destination = Coords(lat, long);

  final availableMaps = await MapLauncher.installedMaps;
  print(
      availableMaps); // [AvailableMap { mapName: Google Maps, mapType: google }, ...]
  await availableMaps.first.showDirections(
    destination: destination,
  );
}

List<DateTime> getCurrentWeekRange({DateTime? date}) {
  final now = date ?? DateTime.now();

  // Start of the week (Monday 00:00)
  final startOfWeek = DateTime(now.year, now.month, now.day)
      .subtract(Duration(days: now.weekday - 1));

  // End of the week (Sunday 11:59:59 PM)
  final endOfWeek = startOfWeek.add(
    const Duration(days: 6, hours: 23, minutes: 59, seconds: 59),
  );

  return [startOfWeek, endOfWeek];
}

List<DateTime> getCurrentMonthRange({DateTime? date}) {
  final now = date ?? DateTime.now();

  // Start of the month (1st day of the month 00:00)
  final startOfMonth = DateTime(now.year, now.month, 1);

  // End of the month (last day of the month 11:59:59 PM)
  final endOfMonth = DateTime(now.year, now.month + 1, 0);

  return [startOfMonth, endOfMonth];
}

void shareDriverApp() {
  final String message = '''
🚗 Drive with Uprides – Enjoy 0% commission for every trip!

Join Uprides Driver App and start getting ride requests quickly with flexible hours and better earnings.

📲 Download now:
▶️ Google Play: $playStoreLink  
 App Store: $appStoreLink

Download now and hit the road with confidence! 🛣️
''';

  SharePlus.instance.share(
    ShareParams(text: message),
  );
}

void copyDriverAppToClipboard(BuildContext context) {
  final String message = '''
🚗 Drive with Uprides – Enjoy 0% commission for every trip!

Join Uprides Driver App and start getting ride requests quickly with flexible hours and better earnings.

📲 Download now:
▶️ Google Play: $playStoreLink  
 App Store: $appStoreLink

Download now and hit the road with confidence! 🛣️
''';

  Clipboard.setData(ClipboardData(text: message));

  showSnackBar(context, "Uprides Driver App link copied. Ready to share!");
}

Future<bool> hasNotificationPermission() async {
  NotificationSettings settings =
      await FirebaseMessaging.instance.getNotificationSettings();
  return settings.authorizationStatus == AuthorizationStatus.authorized ||
      settings.authorizationStatus == AuthorizationStatus.provisional;
}

firebasePhoneAuth() async {
  print("firebasePhoneAuth");
  final FirebaseAuth _auth = FirebaseAuth.instance;
  await _auth.verifyPhoneNumber(
    phoneNumber: "+923328800424",
    verificationCompleted: (PhoneAuthCredential credential) async {
      await _auth.signInWithCredential(credential);
      print("Auto verification completed");
    },
    verificationFailed: (FirebaseAuthException e) {
      print("Verification failed: ${e.message}");
    },
    codeSent: (String verificationId, int? resendToken) {
      // setState(() {
      //   _otpSent = true;
      //   _verificationId = verificationId;
      // });
      print("OTP sent: $verificationId");
    },
    codeAutoRetrievalTimeout: (String verificationId) {
      // _verificationId = verificationId;
    },
  );
}

Future<Position?> getLastStoredLocation() async {
  // It's good practice to check if location services are enabled
  // and if permissions are granted, though getLastKnownPosition
  // might still return a value even if not currently enabled/granted.
  // However, for reliable future use, these checks are crucial.
  try {
    // Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('❌ Location services are disabled.');
      return null; // early exit, or show dialog to user
    }

    // Check current permission
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      // Request permission (only once here)
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('❌ Location permission denied by user.');
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print('❌ Location permission permanently denied.');
      return null;
    }

    // Now safe to get location
    final position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
      accuracy: LocationAccuracy.high,
    ));

    if (position != null) {
      print(
          '✅ Last Known Location: ${position.latitude}, ${position.longitude}');
      return position;
    } else {
      print('⚠️ No last known location available.');
    }

    return position;
  } catch (e) {
    print('🚨 Error getting last known location: $e');
    return null;
  }
}




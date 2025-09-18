// extension Gradient on String {
//   String get phoneNumber {
//     String phoneNumber = this;
//     // Check if the phone number has exactly 10 digits
//     if (phoneNumber.length < 10) {
//       throw ArgumentError('Phone number must have exactly 10 digits');
//     }

//     // Extract parts of the phone number
//     String dial = phoneNumber.substring(0, phoneNumber.length - 10); //
//     String firstPart = phoneNumber.substring(
//         phoneNumber.length - 10, phoneNumber.length - 6); // 7123
//     String secondPart = phoneNumber.substring(
//         phoneNumber.length - 6, phoneNumber.length - 3); // 123
//     String thirdPart = phoneNumber.substring(phoneNumber.length - 3); // 456

//     // Concatenate parts with spaces
//     return '$dial $firstPart $secondPart $thirdPart';
//   }
// }

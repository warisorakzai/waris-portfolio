import 'package:flutter/material.dart';
import 'package:azixkhan/configs/app_dimensions.dart';
import 'package:azixkhan/configs/app_theme.dart';
import 'package:azixkhan/configs/app_typography.dart';

class ToolTechWidget extends StatelessWidget {
  final String techName;

  const ToolTechWidget({super.key, required this.techName});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.play_arrow,
          color: AppTheme.c!.primary,
          size: AppDimensions.normalize(6),
        ),
        Text(
          " $techName ",
          style: AppText.l1b,
        )
      ],
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:azixkhan/configs/app_dimensions.dart';
// import 'package:azixkhan/configs/app_theme.dart';
// import 'package:azixkhan/configs/app_typography.dart';

// class ToolTechWidget extends StatelessWidget {
//   final String techName;

//   const ToolTechWidget({super.key, required this.techName});

//   @override
//   Widget build(BuildContext context) {
//     // Split the string at the first colon
//     final parts = techName.split(':');
//     final title = parts[0].trim();
//     final content = parts.length > 1 ? parts[1].trim() : '';

//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(
//           Icons.play_arrow,
//           color: AppTheme.c!.primary,
//           size: AppDimensions.normalize(6),
//         ),
//         Expanded(
//           child: RichText(
//             text: TextSpan(
//               style: AppText.l1, // base style
//               children: [
//                 TextSpan(
//                   text: '$title: ',
//                   style: AppText.l1b, // bold title
//                 ),
//                 TextSpan(
//                   text: content,
//                   style: AppText.l1, // normal text for content
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

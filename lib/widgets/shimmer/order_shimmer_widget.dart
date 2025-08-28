// import 'package:flutter/material.dart';
// import 'package:calmira/utils/constants/colors.dart';
// import 'package:shimmer/shimmer.dart';

// Widget buildShimmerOrderCard() {
//   return Card(
//     color: AppColors.primary,
//     margin: const EdgeInsets.only(bottom: 16),
//     child: Column(
//       children: [
//         // Shimmer for the Order ID text placeholder
//         // Padding(
//         //   padding: const EdgeInsets.only(top: 8.0),
//         //   child: Shimmer.fromColors(
//         //     baseColor: AppColors.secondary,
//         //     highlightColor: AppColors.buttonDisabled,
//         //     child: Text(
//         //       'Order ID...',
//         //       style: TextStyle(
//         //         fontSize: 16,
//         //         color: Colors.black, // This color is overridden by shimmer
//         //         fontWeight: FontWeight.w400,
//         //       ),
//         //     ),
//         //   ),
//         // ),
//         // Shimmer for the card content mimicking ListTile structure

//         Card(
//           // color: AppColors.secondary,
//           child: ListTile(
//             contentPadding: const EdgeInsets.symmetric(horizontal: 16),
//             // Title shimmer placeholder
//             title: Shimmer.fromColors(
//               baseColor: AppColors.buttonPrimary,
//               highlightColor: AppColors.buttonDisabled,
//               child: Text(
//                 'Name...',
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.white, // This color is overridden by shimmer
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//             ),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 8),
//                 // First line of subtitle shimmer
//                 Shimmer.fromColors(
//                   baseColor: AppColors.buttonPrimary,
//                   highlightColor: AppColors.buttonDisabled,
//                   child: Text(
//                     'Document Type...',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color:
//                           Colors.white, // This color is overridden by shimmer
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 // Second line of subtitle shimmer
//                 Shimmer.fromColors(
//                   baseColor: AppColors.buttonPrimary,
//                   highlightColor: AppColors.buttonDisabled,
//                   child: Text(
//                     'Urgency...',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color:
//                           Colors.white, // This color is overridden by shimmer
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 4),

//                 // Third line (e.g., date) shimmer placeholder
//                 Shimmer.fromColors(
//                   baseColor: AppColors.buttonPrimary,
//                   highlightColor: AppColors.buttonDisabled,
//                   child: Text(
//                     'Date...',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color:
//                           Colors.white, // This color is overridden by shimmer
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             // Trailing button shimmer placeholder
//             trailing: Shimmer.fromColors(
//               baseColor: AppColors.buttonPrimary,
//               highlightColor: AppColors.buttonDisabled,
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: AppColors.primary,
//                   borderRadius: BorderRadius.all(Radius.circular(12)),
//                 ),
//                 height: 56,
//                 width: 100,
//               ),
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class OrderCardShimmerLoading extends StatelessWidget {
  const OrderCardShimmerLoading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Light/dark–aware shimmer colors
    final baseColor = isDark ? Colors.grey[700]! : Colors.grey[300]!;
    final highlightColor = isDark ? Colors.grey[500]! : Colors.grey[100]!;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Card(
        color: theme.cardColor,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title line
              Container(
                width: 140,
                height: 20,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              const SizedBox(height: 12),
              const SizedBox(height: 12),
              // Three detail lines
              Container(
                width: double.infinity,
                height: 14,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: MediaQuery.of(context).size.width * 0.6,
                height: 14,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: 100,
                height: 14,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              const SizedBox(height: 16),
              const Divider(),

              // Button stub
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 100,
                  height: 36,
                  decoration: BoxDecoration(
                    color: baseColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

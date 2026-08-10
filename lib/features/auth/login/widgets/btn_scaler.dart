//
//
// NOT TO BE USED CURRENTLY FOR GOOGLE CONTINUE BUTTON
//
//

// import 'package:flutter/material.dart';

// class BtnScaler extends StatelessWidget {
//   final Widget child;
//   const BtnScaler({super.key, required this.child});

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final maxWidth = constraints.maxWidth;

//         final rawScale = MediaQuery.textScalerOf(context).scale(1.0);
//         final scale = rawScale.clamp(1.0, 1.1);

//         final baseWidth = 189.0; // normal button width
//         final scaledWidth = baseWidth * scale;

//         final finalScale = scaledWidth > maxWidth
//             ? maxWidth / baseWidth
//             : scale;

//         return Transform.scale(
//           scale: finalScale,
//           alignment: Alignment.center,
//           child: child,
//         );
//       },
//     );
//   }
// }

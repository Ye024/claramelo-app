// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/material.dart';

class StarRatingSelector extends StatelessWidget {
  const StarRatingSelector({
    super.key,
    this.width,
    this.height,
    this.rating = 5,
    this.label = 'Calificación',
  });

  final double? width;
  final double? height;
  final int? rating;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final safeRating = (rating ?? 5).clamp(0, 5);
    final safeLabel =
        (label == null || label!.trim().isEmpty) ? 'Calificación' : label!;

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F0E0),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1DBCA), width: 1.2),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                safeLabel,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF542617),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(5, (index) {
                final filled = index < safeRating;
                return Icon(
                  filled ? Icons.star_rounded : Icons.star_border_rounded,
                  size: 20,
                  color: filled
                      ? const Color(0xFFB05007)
                      : const Color(0xFFC87F4E),
                );
              }),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF0E7),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFF1DBCA)),
              ),
              child: Text(
                '$safeRating/5',
                style: const TextStyle(
                  color: Color(0xFF542617),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

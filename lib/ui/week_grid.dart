import 'package:flutter/material.dart';

import '../services/date_helper.dart';

class WeekGrid extends StatelessWidget {
  const WeekGrid({
    super.key,
    required this.doneDays,
    required this.color,
  });

  final Set<String> doneDays;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final days = lastNDays(7);
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        for (final d in days)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: doneDays.contains(d)
                    ? color
                    : Colors.grey.withOpacity(0.18),
              ),
            ),
          ),
      ],
    );
  }
}

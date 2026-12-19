import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';
import '../utils/date_helpers.dart';

/// Compact row used in the "Coming up" section of the dashboard.
class UpcomingTile extends StatelessWidget {
  const UpcomingTile({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final days = DateHelpers.daysFromToday(task.deadline);
    final overdue = days < 0;
    final tint = overdue ? AppColors.dangerSoft : AppColors.softBlue;
    final tintText = overdue ? AppColors.danger : AppColors.navy;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: tint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${task.deadline.day}',
                  style: TextStyle(
                    color: tintText,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),
                Text(
                  DateHelpers.month(task.deadline),
                  style: TextStyle(color: tintText, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  task.subject,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            DateHelpers.relative(task.deadline),
            style: TextStyle(
              color: overdue ? AppColors.danger : AppColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:oprec_mob/theme.dart';
import 'package:oprec_mob/models/task_model.dart';

class TaskCard extends StatelessWidget {
    final TaskItem task;
    final VoidCallback onToggleComplete;
    final VoidCallback onDelete;

    const TaskCard({
        super.key,
        required this.task,
        required this.onToggleComplete,
        required this.onDelete,
    });

    @override
    Widget build(BuildContext context) {
        final p = task.priority.toLowerCase();
        final Color badgeBg = p == 'high'
            ? ColorPalette.highBg
            : (p == 'medium' ? ColorPalette.mediumBgLight : ColorPalette.lowBg);
        final Color badgeFg = p == 'high'
            ? ColorPalette.highText
            : (p == 'medium' ? ColorPalette.mediumColor : ColorPalette.lowText);

        return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
                color: ColorPalette.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: ColorPalette.border),
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                //Tanggal dan hapus
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                        Row(
                            children: [
                                const Icon(Icons.calendar_today_outlined, size: 14, color: ColorPalette.caption),
                                const SizedBox(width: 5),
                                Text(task.date, style: const TextStyle(fontSize: 10, color: ColorPalette.caption)),
                            ],
                        ),
                        GestureDetector(
                            onTap: onDelete,
                            child: Icon(Icons.delete_outline_rounded, size: 18, color: ColorPalette.textBlack.withValues(alpha: 0.5)),
                        ),
                    ],
                ),
                const SizedBox(height: 14),

                //Prioritas dan nama tugas
                Row(
                    children: [
                        Container(
                            constraints: const BoxConstraints(minWidth: 49, minHeight: 24),
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: badgeBg,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: ColorPalette.border),
                            ),
                            child: Text(
                                task.priority,
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: badgeFg,
                                ),
                            ),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text(task.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: ColorPalette.taskTitle)),
                                    const SizedBox(height: 2),
                                    Text(task.description, style: const TextStyle(fontSize: 11, color: ColorPalette.caption)),
                                ],
                            ),
                        ),
                    ],
                ),
                const SizedBox(height: 14),

                //Sisa hari dan selesai
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                        Text(task.remainingDays, style: const TextStyle(fontSize: 10, color: ColorPalette.caption)),
                        GestureDetector(
                            onTap: onToggleComplete,
                            child: Container(
                                height: 32,
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: task.isCompleted ? ColorPalette.lowBg : ColorPalette.white,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(color: ColorPalette.border),
                                ),
                                child: Text(
                                    'Selesai',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: task.isCompleted ? ColorPalette.lowText : ColorPalette.textBlack.withValues(alpha: 0.5),
                                    ),
                                ),
                            ),
                        ),
                    ],
                ),
            ],
        ),
    );
}
}
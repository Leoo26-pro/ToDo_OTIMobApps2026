import 'package:flutter/material.dart';
import 'package:oprec_mob/theme.dart';

class StatCard extends StatelessWidget {
    final String count;
    final String label;

    const StatCard({super.key, required this.count, required this.label});

    @override
    Widget build(BuildContext context) {
        return Expanded(
            child: Container(
                height: 87,
                decoration: BoxDecoration(
                    color: ColorPalette.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: ColorPalette.border),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Text(
                            count,
                            style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: ColorPalette.textBlack,
                                height: 1.2,
                            ),
                        ),
                        const SizedBox(height: 2),
                        Text(label, style: const TextStyle(fontSize: 12, color: ColorPalette.subtitle)),
                    ],
                ),
            ),
        );
    }
}
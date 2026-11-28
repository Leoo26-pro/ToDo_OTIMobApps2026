import 'package:flutter/material.dart';
import 'package:oprec_mob/theme.dart';

class Background extends StatelessWidget {
    final Widget child;
    final bool flipCircles;

    const Background ({
        super.key,
        required this.child,
        this.flipCircles = false,
    });

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor: ColorPalette.background,
            resizeToAvoidBottomInset: false,
            body: Stack(
                children: [
                    Positioned(
                        top: -176,
                        left: flipCircles ? null : -190,
                        right: flipCircles ? -190 : null,
                        child: _buildCircle(501, 501),
                    ),
                    Positioned(
                        bottom: -245,
                        right: flipCircles ? null : -160,
                        left: flipCircles ? -160 : null,
                        child: _buildCircle(356, 357),
                    ),
                    SafeArea(child: child),
                ],
            ),
        );
    }


    Widget _buildCircle(double width, double height) {
        return Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                        ColorPalette.circle.withValues(alpha: 0.85),
                        ColorPalette.background.withValues(alpha: 0.0),
                    ],
                ),
            ),
        );
    }
}
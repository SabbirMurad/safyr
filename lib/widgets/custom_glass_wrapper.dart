import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class CustomGlassWrapper extends StatefulWidget {
  final Widget child;
  final double? thickness;
  final double blur;
  final double ambientStrength;
  final LiquidShape? shape;
  final Radius? borderRadius;
  final VoidCallback? onTap;
  final double width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const CustomGlassWrapper({
    super.key,
    required this.child,
    required this.width,
    this.padding,
    this.margin,
    this.height,
    this.thickness,
    this.blur = 4,
    this.ambientStrength = 3,
    this.shape,
    this.borderRadius,
    this.onTap,
  });

  @override
  State<CustomGlassWrapper> createState() => _CustomGlassWrapperState();
}

class _CustomGlassWrapperState extends State<CustomGlassWrapper> {
  @override
  Widget build(BuildContext context) {
    final Widget child = widget.padding == null
        ? widget.child
        : Padding(padding: widget.padding!, child: widget.child);

    final glass = Container(
      width: widget.width,
      height: widget.height,
      margin: widget.margin,
      child: LiquidGlass(
        settings: LiquidGlassSettings(
          blur: widget.blur,
          ambientStrength: widget.ambientStrength,
          lightAngle: -0.2 * pi,
          glassColor: Color(0xfff2f2f2).withValues(alpha: 0.5),
          thickness: widget.thickness ?? 25.w,
        ),
        shape:
            widget.shape ??
            LiquidRoundedRectangle(
              borderRadius: widget.borderRadius ?? Radius.circular(16.r),
            ),
        child: child,
      ),
    );

    return widget.onTap != null
        ? GestureDetector(onTap: widget.onTap, child: glass)
        : glass;
  }
}

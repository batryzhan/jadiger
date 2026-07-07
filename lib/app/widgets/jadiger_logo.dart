import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Логотип Jadiger.
///
/// `logo.svg` перекрашен в золото `#A37E36` (единственный акцент дизайн-системы;
/// чистый `#000000` запрещён). Рендерится через `flutter_svg`.
class JadigerLogo extends StatelessWidget {
  const JadigerLogo({super.key, this.height = 40, this.color});

  /// Высота логотипа. Ширина масштабируется по aspect-ratio (1024×816).
  final double height;

  /// Если задано — переопределяет заливку (иначе золото из SVG).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/logo.svg',
      height: height,
      colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
    );
  }
}

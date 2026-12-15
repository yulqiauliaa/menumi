import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';

/// Logo resmi Menumi yang dirender dari aset SVG (`assets/images/logo.svg`).
class MenumiLogo extends StatelessWidget {
  const MenumiLogo({
    super.key,
    this.size = 88,
    this.showShadow = true,
  });

  static const assetPath = 'assets/images/logo.svg';

  final double size;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: ClipOval(
        child: SvgPicture.asset(
          assetPath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          semanticsLabel: 'Logo ${AppConstants.appName}',
        ),
      ),
    );
  }
}

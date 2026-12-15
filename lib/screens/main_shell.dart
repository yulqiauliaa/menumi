import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';

/// Kerangka utama setelah login: berisi Bottom Navigation Bar sesuai desain Figma
/// dengan urutan: Home · Explore (Resep) · Bahan · Jadwal (Meal Plan) · Profil.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      // Tekan tab yang sedang aktif = kembali ke halaman awal tab itu.
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.navBackground,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppSizes.radiusL),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 70,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavIconItem(
                  label: 'Home',
                  isSelected: currentIndex == 0,
                  onTap: () => _onTap(0),
                  icon: _FigmaNavIcon(
                    size: const Size(28, 26),
                    painter: _HomeNavPainter(
                      color: _iconColor(currentIndex == 0),
                      cutoutColor: AppColors.navBackground,
                    ),
                  ),
                ),
                _NavIconItem(
                  label: 'Explore',
                  isSelected: currentIndex == 1,
                  onTap: () => _onTap(1),
                  icon: _FigmaNavIcon(
                    size: const Size(28, 26),
                    painter: _SearchNavPainter(
                      color: _iconColor(currentIndex == 1),
                    ),
                  ),
                ),
                _NavIconItem(
                  label: 'Bahan',
                  isSelected: currentIndex == 2,
                  onTap: () => _onTap(2),
                  icon: _FigmaNavIcon(
                    size: const Size(38, 28),
                    painter: _AddIngredientNavPainter(
                      color: _iconColor(currentIndex == 2),
                      cutoutColor: AppColors.navBackground,
                    ),
                  ),
                ),
                _NavIconItem(
                  label: 'Jadwal',
                  isSelected: currentIndex == 3,
                  onTap: () => _onTap(3),
                  icon: _FigmaNavIcon(
                    size: const Size(32, 24),
                    painter: _ScheduleNavPainter(
                      color: _iconColor(currentIndex == 3),
                      cutoutColor: AppColors.navBackground,
                    ),
                  ),
                ),
                _NavIconItem(
                  label: 'Profil',
                  isSelected: currentIndex == 4,
                  onTap: () => _onTap(4),
                  icon: _FigmaNavIcon(
                    size: const Size(28, 26),
                    painter: _ProfileNavPainter(
                      color: _iconColor(currentIndex == 4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _iconColor(bool isSelected) {
    return isSelected
        ? AppColors.primary
        : AppColors.primary.withValues(alpha: 0.78);
  }
}

class _NavIconItem extends StatelessWidget {
  const _NavIconItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.icon,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: Tooltip(
        message: label,
        child: InkResponse(
          onTap: onTap,
          radius: 28,
          splashColor: AppColors.blush.withValues(alpha: 0.6),
          highlightColor: AppColors.blush.withValues(alpha: 0.35),
          child: SizedBox(
            width: 58,
            height: 58,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 30,
                  child: Center(child: icon),
                ),
                const SizedBox(height: 5),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: isSelected ? 8 : 0,
                  height: isSelected ? 8 : 0,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FigmaNavIcon extends StatelessWidget {
  const _FigmaNavIcon({required this.size, required this.painter});

  final Size size;
  final CustomPainter painter;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width,
      height: size.height,
      child: CustomPaint(painter: painter),
    );
  }
}

/// 1. Ikon Home solid sesuai Figma: atap miring + badan rumah + potongan pintu.
class _HomeNavPainter extends CustomPainter {
  const _HomeNavPainter({required this.color, required this.cutoutColor});

  final Color color;
  final Color cutoutColor;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    final house = Path()
      ..moveTo(w * 0.50, h * 0.04)
      ..lineTo(w * 0.96, h * 0.46)
      ..lineTo(w * 0.84, h * 0.46)
      ..lineTo(w * 0.84, h * 0.94)
      ..quadraticBezierTo(w * 0.84, h * 0.98, w * 0.78, h * 0.98)
      ..lineTo(w * 0.22, h * 0.98)
      ..quadraticBezierTo(w * 0.16, h * 0.98, w * 0.16, h * 0.94)
      ..lineTo(w * 0.16, h * 0.46)
      ..lineTo(w * 0.04, h * 0.46)
      ..close();

    canvas.drawPath(house, fill);

    // Potongan pintu di bagian tengah bawah
    final door = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.40, h * 0.62, w * 0.20, h * 0.36),
      topLeft: const Radius.circular(3),
      topRight: const Radius.circular(3),
    );
    canvas.drawRRect(door, Paint()..color = cutoutColor);
  }

  @override
  bool shouldRepaint(covariant _HomeNavPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.cutoutColor != cutoutColor;
  }
}

/// 2. Ikon Explore (kaca pembesar garis ramping) sesuai Figma.
class _SearchNavPainter extends CustomPainter {
  const _SearchNavPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width * 0.42, size.height * 0.42);
    final radius = size.height * 0.34;
    canvas.drawCircle(center, radius, stroke);

    canvas.drawLine(
      Offset(center.dx + radius * 0.72, center.dy + radius * 0.72),
      Offset(size.width * 0.88, size.height * 0.92),
      stroke..strokeWidth = 2.7,
    );
  }

  @override
  bool shouldRepaint(covariant _SearchNavPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

/// 3. Ikon Bahan sesuai Figma: piring dengan tanda '+' diapit garpu & pisau.
class _AddIngredientNavPainter extends CustomPainter {
  const _AddIngredientNavPainter({
    required this.color,
    required this.cutoutColor,
  });

  final Color color;
  final Color cutoutColor;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final center = Offset(size.width / 2, size.height / 2);

    // Piring bulat di tengah
    const plateRadius = 10.2;
    canvas.drawCircle(center, plateRadius, fill);

    // Tanda '+' di tengah piring
    final plusPaint = Paint()
      ..color = cutoutColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.1
      ..strokeCap = StrokeCap.round;

    const arm = 4.6;
    canvas.drawLine(
      Offset(center.dx - arm, center.dy),
      Offset(center.dx + arm, center.dy),
      plusPaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - arm),
      Offset(center.dx, center.dy + arm),
      plusPaint,
    );

    // Garpu di sisi kiri (3 gigi + gagang vertikal)
    final forkX = center.dx - plateRadius - 5.0;
    canvas.drawLine(
      Offset(forkX, size.height * 0.08),
      Offset(forkX, size.height * 0.92),
      stroke,
    );
    canvas.drawLine(
      Offset(forkX - 2.3, size.height * 0.08),
      Offset(forkX - 2.3, size.height * 0.40),
      stroke,
    );
    canvas.drawLine(
      Offset(forkX + 2.3, size.height * 0.08),
      Offset(forkX + 2.3, size.height * 0.40),
      stroke,
    );
    final forkHead = Path()
      ..moveTo(forkX - 2.3, size.height * 0.40)
      ..quadraticBezierTo(
        forkX,
        size.height * 0.50,
        forkX + 2.3,
        size.height * 0.40,
      );
    canvas.drawPath(forkHead, stroke);

    // Pisau di sisi kanan (bilah penuh + gagang)
    final knifeX = center.dx + plateRadius + 5.2;
    canvas.drawLine(
      Offset(knifeX, size.height * 0.12),
      Offset(knifeX, size.height * 0.92),
      stroke..strokeWidth = 1.9,
    );
    final blade = Path()
      ..moveTo(knifeX + 0.5, size.height * 0.08)
      ..quadraticBezierTo(
        knifeX - 4.0,
        size.height * 0.22,
        knifeX - 2.4,
        size.height * 0.54,
      )
      ..lineTo(knifeX + 0.5, size.height * 0.54)
      ..close();
    canvas.drawPath(blade, fill);
  }

  @override
  bool shouldRepaint(covariant _AddIngredientNavPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.cutoutColor != cutoutColor;
  }
}

/// 4. Ikon Jadwal sesuai Figma: papan jadwal 3 kolom dengan 3 bar timeline.
class _ScheduleNavPainter extends CustomPainter {
  const _ScheduleNavPainter({required this.color, required this.cutoutColor});

  final Color color;
  final Color cutoutColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final board = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, w, h),
      const Radius.circular(5),
    );
    canvas.drawRRect(board, Paint()..color = color);

    // 2 garis vertikal tipis pemisah 3 kolom
    final dividerPaint = Paint()
      ..color = cutoutColor
      ..strokeWidth = 1.5;
    canvas.drawLine(Offset(w * 0.34, 0), Offset(w * 0.34, h), dividerPaint);
    canvas.drawLine(Offset(w * 0.67, 0), Offset(w * 0.67, h), dividerPaint);

    // 3 bar horizontal bergaya Gantt / timeline
    final barPaint = Paint()
      ..color = cutoutColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7;
    final barFill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    void drawPill(double left, double top, double width, double height) {
      final pill = RRect.fromRectAndRadius(
        Rect.fromLTWH(left, top, width, height),
        Radius.circular(height / 2),
      );
      canvas.drawRRect(pill, barFill);
      canvas.drawRRect(pill, barPaint);
    }

    drawPill(w * 0.10, h * 0.15, w * 0.42, h * 0.21);
    drawPill(w * 0.44, h * 0.40, w * 0.46, h * 0.21);
    drawPill(w * 0.28, h * 0.66, w * 0.48, h * 0.21);
  }

  @override
  bool shouldRepaint(covariant _ScheduleNavPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.cutoutColor != cutoutColor;
  }
}

/// 5. Ikon Profil solid sesuai Figma: kepala bulat + bahu melengkung lebar.
class _ProfileNavPainter extends CustomPainter {
  const _ProfileNavPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    // Kepala
    canvas.drawCircle(Offset(w * 0.50, h * 0.28), h * 0.23, fill);

    // Bahu / badan
    final shoulders = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.10, h * 0.58, w * 0.80, h * 0.38),
      topLeft: Radius.circular(h * 0.24),
      topRight: Radius.circular(h * 0.24),
      bottomLeft: const Radius.circular(6),
      bottomRight: const Radius.circular(6),
    );
    canvas.drawRRect(shoulders, fill);
  }

  @override
  bool shouldRepaint(covariant _ProfileNavPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

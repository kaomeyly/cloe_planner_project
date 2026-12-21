import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    super.key,
    required this.label,
    required this.onPressed,
    this.colors = const [AppColors.primary, Color(0xFF9B87E8)],
    this.textColor = AppColors.primaryDark,
    this.begin = Alignment.centerLeft,
    this.end = Alignment.centerRight,
  });

  final String label;
  final VoidCallback? onPressed;
  final List<Color> colors; // the colors that get mixed
  final Color textColor;
  final Alignment begin;
  final Alignment end;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20);

    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: Container(
        width: double.infinity,
        height: 58,
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(colors: colors, begin: begin, end: end),
          boxShadow: [
            BoxShadow(
              color: colors.first.withValues(alpha: 0.6),
              blurRadius: 24,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: radius,
            onTap: onPressed,
            child: Center(
              child: Text(
                label,
                style: GoogleFonts.fredoka(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

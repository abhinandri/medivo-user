
import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  static const Color _primary = Color(0xFF0090C8);
  static const Color _textDark = Color(0xFF0D1B2E);
  static const Color _textLight = Color(0xFF9BB5CC);
  static const Color _border = Color(0xFFE4EEF7);

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _border,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF16324F).withOpacity(0.045),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(
              Icons.search_rounded,
              color: _primary,
              size: 23,
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Search doctors, specialties...',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _textLight,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.1,
                ),
              ),
            ),
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFE0F7FF),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.tune_rounded,
                color: _primary,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
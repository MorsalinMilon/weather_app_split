// ───────────── widgets/glass_card.dart ─────────────
// কাজ: কাচের মতো ঝাপসা কার্ড, যা সব জায়গায় বারবার ব্যবহার হয়

import 'dart:ui'; // ImageFilter.blur এর জন্য

import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final String title; // কার্ডের শিরোনাম
  final IconData icon; // শিরোনামের icon
  final Widget child; // ভেতরের বিষয়বস্তু

  const GlassCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(36),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withAlpha(50)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 15, color: Colors.white.withAlpha(190)),
                  const SizedBox(width: 6),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 11.5,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withAlpha(190),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────── widgets/hourly_card.dart ─────────────
// কাজ: এখন থেকে পরবর্তী ২৪ ঘণ্টার পূর্বাভাস দেখানো

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/weather.dart';
import '../utils/look.dart';
import 'glass_card.dart';

class HourlyCard extends StatelessWidget {
  final Weather weather; // আবহাওয়ার data
  final String Function(double) t; // তাপমাত্রা format করার function (°C/°F)

  const HourlyCard({super.key, required this.weather, required this.t});

  @override
  Widget build(BuildContext context) {
    final w = weather;
    // বর্তমান সময় ঘণ্টায় নামানো
    final now = DateTime(w.time.year, w.time.month, w.time.day, w.time.hour);
    int start = w.hours.indexWhere((h) => !h.time.isBefore(now));
    if (start < 0) start = 0;
    final end = (start + 24).clamp(0, w.hours.length);
    final list = w.hours.sublist(start, end); // ২৪ ঘণ্টার অংশ

    return GlassCard(
      title: 'HOURLY FORECAST',
      icon: Icons.access_time_rounded,
      child: SizedBox(
        height: 118,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(width: 18),
          itemBuilder: (_, i) {
            final h = list[i];
            final isNow = i == 0;
            final dayFlag = h.time.hour >= 6 && h.time.hour < 19;
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isNow ? 'Now' : DateFormat('h a').format(h.time),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isNow ? FontWeight.w700 : FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                Icon(
                  Look.icon(h.code, dayFlag),
                  size: 26,
                  color: Look.iconColor(h.code, dayFlag),
                ),
                Text(
                  h.rain > 0 ? '${h.rain}%' : ' ',
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF9BE7FF)),
                ),
                Text(
                  t(h.temp),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

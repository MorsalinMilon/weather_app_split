// ───────────── widgets/daily_card.dart ─────────────
// কাজ: ৭ দিনের পূর্বাভাস এবং রঙিন তাপমাত্রা বার দেখানো

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/weather.dart';
import '../utils/look.dart';
import 'glass_card.dart';

class DailyCard extends StatelessWidget {
  final Weather weather;
  final String Function(double) t; // তাপমাত্রা format করার function

  const DailyCard({super.key, required this.weather, required this.t});

  @override
  Widget build(BuildContext context) {
    final w = weather;
    // সপ্তাহের সবচেয়ে কম ও বেশি তাপমাত্রা (বার মাপার জন্য)
    final weekMin = w.days.map((d) => d.min).reduce((a, b) => a < b ? a : b);
    final weekMax = w.days.map((d) => d.max).reduce((a, b) => a > b ? a : b);
    final span = (weekMax - weekMin) == 0 ? 1 : (weekMax - weekMin);

    return GlassCard(
      title: '7-DAY FORECAST',
      icon: Icons.calendar_month_rounded,
      child: Column(
        children: [
          for (int i = 0; i < w.days.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Row(
                children: [
                  // দিনের নাম
                  SizedBox(
                    width: 50,
                    child: Text(
                      i == 0
                          ? 'Today'
                          : DateFormat('EEE').format(w.days[i].date),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  // icon
                  Icon(
                    Look.icon(w.days[i].code, true),
                    size: 24,
                    color: Look.iconColor(w.days[i].code, true),
                  ),
                  // বৃষ্টির সম্ভাবনা
                  SizedBox(
                    width: 42,
                    child: Text(
                      w.days[i].rain > 0 ? ' ${w.days[i].rain}%' : '',
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFF9BE7FF)),
                    ),
                  ),
                  // সর্বনিম্ন তাপমাত্রা
                  SizedBox(
                    width: 36,
                    child: Text(
                      t(w.days[i].min),
                      textAlign: TextAlign.right,
                      style: TextStyle(
                          fontSize: 14, color: Colors.white.withAlpha(190)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // রঙিন বার
                  Expanded(
                    child: LayoutBuilder(
                      builder: (_, c) {
                        final left =
                            (w.days[i].min - weekMin) / span * c.maxWidth;
                        final width =
                            ((w.days[i].max - w.days[i].min) /
                                    span *
                                    c.maxWidth)
                                .clamp(8.0, c.maxWidth);
                        return Stack(
                          children: [
                            Container(
                              height: 6,
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(50),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            Positioned(
                              left: left.clamp(0.0, c.maxWidth - width),
                              child: Container(
                                height: 6,
                                width: width,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF80D8FF),
                                      Color(0xFFFFCA28),
                                      Color(0xFFFF7043),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  // সর্বোচ্চ তাপমাত্রা
                  SizedBox(
                    width: 36,
                    child: Text(
                      t(w.days[i].max),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ───────────── widgets/details_grid.dart ─────────────
// কাজ: ৮টি তথ্য-টাইল (feels like, humidity, wind, pressure, UV ...) দেখানো

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/weather.dart';
import '../utils/look.dart';
import 'glass_card.dart';

// একটি টাইলের তথ্য (শুধু এই ফাইলে ব্যবহার হয়, তাই _ দিয়ে private)
class _Tile {
  final IconData icon;
  final String title;
  final String value;
  final String note;
  _Tile(this.icon, this.title, this.value, this.note);
}

class DetailsGrid extends StatelessWidget {
  final Weather weather;
  final String Function(double) t; // তাপমাত্রা format করার function

  const DetailsGrid({super.key, required this.weather, required this.t});

  @override
  Widget build(BuildContext context) {
    final w = weather;
    final today = w.days.first; // আজকের তথ্য

    final tiles = <_Tile>[
      _Tile(Icons.thermostat_rounded, 'FEELS LIKE', t(w.feels),
          w.feels > w.temp ? 'Feels warmer' : 'Feels cooler or same'),
      _Tile(Icons.water_drop_outlined, 'HUMIDITY', '${w.humidity}%',
          w.humidity > 70
              ? 'Quite humid'
              : w.humidity < 35
                  ? 'Dry air'
                  : 'Comfortable'),
      _Tile(Icons.air_rounded, 'WIND', '${w.wind.round()} km/h',
          'From ${Look.compass(w.windDir)}'),
      _Tile(Icons.speed_rounded, 'PRESSURE', '${w.pressure.round()} hPa',
          w.pressure < 1009 ? 'Low' : (w.pressure > 1022 ? 'High' : 'Normal')),
      _Tile(Icons.wb_sunny_outlined, 'UV INDEX', today.uv.round().toString(),
          Look.uvLabel(today.uv)),
      _Tile(Icons.umbrella_outlined, 'RAIN CHANCE', '${today.rain}%', 'Today'),
      _Tile(Icons.wb_twilight_rounded, 'SUNRISE',
          DateFormat('h:mm a').format(today.sunrise), 'Morning'),
      _Tile(Icons.nights_stay_outlined, 'SUNSET',
          DateFormat('h:mm a').format(today.sunset), 'Evening'),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.35,
      children: [
        for (final tile in tiles)
          GlassCard(
            title: tile.title,
            icon: tile.icon,
            child: Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    tile.value,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    tile.note,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withAlpha(200),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

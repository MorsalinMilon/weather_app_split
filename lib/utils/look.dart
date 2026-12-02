// ───────────── utils/look.dart ─────────────
// কাজ: weather code থেকে লেখা, icon, রঙ, gradient ইত্যাদি বানানো

import 'package:flutter/material.dart'; // IconData, Color, Icons এর জন্য

class Look {
  // code → লেখা
  static String describe(int code) {
    if (code == 0) return 'Clear sky';
    if (code == 1) return 'Mainly clear';
    if (code == 2) return 'Partly cloudy';
    if (code == 3) return 'Overcast';
    if (code == 45 || code == 48) return 'Foggy';
    if (code >= 51 && code <= 55) return 'Drizzle';
    if (code == 56 || code == 57) return 'Freezing drizzle';
    if (code >= 61 && code <= 65) return 'Rain';
    if (code == 66 || code == 67) return 'Freezing rain';
    if (code >= 71 && code <= 75) return 'Snowfall';
    if (code == 77) return 'Snow grains';
    if (code >= 80 && code <= 82) return 'Rain showers';
    if (code == 85 || code == 86) return 'Snow showers';
    if (code == 95) return 'Thunderstorm';
    if (code == 96 || code == 99) return 'Thunderstorm with hail';
    return 'Unknown';
  }

  // code → icon
  static IconData icon(int code, bool isDay) {
    if (code == 0 || code == 1) {
      return isDay ? Icons.wb_sunny_rounded : Icons.nightlight_round;
    }
    if (code == 2) return isDay ? Icons.wb_cloudy_rounded : Icons.cloud_queue;
    if (code == 3) return Icons.cloud_rounded;
    if (code == 45 || code == 48) return Icons.blur_on_rounded;
    if (code >= 51 && code <= 57) return Icons.grain_rounded;
    if (code >= 61 && code <= 67) return Icons.water_drop_rounded;
    if (code >= 71 && code <= 77) return Icons.ac_unit_rounded;
    if (code >= 80 && code <= 82) return Icons.umbrella_rounded;
    if (code == 85 || code == 86) return Icons.ac_unit_rounded;
    if (code >= 95) return Icons.thunderstorm_rounded;
    return Icons.cloud_rounded;
  }

  // icon এর রঙ
  static Color iconColor(int code, bool isDay) {
    if (code == 0 || code == 1) {
      return isDay ? const Color(0xFFFFD54F) : const Color(0xFFFFF59D);
    }
    if (code >= 95) return const Color(0xFFFFEE58);
    return Colors.white;
  }

  // ব্যাকগ্রাউন্ড gradient
  static List<Color> gradient(int code, bool isDay) {
    if ((code == 0 || code == 1) && isDay) {
      return const [Color(0xFF2193B0), Color(0xFF6DD5ED)];
    }
    if ((code == 0 || code == 1) && !isDay) {
      return const [Color(0xFF0F2027), Color(0xFF2C5364)];
    }
    if (code == 2 || code == 3) {
      return isDay
          ? const [Color(0xFF4B6CB7), Color(0xFF8FA3C8)]
          : const [Color(0xFF232B3E), Color(0xFF4A5670)];
    }
    if (code == 45 || code == 48) {
      return const [Color(0xFF757F9A), Color(0xFFA9B3C8)];
    }
    if (code >= 51 && code <= 67 || code >= 80 && code <= 82) {
      return const [Color(0xFF373B44), Color(0xFF4286F4)];
    }
    if (code >= 71 && code <= 77 || code == 85 || code == 86) {
      return const [Color(0xFF5B7DA8), Color(0xFF8FB4D9)];
    }
    if (code >= 95) {
      return const [Color(0xFF141E30), Color(0xFF35577D)];
    }
    return const [Color(0xFF2193B0), Color(0xFF6DD5ED)];
  }

  // বাতাসের ডিগ্রি → দিক (N, NE, E ...)
  static String compass(int deg) {
    const dirs = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
    return dirs[(((deg + 22.5) % 360) / 45).floor()];
  }

  // UV মান → লেখা
  static String uvLabel(double uv) {
    if (uv < 3) return 'Low';
    if (uv < 6) return 'Moderate';
    if (uv < 8) return 'High';
    if (uv < 11) return 'Very high';
    return 'Extreme';
  }
}

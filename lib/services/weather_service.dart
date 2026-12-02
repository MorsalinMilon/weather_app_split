// ───────────── services/weather_service.dart ─────────────
// কাজ: ইন্টারনেট (API) থেকে আবহাওয়া আনা এবং শহর খোঁজা

import 'dart:convert'; // jsonDecode এর জন্য

import 'package:http/http.dart' as http;

import '../models/place.dart'; // Place class
import '../models/weather.dart'; // Weather, Hour, Day class

class WeatherService {
  // ── আবহাওয়ার data আনা ──
  static Future<Weather> fetch(Place p) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '${p.lat}',
      'longitude': '${p.lon}',
      'current':
          'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,weather_code,pressure_msl,wind_speed_10m,wind_direction_10m',
      'hourly': 'temperature_2m,weather_code,precipitation_probability',
      'daily':
          'weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset,uv_index_max,precipitation_probability_max',
      'timezone': 'auto',
      'forecast_days': '7',
    });

    final res = await http.get(uri).timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw Exception('Server error (${res.statusCode})');
    }
    final j = jsonDecode(res.body) as Map<String, dynamic>;

    final c = j['current'];
    final h = j['hourly'];
    final d = j['daily'];

    final hourTimes = h['time'] as List;
    final hours = <Hour>[
      for (int i = 0; i < hourTimes.length; i++)
        Hour(
          DateTime.parse(hourTimes[i]),
          (h['temperature_2m'][i] as num).toDouble(),
          (h['weather_code'][i] as num).toInt(),
          ((h['precipitation_probability'][i]) as num?)?.toInt() ?? 0,
        ),
    ];

    final dayTimes = d['time'] as List;
    final days = <Day>[
      for (int i = 0; i < dayTimes.length; i++)
        Day(
          DateTime.parse(dayTimes[i]),
          (d['temperature_2m_max'][i] as num).toDouble(),
          (d['temperature_2m_min'][i] as num).toDouble(),
          ((d['uv_index_max'][i]) as num?)?.toDouble() ?? 0,
          (d['weather_code'][i] as num).toInt(),
          ((d['precipitation_probability_max'][i]) as num?)?.toInt() ?? 0,
          DateTime.parse(d['sunrise'][i]),
          DateTime.parse(d['sunset'][i]),
        ),
    ];

    return Weather(
      time: DateTime.parse(c['time']),
      temp: (c['temperature_2m'] as num).toDouble(),
      feels: (c['apparent_temperature'] as num).toDouble(),
      pressure: (c['pressure_msl'] as num).toDouble(),
      wind: (c['wind_speed_10m'] as num).toDouble(),
      windDir: (c['wind_direction_10m'] as num).toInt(),
      humidity: (c['relative_humidity_2m'] as num).toInt(),
      code: (c['weather_code'] as num).toInt(),
      isDay: (c['is_day'] as num).toInt() == 1,
      hours: hours,
      days: days,
    );
  }

  // ── শহর খোঁজা ──
  static Future<List<Place>> search(String query) async {
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': query,
      'count': '8',
      'language': 'en',
      'format': 'json',
    });
    final res = await http.get(uri).timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw Exception('Search failed (${res.statusCode})');
    }
    final j = jsonDecode(res.body) as Map<String, dynamic>;
    final list = (j['results'] as List?) ?? [];
    return [
      for (final r in list)
        Place(
          r['name'] ?? '',
          [r['admin1'], r['country']]
              .where((e) => e != null && e.toString().isNotEmpty)
              .join(', '),
          (r['latitude'] as num).toDouble(),
          (r['longitude'] as num).toDouble(),
        ),
    ];
  }
}

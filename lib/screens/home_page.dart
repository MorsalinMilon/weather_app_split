// ───────────── screens/home_page.dart ─────────────
// কাজ: মূল পেজ। data আনে এবং সব widget জোড়া লাগিয়ে স্ক্রিন বানায়

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/place.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';
import '../utils/look.dart';
import '../widgets/daily_card.dart';
import '../widgets/details_grid.dart';
import '../widgets/hourly_card.dart';
import 'search_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ── State variable ──
  Place _place = const Place('Dhaka', 'Bangladesh', 23.8103, 90.4125);
  Weather? _weather;
  bool _loading = true;
  String? _error;
  bool _fahrenheit = false;

  @override
  void initState() {
    super.initState();
    _load(); // শুরুতেই data আনো
  }

  // data আনা
  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final w = await WeatherService.fetch(_place);
      if (!mounted) return;
      setState(() {
        _weather = w;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load weather.\nCheck your internet connection.';
        _loading = false;
      });
    }
  }

  // search sheet খোলা
  Future<void> _openSearch() async {
    final result = await showModalBottomSheet<Place>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const SearchSheet(),
    );
    if (result != null) {
      _place = result;
      _load();
    }
  }

  // তাপমাত্রা লেখায় বদলানো (°C বা °F)
  String _t(double c) {
    final v = _fahrenheit ? c * 9 / 5 + 32 : c;
    return '${v.round()}°';
  }

  @override
  Widget build(BuildContext context) {
    final w = _weather;
    final colors = w == null
        ? const [Color(0xFF2193B0), Color(0xFF6DD5ED)]
        : Look.gradient(w.code, w.isDay);

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 700),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: colors,
          ),
        ),
        child: SafeArea(child: _body()),
      ),
    );
  }

  Widget _body() {
    // লোডিং
    if (_loading && _weather == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    // error
    if (_error != null && _weather == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_rounded,
                  size: 72, color: Colors.white),
              const SizedBox(height: 16),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _load,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ),
        ),
      );
    }

    // data এসেছে
    final w = _weather!;
    final today = w.days.first;

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _header(),
          const SizedBox(height: 8),
          _hero(w, today),
          const SizedBox(height: 20),
          HourlyCard(weather: w, t: _t), // widgets/hourly_card.dart
          const SizedBox(height: 14),
          DailyCard(weather: w, t: _t), // widgets/daily_card.dart
          const SizedBox(height: 14),
          DetailsGrid(weather: w, t: _t), // widgets/details_grid.dart
          const SizedBox(height: 16),
          Center(
            child: Text(
              'Data: Open-Meteo.com   •   Updated ${DateFormat('h:mm a').format(w.time)}',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withAlpha(170),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── HEADER: শহর + search + °C/°F ──
  Widget _header() {
    return Row(
      children: [
        const Icon(Icons.location_on_rounded, color: Colors.white),
        const SizedBox(width: 6),
        Expanded(
          child: InkWell(
            onTap: _openSearch,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _place.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                if (_place.country.isNotEmpty)
                  Text(
                    _place.country,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withAlpha(200),
                    ),
                  ),
              ],
            ),
          ),
        ),
        IconButton(
          tooltip: 'Search city',
          onPressed: _openSearch,
          icon: const Icon(Icons.search_rounded, color: Colors.white),
        ),
        GestureDetector(
          onTap: () => setState(() => _fahrenheit = !_fahrenheit),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(45),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _fahrenheit ? '°F' : '°C',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── HERO: বড় icon + বড় তাপমাত্রা ──
  Widget _hero(Weather w, Day today) {
    return Column(
      children: [
        const SizedBox(height: 4),
        Text(
          DateFormat('EEEE, d MMMM').format(w.time),
          style: TextStyle(fontSize: 14, color: Colors.white.withAlpha(210)),
        ),
        const SizedBox(height: 8),
        Icon(
          Look.icon(w.code, w.isDay),
          size: 110,
          color: Look.iconColor(w.code, w.isDay),
        ),
        Text(
          _t(w.temp),
          style: const TextStyle(
            fontSize: 96,
            fontWeight: FontWeight.w200,
            height: 1.0,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          Look.describe(w.code),
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'H: ${_t(today.max)}   L: ${_t(today.min)}   •   Feels like ${_t(w.feels)}',
          style: TextStyle(fontSize: 14, color: Colors.white.withAlpha(220)),
        ),
      ],
    );
  }
}

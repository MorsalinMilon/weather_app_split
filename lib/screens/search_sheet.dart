// ───────────── screens/search_sheet.dart ─────────────
// কাজ: শহর খোঁজার নিচের পাতা (city search)

import 'package:flutter/material.dart';

import '../models/place.dart';
import '../services/weather_service.dart';

class SearchSheet extends StatefulWidget {
  const SearchSheet({super.key});

  @override
  State<SearchSheet> createState() => _SearchSheetState();
}

class _SearchSheetState extends State<SearchSheet> {
  final _controller = TextEditingController(); // লেখা পড়ার জন্য
  List<Place> _results = []; // ফলাফল
  bool _loading = false;
  String? _message;

  // শহর খোঁজা
  Future<void> _search(String q) async {
    q = q.trim();
    if (q.length < 2) return;
    setState(() {
      _loading = true;
      _message = null;
    });
    try {
      final r = await WeatherService.search(q);
      if (!mounted) return;
      setState(() {
        _results = r;
        _loading = false;
        if (r.isEmpty) _message = 'No city found for "$q"';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _message = 'Search failed. Check your internet.';
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.6,
        padding: const EdgeInsets.all(18),
        decoration: const BoxDecoration(
          color: Color(0xFF1B2735),
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onSubmitted: _search,
              decoration: InputDecoration(
                hintText: 'Search city (e.g. Dhaka, London)',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward_rounded),
                  onPressed: () => _search(_controller.text),
                ),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_loading) const LinearProgressIndicator(),
            if (_message != null)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Text(
                  _message!,
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            Expanded(
              child: ListView.builder(
                itemCount: _results.length,
                itemBuilder: (_, i) {
                  final p = _results[i];
                  return ListTile(
                    leading: const Icon(Icons.location_city_rounded),
                    title: Text(p.name),
                    subtitle: Text(p.country),
                    // চাপলে বাছা শহর HomePage এ ফেরত যাবে
                    onTap: () => Navigator.pop(context, p),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

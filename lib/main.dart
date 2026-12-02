// ───────────── main.dart ─────────────
// কাজ: শুধু অ্যাপ চালু করা এবং theme ঠিক করা। বাকি সব অন্য ফাইলে।

import 'package:flutter/material.dart';

import 'screens/home_page.dart'; // HomePage অন্য ফাইল থেকে আনা হলো

void main() => runApp(const WeatherApp()); // প্রোগ্রাম এখান থেকে শুরু

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // DEBUG লেখা লুকায়
      title: 'Weather',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.lightBlue,
      ),
      home: const HomePage(), // প্রথম পেজ
    );
  }
}

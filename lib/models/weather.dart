// ───────────── models/weather.dart ─────────────
// কাজ: আবহাওয়ার data রাখার class (Hour, Day, Weather)

// এক ঘণ্টার পূর্বাভাস
class Hour {
  final DateTime time; // সময়
  final double temp; // তাপমাত্রা
  final int code; // weather code
  final int rain; // বৃষ্টির সম্ভাবনা (%)

  Hour(this.time, this.temp, this.code, this.rain);
}

// এক দিনের পূর্বাভাস
class Day {
  final DateTime date; // তারিখ
  final double max; // সর্বোচ্চ তাপমাত্রা
  final double min; // সর্বনিম্ন তাপমাত্রা
  final double uv; // UV index
  final int code; // weather code
  final int rain; // বৃষ্টির সম্ভাবনা (%)
  final DateTime sunrise; // সূর্যোদয়
  final DateTime sunset; // সূর্যাস্ত

  Day(this.date, this.max, this.min, this.uv, this.code, this.rain,
      this.sunrise, this.sunset);
}

// বর্তমান আবহাওয়া + ঘণ্টা ও দিনের তালিকা
class Weather {
  final DateTime time;
  final double temp; // বর্তমান তাপমাত্রা
  final double feels; // অনুভূত তাপমাত্রা
  final double pressure; // বায়ুচাপ
  final double wind; // বাতাসের গতি
  final int windDir; // বাতাসের দিক (ডিগ্রি)
  final int humidity; // আর্দ্রতা
  final int code; // weather code
  final bool isDay; // দিন হলে true
  final List<Hour> hours; // ঘণ্টা ধরে তালিকা
  final List<Day> days; // ৭ দিনের তালিকা

  Weather({
    required this.time,
    required this.temp,
    required this.feels,
    required this.pressure,
    required this.wind,
    required this.windDir,
    required this.humidity,
    required this.code,
    required this.isDay,
    required this.hours,
    required this.days,
  });
}

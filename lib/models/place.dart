// ───────────── models/place.dart ─────────────
// কাজ: একটি শহরের তথ্য রাখা (নাম, দেশ, latitude, longitude)

class Place {
  final String name; // শহরের নাম
  final String country; // দেশ/অঞ্চল
  final double lat; // latitude
  final double lon; // longitude

  const Place(this.name, this.country, this.lat, this.lon);
}

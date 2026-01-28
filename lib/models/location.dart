class Location {
  final double lat;
  final double lng;

  Location({required this.lat, required this.lng});

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
      };

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        lat: json['lat']?.toDouble() ?? 0.0,
        lng: json['lng']?.toDouble() ?? 0.0,
      );
}

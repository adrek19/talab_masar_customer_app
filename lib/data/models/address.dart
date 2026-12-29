class Address {
  const Address({
    required this.id,
    required this.label,
    required this.lat,
    required this.lng,
    this.accessNotes,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        id: json['id'] as String,
        label: json['label'] as String,
        lat: (json['lat'] as num).toDouble(),
        lng: (json['lng'] as num).toDouble(),
        accessNotes: json['access_notes'] as String?,
      );

  final String id;
  final String label;
  final double lat;
  final double lng;
  final String? accessNotes;
}

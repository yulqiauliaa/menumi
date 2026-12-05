/// Bahan makanan milik pengguna (tabel `pantry_items`).
class PantryItem {
  const PantryItem({
    required this.id,
    required this.userId,
    required this.name,
    this.quantity,
    this.unit,
    this.createdAt,
  });

  final String id;
  final String userId;
  final String name;
  final double? quantity;
  final String? unit;
  final DateTime? createdAt;

  factory PantryItem.fromMap(Map<String, dynamic> map) {
    return PantryItem(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      name: map['name'] as String,
      quantity: (map['quantity'] as num?)?.toDouble(),
      unit: map['unit'] as String?,
      createdAt: map['created_at'] == null
          ? null
          : DateTime.parse(map['created_at'] as String),
    );
  }

  /// Data untuk insert/update. Nama selalu disimpan lowercase
  /// supaya pencocokan dengan bahan resep akurat.
  Map<String, dynamic> toWriteMap() {
    return {
      'user_id': userId,
      'name': normalizeName(name),
      'quantity': quantity,
      'unit': unit,
    };
  }

  /// Teks jumlah untuk ditampilkan, contoh: "5 butir", "0.5 kg".
  String get quantityLabel {
    if (quantity == null) return unit ?? '';
    final q = quantity!;
    final number = q == q.roundToDouble() ? q.toInt().toString() : q.toString();
    return unit == null || unit!.isEmpty ? number : '$number $unit';
  }

  PantryItem copyWith({
    String? id,
    String? userId,
    String? name,
    double? quantity,
    String? unit,
    DateTime? createdAt,
  }) {
    return PantryItem(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static String normalizeName(String value) {
    return value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }
}

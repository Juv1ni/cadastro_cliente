class ClientModel {
  final int? id;
  final String name;
  final String phone;
  final String? address;
  final String? notes;
  final int createdAt; // epoch ms

  ClientModel({
    this.id,
    required this.name,
    required this.phone,
    this.address,
    this.notes,
    required this.createdAt,
  });

  ClientModel copyWith({
    int? id,
    String? name,
    String? phone,
    String? address,
    String? notes,
    int? createdAt,
  }) {
    return ClientModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'phone': phone,
    'address': address,
    'notes': notes,
    'createdAt': createdAt,
  };

  static ClientModel fromMap(Map<String, dynamic> map) {
    return ClientModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      phone: map['phone'] as String,
      address: map['address'] as String?,
      notes: map['notes'] as String?,
      createdAt: map['createdAt'] as int,
    );
  }
}

class CustomerModel {
  final String id;
  final String name;
  final String phone;
  final String? address;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool deleted;

  CustomerModel({
    required this.id,
    required this.name,
    required this.phone,
    this.address,
    required this.createdAt,
    required this.updatedAt,
    this.deleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'address': address,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'deleted': deleted,
    };
  }

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      address: json['address'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      deleted: json['deleted'] ?? false,
    );
  }
}

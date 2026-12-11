class ServiceEntity {
  const ServiceEntity({
    required this.id,
    required this.name,
    required this.title,
    required this.description,
    required this.price,
    required this.priceUnit,
    required this.image,
    required this.available,
    required this.order,
    required this.type,
  });

  final String id;
  final String name;
  final String title;
  final String description;
  final num price;
  final String priceUnit;
  final String image;
  final bool available;
  final int order;
  final String type;

  ServiceEntity copyWith({
    String? id,
    String? name,
    String? title,
    String? description,
    num? price,
    String? priceUnit,
    String? image,
    bool? available,
    int? order,
    String? type,
  }) {
    return ServiceEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      priceUnit: priceUnit ?? this.priceUnit,
      image: image ?? this.image,
      available: available ?? this.available,
      order: order ?? this.order,
      type: type ?? this.type,
    );
  }

  factory ServiceEntity.fromFirestore(String id, Map<String, dynamic> data) {
    return ServiceEntity(
      id: data['id']?.toString() ?? id,
      name: data['name']?.toString() ?? '',
      title: data['title']?.toString() ?? '',
      description: data['description']?.toString() ?? '',
      price: _number(data['price']),
      priceUnit: data['priceUnit']?.toString() ?? '',
      image: data['image']?.toString() ?? '',
      available: data['available'] != false,
      order: _int(data['order']),
      type: data['type']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'name': name,
      'title': title,
      'description': description,
      'price': price,
      'priceUnit': priceUnit,
      'image': image,
      'available': available,
      'order': order,
      'type': type,
    };
  }

  static num _number(dynamic value) {
    if (value is num && value.isFinite) return value;
    final parsed = num.tryParse(value?.toString() ?? '');
    return parsed != null && parsed.isFinite ? parsed : 0;
  }

  static int _int(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}

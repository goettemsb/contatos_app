class Contact {
  final int? id;
  final String name;
  final String phone;
  final String imagePath; // armazena apenas o caminho da imagem

  Contact({
    this.id,
    required this.name,
    required this.phone,
    required this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'imagePath': imagePath,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      imagePath: map['imagePath'],
    );
  }
}
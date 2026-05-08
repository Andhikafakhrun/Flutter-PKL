class User {
  final String id;
  final String email;
  final String name;
  final String? avatarUrl;
  final Map<String, String>? address;
  final List<Map<String, String>>? paymentMethods;

  const User({
    required this.id,
    required this.email,
    required this.name,
    this.avatarUrl,
    this.address,
    this.paymentMethods,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      address: json['address'] != null
          ? Map<String, String>.from(json['address'])
          : null,
      paymentMethods: json['payment_methods'] != null
          ? List<Map<String, String>>.from(json['payment_methods']
              .map((item) => Map<String, String>.from(item)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'avatar_url': avatarUrl,
      'address': address,
    };
  }
}

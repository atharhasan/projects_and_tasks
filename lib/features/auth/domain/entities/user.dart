class User {
  const User({
    required this.id,
    required this.email,
    this.name,
    this.token,
  });

  final String id;
  final String email;
  final String? name;
  final String? token;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email &&
          name == other.name &&
          token == other.token;

  @override
  int get hashCode =>
      id.hashCode ^ email.hashCode ^ name.hashCode ^ token.hashCode;
}

class User {
  int? id; // ← tidak required
  String username;
  String password;

  User({
    this.id, // ← Hapus required
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'username': username, 'password': password};
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      username: map['username'],
      password: map['password'],
    );
  }
}

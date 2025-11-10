 

class UserEntity {
  final String username;
  final String? email;
  final DateTime? lastLogin;
  final String? accessToken;
  final String? refreshToken;
  final String? id;

  const UserEntity({
    required this.username,
    this.email,
    this.lastLogin,
    this.accessToken,
    this.refreshToken,
    this.id,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserEntity && other.username == username;
  }

  @override
  int get hashCode => username.hashCode;
}

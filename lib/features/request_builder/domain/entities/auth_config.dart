enum AuthType {
  none('None'),
  bearer('Bearer Token'),
  basic('Basic Auth');

  const AuthType(this.label);

  final String label;
}

class AuthConfig {
  const AuthConfig({
    this.type = AuthType.none,
    this.bearerToken = '',
    this.username = '',
    this.password = '',
  });

  final AuthType type;
  final String bearerToken;
  final String username;
  final String password;

  bool get isConfigured {
    switch (type) {
      case AuthType.none:
        return false;
      case AuthType.bearer:
        return bearerToken.trim().isNotEmpty;
      case AuthType.basic:
        return username.trim().isNotEmpty || password.isNotEmpty;
    }
  }

  AuthConfig copyWith({
    AuthType? type,
    String? bearerToken,
    String? username,
    String? password,
  }) {
    return AuthConfig(
      type: type ?? this.type,
      bearerToken: bearerToken ?? this.bearerToken,
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is AuthConfig &&
        other.type == type &&
        other.bearerToken == bearerToken &&
        other.username == username &&
        other.password == password;
  }

  @override
  int get hashCode => Object.hash(type, bearerToken, username, password);
}

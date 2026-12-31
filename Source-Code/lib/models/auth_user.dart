/// Represents an authenticated Cashora user session (never stores passwords or banking data).
class AuthUser {
  const AuthUser({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.emailVerified,
    required this.provider,
  });

  final String uid;
  final String displayName;
  final String email;
  final bool emailVerified;
  final String provider;

  AuthUser copyWith({
    String? displayName,
    bool? emailVerified,
  }) {
    return AuthUser(
      uid: uid,
      displayName: displayName ?? this.displayName,
      email: email,
      emailVerified: emailVerified ?? this.emailVerified,
      provider: provider,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'uid': uid,
    'displayName': displayName,
    'email': email,
    'emailVerified': emailVerified,
    'provider': provider,
  };

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      uid: json['uid'] as String? ?? '',
      displayName: json['displayName'] as String? ?? 'Cashora Learner',
      email: json['email'] as String? ?? '',
      emailVerified: json['emailVerified'] as bool? ?? false,
      provider: json['provider'] as String? ?? 'email',
    );
  }
}

import 'package:flutter/material.dart';

/// Local user account. Passwords are never stored in plain text — only a
/// salted SHA-256 digest is persisted on the device.
@immutable
class UserAccount {
  const UserAccount({
    required this.name,
    required this.email,
    required this.phone,
    required this.salt,
    required this.passwordHash,
    required this.createdAt,
  });

  final String name;
  final String email;
  final String phone;
  final String salt;
  final String passwordHash;
  final DateTime createdAt;

  String get initials {
    final List<String> parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((String p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'W';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  String get firstName {
    final List<String> parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((String p) => p.isNotEmpty)
        .toList();
    return parts.isEmpty ? 'there' : parts.first;
  }

  Map<String, dynamic> toJson({bool includeSecrets = true}) => <String, dynamic>{
        'name': name,
        'email': email,
        'phone': phone,
        'createdAt': createdAt.toIso8601String(),
        if (includeSecrets) 'salt': salt,
        if (includeSecrets) 'passwordHash': passwordHash,
      };

  factory UserAccount.fromJson(Map<String, dynamic> json) {
    final String email = (json['email'] as String? ?? '').toLowerCase();
    return UserAccount(
      name: json['name'] as String? ?? 'WorkTerms User',
      email: email,
      phone: json['phone'] as String? ?? '',
      salt: json['salt'] as String? ?? '',
      passwordHash: json['passwordHash'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  UserAccount copyWith({
    String? name,
    String? email,
    String? phone,
    String? salt,
    String? passwordHash,
    DateTime? createdAt,
  }) {
    return UserAccount(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      salt: salt ?? this.salt,
      passwordHash: passwordHash ?? this.passwordHash,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/// Simple result wrapper used by the authentication service.
class AuthResult {
  const AuthResult._(this.success, this.message);

  factory AuthResult.ok([String message = '']) => AuthResult._(true, message);
  factory AuthResult.fail(String message) => AuthResult._(false, message);

  final bool success;
  final String message;
}

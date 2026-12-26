import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_account.dart';

/// Local authentication with salted SHA-256 password hashing.
///
/// Accounts and the active session are stored in [SharedPreferences] on the
/// device. Passwords are never stored or logged in plain text.
class AuthService extends ChangeNotifier {
  AuthService(this._prefs) {
    _load();
  }

  final SharedPreferences _prefs;

  static const String _accountsKey = 'wt_accounts_v1';
  static const String _sessionKey = 'wt_session_email_v1';

  final Map<String, UserAccount> _accounts = <String, UserAccount>{};
  UserAccount? _currentUser;

  UserAccount? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  int get accountCount => _accounts.length;

  void _load() {
    final String? raw = _prefs.getString(_accountsKey);
    _accounts.clear();
    if (raw != null && raw.isNotEmpty) {
      try {
        final Map<String, dynamic> decoded =
            jsonDecode(raw) as Map<String, dynamic>;
        decoded.forEach((String key, dynamic value) {
          if (value is Map<String, dynamic>) {
            _accounts[key] = UserAccount.fromJson(value);
          } else if (value is Map) {
            _accounts[key] =
                UserAccount.fromJson(Map<String, dynamic>.from(value));
          }
        });
      } catch (_) {
        _accounts.clear();
      }
    }

    final String? sessionEmail = _prefs.getString(_sessionKey);
    if (sessionEmail != null) {
      _currentUser = _accounts[sessionEmail];
    }
  }

  Future<void> _persistAccounts() async {
    await _prefs.setString(
      _accountsKey,
      jsonEncode(<String, dynamic>{
        for (final MapEntry<String, UserAccount> entry in _accounts.entries)
          entry.key: entry.value.toJson(),
      }),
    );
  }

  static String _hashPassword(String salt, String password) {
    return sha256.convert(utf8.encode('$salt::$password')).toString();
  }

  static String _generateSalt() {
    final Random random = Random.secure();
    final List<int> bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static String normalizeEmail(String email) => email.trim().toLowerCase();

  static bool isStrongPassword(String password) {
    if (password.length < 8) return false;
    final bool hasLetter = RegExp(r'[A-Za-z]').hasMatch(password);
    final bool hasDigit = RegExp(r'\d').hasMatch(password);
    return hasLetter && hasDigit;
  }

  /// Creates a new local account and signs the user in.
  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final String cleanName = name.trim().replaceAll(RegExp(r'\s+'), ' ');
    final String cleanEmail = normalizeEmail(email);

    if (cleanName.length < 2) {
      return AuthResult.fail('Please enter your full name.');
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(cleanEmail)) {
      return AuthResult.fail('Please enter a valid email address.');
    }
    if (!isStrongPassword(password)) {
      return AuthResult.fail(
        'Password must be at least 8 characters and include a letter and a number.',
      );
    }
    if (_accounts.containsKey(cleanEmail)) {
      return AuthResult.fail(
        'An account with this email already exists. Please log in instead.',
      );
    }

    final String salt = _generateSalt();
    final UserAccount account = UserAccount(
      name: cleanName,
      email: cleanEmail,
      phone: '',
      salt: salt,
      passwordHash: _hashPassword(salt, password),
      createdAt: DateTime.now(),
    );

    _accounts[cleanEmail] = account;
    _currentUser = account;
    await _persistAccounts();
    await _prefs.setString(_sessionKey, cleanEmail);
    notifyListeners();
    return AuthResult.ok('Account created successfully.');
  }

  /// Validates credentials and starts a session.
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final String cleanEmail = normalizeEmail(email);
    final UserAccount? account = _accounts[cleanEmail];
    if (account == null) {
      return AuthResult.fail('Incorrect email or password.');
    }
    final String candidate = _hashPassword(account.salt, password);
    if (candidate != account.passwordHash) {
      return AuthResult.fail('Incorrect email or password.');
    }
    _currentUser = account;
    await _prefs.setString(_sessionKey, cleanEmail);
    notifyListeners();
    return AuthResult.ok('Welcome back, ${account.firstName}.');
  }

  /// Updates the signed-in user's profile details.
  Future<AuthResult> updateProfile({
    required String name,
    required String email,
    String phone = '',
  }) async {
    final UserAccount? account = _currentUser;
    if (account == null) {
      return AuthResult.fail('You need to be logged in to edit your profile.');
    }
    final String cleanName = name.trim().replaceAll(RegExp(r'\s+'), ' ');
    final String cleanEmail = normalizeEmail(email);
    final String cleanPhone = phone.trim();

    if (cleanName.length < 2) {
      return AuthResult.fail('Please enter your full name.');
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(cleanEmail)) {
      return AuthResult.fail('Please enter a valid email address.');
    }
    if (cleanPhone.isNotEmpty && !RegExp(r'^[0-9+\-\s]{7,16}$').hasMatch(cleanPhone)) {
      return AuthResult.fail('Please enter a valid phone number.');
    }
    if (cleanEmail != account.email && _accounts.containsKey(cleanEmail)) {
      return AuthResult.fail('That email is already used by another account.');
    }

    final UserAccount updated = account.copyWith(
      name: cleanName,
      email: cleanEmail,
      phone: cleanPhone,
    );

    if (cleanEmail != account.email) {
      _accounts.remove(account.email);
      await _prefs.setString(_sessionKey, cleanEmail);
    }
    _accounts[cleanEmail] = updated;
    _currentUser = updated;
    await _persistAccounts();
    notifyListeners();
    return AuthResult.ok('Profile updated successfully.');
  }

  /// Ends the active session. Learning data remains on the device.
  Future<void> logout() async {
    _currentUser = null;
    await _prefs.remove(_sessionKey);
    notifyListeners();
  }
}

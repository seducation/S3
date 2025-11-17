import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  Client client = Client();
  late Account account;

  AuthService() {
    client
        .setEndpoint('https://sgp.cloud.appwrite.io/v1') // Your Appwrite Endpoint
        .setProject('691948bf001eb3eccd77') // Your project ID
        .setSelfSigned(status: true);
    account = Account(client);
  }

  Future<void> signUp(String email, String password, String name) async {
    try {
      await account.create(
        userId: ID.unique(),
        email: email,
        password: password,
        name: name,
      );
      await signIn(email, password);
    } catch (e) {
      rethrow;
    }
  }

  Future<models.Session> signIn(String email, String password) async {
    try {
      final session = await account.createEmailPasswordSession(
        email: email,
        password: password,
      );
      notifyListeners();
      return session;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await account.deleteSession(sessionId: 'current');
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> checkUser() async {
    try {
      await account.get();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<User?> getCurrentUser() async {
    try {
      final user = await account.get();
      return User(name: user.name, email: user.email);
    } catch (e) {
      return null;
    }
  }
}

class User {
  final String name;
  final String email;

  User({required this.name, required this.email});
}
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:roomzy/core/error/exception.dart';
import 'package:roomzy/features/auth/data/models/user_model.dart';
import 'package:roomzy/features/auth/data/models/user_register_model.dart';

abstract interface class AuthRemoteDatasource {
  Future<UserModel> login({required String email, required String password});
  Future<UserModel> signup(UserRegisterModel register);
  Future<UserModel> getUser();
  Future<void> logout();
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  AuthRemoteDatasourceImpl({
    required FirebaseFirestore firestore,
    required FirebaseAuth auth,
  }) : _auth = auth,
       _firestore = firestore;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw ServerException(message: "Failed to create user");
      }
      final userSnapshot = await _firestore
          .collection("users")
          .doc(credential.user!.uid)
          .get();
      if (!userSnapshot.exists) {
        throw ServerException(
          message: "user does not exist with given credentials",
        );
      }
      return UserModel.fromJson(userSnapshot.data()!);
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.code);
    } on FirebaseException catch (e) {
      throw ServerException(message: e.code);
    } catch (e) {
      throw ServerException(message: "Unexpected error occured");
    }
  }

  @override
  Future<UserModel> signup(UserRegisterModel register) async {
    try {
      final UserCredential credential = await _auth
          .createUserWithEmailAndPassword(
            email: register.email,
            password: register.password,
          );
      if (credential.user == null || credential.user!.uid.isEmpty) {
        throw ServerException(
          message: "Failed to create account, please try again",
        );
      }
      await _firestore.collection("users").doc(credential.user!.uid).set({
        "uid": credential.user!.uid,
        ...register.toJson(),
      });

      final user = UserModel.fromJson({
        "uid": credential.user!.uid,
        ...register.toJson(),
      });
      return user;
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message!);
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message!);
    } catch (e) {
      log(e.toString());
      throw ServerException(message: "Unexpected error occured");
    }
  }

  @override
  Future<UserModel> getUser() async {
    try {
      final userSnapshot =
          _auth.currentUser == null || _auth.currentUser!.uid.isEmpty
          ? throw ServerException(message: "Unauthenticated, please log in")
          : await _firestore
                .collection("users")
                .doc(_auth.currentUser!.uid)
                .get();

      if (!userSnapshot.exists) {
        throw ServerException(
          message: "User does not exists with the given credentials",
        );
      }

      final user = UserModel.fromJson(userSnapshot.data()!);
      return user;
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message!);
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message!);
    } catch (e) {
      throw ServerException(message: "Unexpected error occured");
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _auth.signOut();
      return;
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message!);
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message!);
    } catch (e) {
      throw ServerException(message: "Unexpected error occured");
    }
  }
}

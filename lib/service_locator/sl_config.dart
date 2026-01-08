import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

FutureOr<void> initializeDependencies() async {
  // Datasource

  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
}

FutureOr<void> resetDependencies() async {
  await sl.reset();
  await initializeDependencies();
}

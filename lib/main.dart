import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'user_model.dart';
import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 1️⃣ Initialisation Hive
  await Hive.initFlutter();
  // 2️⃣ Enregistrement de l’adaptateur du modèle
  Hive.registerAdapter(UserModelAdapter());
  // 3️⃣ Ouvrir la Box (table)
  await Hive.openBox<UserModel>('users');
  // 4️⃣ Lancer l’application
  runApp(MyApp());
}

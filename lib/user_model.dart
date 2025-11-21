import 'package:hive/hive.dart';
part 'user_model.g.dart'; // Généré automatiquement
@HiveType(typeId: 0) // Chaque modèle doit avoir un typeId unique
class UserModel {
@HiveField(0)
final String name;
UserModel(this.name);
}
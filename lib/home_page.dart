import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'user_model.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  late Box<UserModel> userBox;
  @override
  void initState() {
    super.initState();
    userBox = Hive.box<UserModel>('users'); // Récupération de la box
  }

  void saveUser() {
    final String name = _controller.text.trim();
    if (name.isEmpty) return; // Validation simple
    userBox.add(UserModel(name)); // Ajouter dans Hive
    _controller.clear(); // Vider le champ texte
    setState(() {}); // Mettre à jour l’UI
  }

  void deleteUser(int index) {
    userBox.deleteAt(index); // Supprimer un élément
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final users = userBox.values.toList(); // Récupérer tous les utilisateurs
    return Scaffold(
      appBar: AppBar(title: Text("Hive Demo App")),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(hintText: "Entrez un nom"),
            ),
            SizedBox(height: 15),
            ElevatedButton(onPressed: saveUser, child: Text("Enregistrer")),
            SizedBox(height: 20),
            Expanded(
              child: users.isEmpty
                  ? Center(child: Text("Aucun nom enregistré"))
                  : ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(child: Text("${index + 1}")),
                            title: Text(users[index].name),
                            trailing: IconButton(
                              icon: Icon(Icons.delete),
                              onPressed: () => deleteUser(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

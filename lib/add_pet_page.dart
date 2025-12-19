import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddPetPage extends StatefulWidget {
  const AddPetPage({super.key});

  @override
  State<AddPetPage> createState() => _AddPetPageState();
}

class _AddPetPageState extends State<AddPetPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController breedController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  bool loading = false;

  Future<void> addPet() async {
    if (nameController.text.isEmpty || breedController.text.isEmpty) return;

    setState(() => loading = true);

    await FirebaseFirestore.instance.collection('adoptpets').add({
      'name': nameController.text,
      'breed': breedController.text,
      'age': ageController.text,
      'status': 'available',
    });

    setState(() => loading = false);
    nameController.clear();
    breedController.clear();
    ageController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Pet added successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Pet")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: breedController,
              decoration: const InputDecoration(labelText: "Breed"),
            ),
            TextField(
              controller: ageController,
              decoration: const InputDecoration(labelText: "Age"),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: loading ? null : addPet,
              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Add Pet"),
            )
          ],
        ),
      ),
    );
  }
}

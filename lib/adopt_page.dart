import 'package:flutter/material.dart';

class AdoptPage extends StatelessWidget {
  final List<Map<String, dynamic>> lostPets;
  final Function(Map<String, dynamic>) onAdopt;

  const AdoptPage({super.key, required this.lostPets, required this.onAdopt});

  @override
  Widget build(BuildContext context) {
    if (lostPets.isEmpty) {
      return const Center(
        child: Text("No pets available for adoption"),
      );
    }

    return ListView.builder(
      itemCount: lostPets.length,
      itemBuilder: (context, index) {
        final pet = lostPets[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            leading: const Icon(Icons.pets, size: 40, color: Colors.teal),
            title: Text(
              pet['name'] ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(pet['breed'] ?? ''),
            trailing: ElevatedButton(
              onPressed: () => onAdopt(pet),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Adopt"),
            ),
          ),
        );
      },
    );
  }
}

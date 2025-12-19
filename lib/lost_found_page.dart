import 'package:flutter/material.dart';

class LostFoundPage extends StatelessWidget {
  final List<Map<String, String>> lostPets;
  final String type; // "lost" or "found"

  const LostFoundPage({super.key, required this.lostPets, required this.type});

  @override
  Widget build(BuildContext context) {
    if (lostPets.isEmpty) {
      return const Center(
          child: Text(
            "No pets found",
            style: TextStyle(fontSize: 18),
          ));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lostPets.length,
      itemBuilder: (context, index) {
        var pet = lostPets[index];
        String name = pet["name"] ?? "Unknown";
        String desc = pet["description"] ?? "";
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            leading: Icon(type == "found" ? Icons.check_circle : Icons.error,
                color: Colors.teal),
            title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(desc),
          ),
        );
      },
    );
  }
}

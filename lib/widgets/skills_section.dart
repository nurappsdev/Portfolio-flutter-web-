import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            'My Skills',
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: [
              _skillCard(context, Icons.phone_android, 'Flutter'),
              _skillCard(context, Icons.code, 'Dart'),
              _skillCard(context, Icons.storage, 'Firebase'),
              _skillCard(context, Icons.cloud, 'Spring Boot'),
              _skillCard(context, Icons.data_object, 'Java'),
              _skillCard(context, Icons.pages, 'Clean Architecture'),
            ],
          )
        ],
      ),
    );
  }

  Widget _skillCard(BuildContext context, IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 50, color: Theme.of(context).primaryColor),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(fontSize: 18)),
      ],
    );
  }
}
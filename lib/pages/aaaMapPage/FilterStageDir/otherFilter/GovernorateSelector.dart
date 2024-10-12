import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class GovernorateSelectionSheet extends StatelessWidget {
  final List<String> governorates = [
    'بغداد',
    'البصرة',
    'النجف',
    'كربلاء',
    'الموصل',
    // Add all other محافظات here
  ];

  final Function(String) onSelected;

  GovernorateSelectionSheet({required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: governorates.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(governorates[index]),
          onTap: () {
            onSelected(governorates[index]);
            Navigator.pop(context);
          },
        );
      },
    );
  }
}



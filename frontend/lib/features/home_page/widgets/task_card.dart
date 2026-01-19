import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final Color color;
  const TaskCard({super.key, required this.title, required this.description, required this.color});

  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          Text(description,style: TextStyle(fontSize: 16,fontWeight: FontWeight.normal),),
        ],
      ),
    );
  }
}
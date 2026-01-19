import 'package:flutter/material.dart';
import 'package:frontend/features/home_page/widgets/date_selector.dart';
import 'package:frontend/features/home_page/widgets/task_card.dart';
import 'package:frontend/utils/color_strenghtghen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('My Tasks')),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.add))
        ],
      ),
      body: Column(
        children: [
          DateSelector(),
          Row(
            children: [
              Expanded(child: TaskCard(
                title: 'Task Title',
                description: 'Task DescriptioDescrisk Descsk DescriptionTask DescriptionTask DescriptionTask DescriptionTask DescriptionTask DescriptionTask DescriptionTask DescriptionTask DescriptionTask Description',
                color: Color.fromRGBO(246, 222, 194, 1),
              )),
              Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                  color: strengthenColor(const Color.fromRGBO(246, 222, 194, 1), 0.69),
                  shape: BoxShape.circle,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text('10:00 AM',style: TextStyle(fontSize: 14,),),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
class task_count_byStatus extends StatelessWidget {
  const task_count_byStatus({
    super.key, required this.title, required this.count
  });

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Text("${count}",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            Text("${title} ",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:taskmanagement/data/network_caller.dart';
import 'package:taskmanagement/data/urls.dart';

class TaskCard extends StatelessWidget {
  final Map<String, dynamic> task;
  final VoidCallback onRefresh;

  const TaskCard({super.key, required this.task, required this.onRefresh});

  Future<void> updateStatus(BuildContext context, String status) async {
    final response = await NetworkCaller.getRequest(Urls.updateTaskStatus(task['_id'], status));
    if (response.isSuccess) {
      onRefresh();
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not update status'), backgroundColor: Colors.red));
      }
    }
  }

  Future<void> deleteTask(BuildContext context) async {
    final response = await NetworkCaller.getRequest(Urls.deleteTask(task['_id']));
    if (response.isSuccess) {
      onRefresh();
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not delete task'), backgroundColor: Colors.red));
      }
    }
  }

  void showUpdateStatusDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Update Status'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: ['New', 'Progress', 'Completed', 'Canceled'].map((status) {
              return ListTile(
                title: Text(status),
                onTap: () {
                  Navigator.pop(context);
                  updateStatus(context, status);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(task['title'] ?? '', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(task['description'] ?? ''),
            const SizedBox(height: 8),
            Text('Date: ${task['createdDate'] ?? ''}'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(task['status'] ?? 'New', style: const TextStyle(color: Colors.white)),
                  backgroundColor: Colors.green,
                ),
                Wrap(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => showUpdateStatusDialog(context),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteTask(context),
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

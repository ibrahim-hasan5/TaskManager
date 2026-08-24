import 'package:flutter/material.dart';
import 'package:taskmanagement/data/network_caller.dart';
import 'package:taskmanagement/data/urls.dart';
import 'package:taskmanagement/ui/widgets/profile_summary.dart';
import 'package:taskmanagement/ui/widgets/task_card.dart';
import 'package:taskmanagement/ui/screens/add_new_task_screen.dart';

class TaskListScreen extends StatefulWidget {
  final String status;
  final bool showSummary;

  const TaskListScreen({super.key, required this.status, this.showSummary = false});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  bool _getTasksInProgress = false;
  bool _getSummaryInProgress = false;
  List<dynamic> _taskList = [];
  List<dynamic> _summaryList = [];

  @override
  void initState() {
    super.initState();
    getTasks();
    if (widget.showSummary) getSummary();
  }

  Future<void> getTasks() async {
    setState(() { _getTasksInProgress = true; });
    final response = await NetworkCaller.getRequest(Urls.listTaskByStatus(widget.status));
    if (response.isSuccess) {
      _taskList = response.body['data'] ?? [];
    }
    setState(() { _getTasksInProgress = false; });
  }

  Future<void> getSummary() async {
    setState(() { _getSummaryInProgress = true; });
    final response = await NetworkCaller.getRequest(Urls.taskStatusCount);
    if (response.isSuccess) {
      _summaryList = response.body['data'] ?? [];
    }
    setState(() { _getSummaryInProgress = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: SafeArea(child: ProfileSummary()),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          getTasks();
          if (widget.showSummary) getSummary();
        },
        child: Column(
          children: [
            if (widget.showSummary)
              _getSummaryInProgress
                  ? const LinearProgressIndicator()
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _summaryList.length,
                          itemBuilder: (context, index) {
                            final summary = _summaryList[index];
                            return Card(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(summary['sum'].toString(), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                                    Text(summary['_id']),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
            Expanded(
              child: _getTasksInProgress
                  ? const Center(child: CircularProgressIndicator())
                  : _taskList.isEmpty 
                      ? const Center(child: Text('No Tasks Found'))
                      : ListView.builder(
                          itemCount: _taskList.length,
                          itemBuilder: (context, index) {
                            return TaskCard(
                              task: _taskList[index],
                              onRefresh: () {
                                getTasks();
                                if (widget.showSummary) getSummary();
                              },
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: widget.status == 'New' ? FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const AddNewTaskScreen()));
          if (result == true) {
            getTasks();
            if (widget.showSummary) getSummary();
          }
        },
        child: const Icon(Icons.add),
      ) : null,
    );
  }
}

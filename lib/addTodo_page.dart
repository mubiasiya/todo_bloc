// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/bloc/todo_bloc.dart';
import 'package:todo_list/models/ToDo.dart';

class AddtodoPage extends StatelessWidget {
  AddtodoPage({super.key});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Add Todo')),
      body: Center(
        child: Column(
          children: [
            SizedBox(width: 400, child: TextField(controller: _controller)),
            ElevatedButton(
              onPressed: () {
                BlocProvider.of<TodoBloc>(context).add(
                  AddTodo(
                    item: toDo(
                      name: _controller.text,
                      createdAt: DateTime.now(),
                    ),
                  ),
                );
                Navigator.pop(context);
              },
              child: Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}

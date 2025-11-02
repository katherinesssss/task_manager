import 'package:flutter/material.dart';
import 'package:task_manager/util/dialog_box.dart';

import '../util/todo_tile.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();
  List toDoList =[
    ["Make tutorial",false],
    ["Do exercise",false],
  ];
  void checkBoxChanged(bool? value,int index){
    setState(() {
      toDoList[index][1]=!toDoList[index][1];
    });
  }
  void saveNewTask(){
    setState(() {
      toDoList.add([_controller.text,false]);
      Navigator.of(context).pop();
      _controller.clear();
    });
}
  void createNewTask(){
    showDialog(context: context,
        builder: (context){
      return DialogBox(
        controller: _controller,
        onCancel: () {
        _controller.clear(); // Очищаем контроллер
        Navigator.of(context).pop(); // Закрываем диалог
      },

        onSave: saveNewTask,

      );
        }
    );
  }
  void deleteTask(int index){
    setState(() {
      toDoList.removeAt(index);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title:Text("TO DO"),
        elevation: 0,
        backgroundColor: Colors.pink[100],
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(onPressed: createNewTask,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: toDoList.length,
        itemBuilder: (context,index){
          return TodoTile(
              onChanged: (value)=>checkBoxChanged(value,index),
              taskCompleted: toDoList[index][1],
              taskName: toDoList[index][0],
            deleteFunction: (context)=>deleteTask(index),
          );
          
        },
      ),
    );
  }
}

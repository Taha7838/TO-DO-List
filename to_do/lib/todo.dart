import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:to_do/data/database.dart';
import 'package:to_do/utils/dialog_box.dart';
import 'package:to_do/utils/todo_tiles.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {

  final _myBox = Hive.box('mybox');
  ToDoDatabase db = ToDoDatabase();

  @override
  void initState(){
    if (_myBox.get("TODOLIST") == null){
      db.createInitialData();
    }else{
      db.loadData();
    }

    super.initState();

  }

  final _controller = TextEditingController();

  //check box was tapped
  void checkBoxChanged(bool? value, int index){
    setState(() {
      db.todoList[index][1] = !db.todoList[index][1];
    });
    db.updateDB();
  }

  //Save New Task
  void saveNewTask(){
    setState(() {
      db.todoList.add([_controller.text, false]);
      _controller.clear();
    });
    db.updateDB();
    Navigator.of(context).pop();
  }

  //Delete Task
  void deleteTask(int index) {
    setState(() {
      db.todoList.removeAt(index);
    });
    db.updateDB();
  }

  //New task method
  void createNewTask(){
    showDialog(
      context: context, 
      builder: (context){
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel : () => {
            Navigator.of(context).pop(),
            _controller.clear(),
          }
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // flexibleSpace: Image(image: AssetImage(
        //   'assets/sunset.jpg'
        //   ),
        //   fit: BoxFit.cover,
        //   ),
        backgroundColor:Theme.of(context).primaryColor,
        title: Text(
            'TO-DO',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color:Colors.black,
            ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: Theme.of(context).primaryColor,
        child: Icon(Icons.add, color: Colors.black),
        ),

      body: Stack(
        children: [
          Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/sunset.jpg'), 
              fit: BoxFit.cover,
              opacity: 0.8,
            ),
          ),
          ),

           ListView.builder(
             itemCount: db.todoList.length,
             itemBuilder: (context, index) {
              return ToDoTiles(
                taskName: db.todoList[index][0], 
                taskCompleted: db.todoList[index][1], 
                onChanged: (value) => checkBoxChanged(value, index),
                deleteFunction: (context) => deleteTask(index),
                );
             },
           ),


        ],
      ),
    );   
  }
}
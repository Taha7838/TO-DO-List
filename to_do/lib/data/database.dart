import 'package:hive/hive.dart';

class ToDoDatabase {
  final _myBox = Hive.box('mybox');
  List todoList = [];

  //run this method if opening app for very first time
  void createInitialData() {
    todoList = [
      ['Build App', false],
   ];
  }

  //load data
  void loadData(){
    todoList = _myBox.get("TODOLIST");
  }

  //update database
  void updateDB(){
    _myBox.put('TODOLIST', todoList);
  }
  
}
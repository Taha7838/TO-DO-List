import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ToDoTiles extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  Function(bool?)? onChanged;
  Function(BuildContext)? deleteFunction;

  ToDoTiles({
    super.key, 
    required this.taskName, 
    required this.taskCompleted,
    required this.onChanged,
    required this.deleteFunction,
    });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0, right: 15, top: 15),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(), 
          children: [
              SlidableAction(
                onPressed: deleteFunction,
                icon: Icons.delete,
                backgroundColor: const Color.fromARGB(255, 102, 28, 23),
                borderRadius: BorderRadius.circular(15),
            )  
          ]
        ),

        child: Container(
          padding: EdgeInsets.only(left: 12, top: 24, right: 24, bottom: 24),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(15),
            border: BoxBorder.all(color: Colors.black, width: 3)
          ),
          
          child: Row(
            children: [
              //checkbox
              Checkbox(
                value: taskCompleted, 
                onChanged: onChanged,
                activeColor: Colors.black,
                ),
        
              //task name
              Text(
                taskName,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: taskCompleted? FontWeight.normal : FontWeight.bold,
                  decoration: taskCompleted? TextDecoration.lineThrough : TextDecoration.none,
                  decorationThickness: 3,
                ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
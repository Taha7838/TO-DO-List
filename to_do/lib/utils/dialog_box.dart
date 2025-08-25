import 'package:flutter/material.dart';
import 'package:to_do/utils/buttons.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;

  DialogBox({super.key, required this.controller, required this.onSave, required this.onCancel});
  

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Theme.of(context).primaryColor,
      content: SizedBox(
        height: 200,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 40)),
                hintText: "Add a new task",
                hintStyle: TextStyle(color: Colors.grey[800]),
                ),
              ),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
        
                  //save button
                  Buttons(buttonName: "Save", onPressed: onSave),
                
                //cancel button
                  Buttons(buttonName: "Cancel", onPressed: onCancel),
                    
                ],
              )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mini_project/services/student_services.dart';

class Addstudents extends StatelessWidget {
  final String name;
  final int index;
  // final int editindex;
  final VoidCallback onEdit;
  

   Addstudents({super.key,
   required this.name,
   required this.index,
   required this.onEdit
  //  required this.editindex
   });

  final service=StudentServices();
   
  @override
  Widget build(BuildContext context){
    return Card(
      color: Color.fromARGB(255, 223, 233, 249),
      elevation: 3,
      child: ListTile(
        title: Text(
          name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
        ),
        leading: CircleAvatar(
          backgroundColor: Color.fromARGB(255, 194, 213, 243),
          child: Icon(Icons.person)
          ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: onEdit, icon: Icon(Icons.edit)),
            IconButton(onPressed: ()async{
            await service.delete(index);
            }, icon: Icon(Icons.delete)),
          ],
        ),
      ),
    );
  }
}
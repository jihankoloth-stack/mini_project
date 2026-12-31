
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:mini_project/Theme/app_theme.dart';
import 'package:mini_project/models/student_model.dart';
import 'package:mini_project/services/student_services.dart';
import 'package:mini_project/widgets/addstudents.dart';

class Studentspage extends StatefulWidget {

  const Studentspage({super.key,});

  @override
  State<Studentspage> createState() => _StudentspageState();
}

class _StudentspageState extends State<Studentspage> {
 
  final nameController=TextEditingController();
  final service=StudentServices();
  int? editIndex;
  

  var studentBox=Hive.box<StudentModel>("students");

 void addstudents()async{
String name =nameController.text;

if (name.isEmpty){
 return;
}

if (name.isNotEmpty){
StudentModel students =StudentModel(name: name);

await service.savestudent(students);

nameController.clear();

if(mounted){
Navigator.pop(context);

}

}
 }
void showStudentSheet(){
  showModalBottomSheet(context: context,
  isScrollControlled: true,
  backgroundColor: Colors.transparent,
   builder: (context){
  return Container(
    padding: EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(25),
      )
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(editIndex == null ?"Add Students":"Edit Students",
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
        ),
        SizedBox(height: 20,),
        TextField(
          
        )

      ],
    ),
  );
   }
   );
}
 void editStudent(int index) {
  nameController.text = service.list()[index].name;
  showStudentSheet();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.buttonColor,
        title: Text(
          "Students",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: service.box.listenable(),
                  builder: (context, box, child) {
                    final students=service.list();

                    if (students.isEmpty){
                      return Center(
                        child: Text("students not added yet"),
                      );
                    }
                    return ListView.builder(
                      itemCount: students.length,
                      itemBuilder: (context, index) {
                        return Addstudents(name: students[index].name,
                        index: index,
                        onEdit: (){
                          editStudent(index);
                        },
                        );
                      },
                    );
                  }
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
   
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
           builder: (context){
           return Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(25),
              )
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                    height: 5,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 25,),
                Text("Add Students",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
                ),
                SizedBox(height: 20,),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)
                    ),
                    hintText: "Add Students",
                    labelText: "Add Students",
                  ),
                ),
               SizedBox(height: 20,),
               SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.buttonColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: (){
                    addstudents();
                  },
                 child: Text("Save Students"),
                 ),
               ),
               SizedBox(height: 20,)
              ],
            ),
           );
           }
           );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

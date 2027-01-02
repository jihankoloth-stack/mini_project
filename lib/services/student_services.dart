import 'package:hive_flutter/adapters.dart';
import 'package:mini_project/models/student_model.dart';

class StudentServices {

  Box<StudentModel>box=Hive.box<StudentModel>("students");

  // save
  Future<void>savestudent(StudentModel saves)async{
    await box.add(saves);
  }

  // list
  List<StudentModel>list(){
    return box.values.toList();
  }

// delete
Future<void>delete(int index)async{
  await box.deleteAt(index);
}

// update
Future<void>update(int index ,StudentModel saves)async{
 await box.putAt(index, saves);
}

Future<void>updatecategory(
  int index,
  String category,
  bool status,
)async{
  StudentModel student= box.getAt(index)!;

  student.categoryStatus[category]=status;
  
  await box.putAt(index, student);
}

}

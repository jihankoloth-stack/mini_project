import 'package:hive/hive.dart';
part 'student_model.g.dart';

@HiveType(typeId: 0)
class StudentModel{

  @HiveField(0)
  String name;

@HiveField(1)
Map <String,bool> categoryStatus;

  StudentModel({ 
    required this.name,
    Map<String,bool>?categoryStatus,
  }):
  categoryStatus=categoryStatus??{
     "Quote": false,
     "Topic": false,
    "Presentation": false,
    "Self Intro": false,
    "Word of the Day": false,
     "National News": false,
     "International News": false,
     "Tech News": false,
};

  }

import 'package:exam_schedule/model/Exam.dart';
import 'package:flutter/material.dart';
import 'exam_detail.dart';

class ListExam extends StatefulWidget {
  const ListExam({super.key});

  @override
  State<ListExam> createState() => _ListExamState();
  
}

class _ListExamState extends State<ListExam> {
  late List<Exam> exams;

  @override
  void initState(){
    super.initState();
   exams = [
        Exam(
          name: "Databases",
          dateTime: DateTime(2025, 11, 19, 8, 0),
          classrooms: ["Lab 2", "Lab 3", "Lab 12", "Lab 13", "Lab 138", "Lab 215", "Lab 200a", "Lab200c", "Lab117"],
        ),
        Exam(
          name: "Data Science",
          dateTime: DateTime(2025, 11, 29, 13, 30),
          classrooms: ["Lab 2", "Lab 3", "Lab 12", "Lab 13", "Lab 138", "Lab 215", "Lab 200a", "Lab200c", "Lab117"],
        ),
        Exam(
          name: "Web Programming",
          dateTime: DateTime(2025, 11, 21, 17, 0),
          classrooms: ["Lab 2", "Lab 3", "Lab 12", "Lab 13", "Lab 138", "Lab 215", "Lab 200a", "Lab200c", "Lab117"],
        ),
        Exam(
          name: "Web Based Systems",
          dateTime: DateTime(2025, 11, 20, 18, 0),
          classrooms: [ "Lab 13", "Lab 138", "Lab 117"],
        ),
        Exam(
          name: "Calculus 1",
          dateTime: DateTime(2025, 11, 20, 18, 0),
          classrooms: ["AMF FINKI G"],
        ),
        Exam(
          name: "Physics",
          dateTime: DateTime(2025, 11, 29, 8, 0),
          classrooms: ["B2.2"],
        ),
        Exam(
          name: "Cyber Security",
          dateTime: DateTime(2025, 11, 21, 14, 30),
          classrooms: ["Lab 2", "Lab 3", "Lab 12"],
        ),
        Exam(
          name: "Software Testing",
          dateTime: DateTime(2025, 11, 5, 18, 0),
          classrooms: ["Lab 2", "Lab 3"],
        ),
        Exam(
          name: "Discrete Mathematics",
          dateTime: DateTime(2025, 11, 20, 8, 0),
          classrooms: ["Lab 2", "Lab 3", "Lab 12", "Lab 13", "Lab 138", "Lab 215", "Lab 200a", "Lab200c", "Lab117"],
        ),
        Exam(
          name: "Computer Ethics",
          dateTime: DateTime(2025, 11, 2, 14, 30),
          classrooms: ["Lab 138", "Lab 215"],
        ),
      ];
           exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

  }
  @override
  Widget build(BuildContext context) {

  
    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text("Exam Schedules - 233068",style: TextStyle(color: Color.fromARGB(255, 52, 34, 85), fontWeight: FontWeight.bold)), ),
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          final futureExam = exam.dateTime.isAfter(DateTime.now());

          return Card(
            color: futureExam ? const Color.fromARGB(255, 63, 81, 181) : const Color.fromARGB(255, 162, 162, 235),
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: ListTile(
              title: Text(exam.name, style: TextStyle(color: Colors.white)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  "${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} "
                  ,style: TextStyle(color: Colors.white)),
              ),
              leading: const Icon(Icons.class_, color: Colors.white,),
              trailing: Icon(
                futureExam ? Icons.query_builder : Icons.done_all,
                color: futureExam ? const Color.fromARGB(255, 255, 255, 255) : const Color.fromARGB(255, 255, 255, 255),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExamDetail(exam: exam),
                  ),
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.all(12),
        child: SizedBox(
           width: 200,
           child: Container(
           padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
           decoration: BoxDecoration(
           color: const Color.fromARGB(255, 171, 210, 255), 
           borderRadius: BorderRadius.circular(20),
           
           
            ),
            child: Text(
              "Total Exams: ${exams.length}",
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, ),
          
            ),
          ),
        ),
      ),
    );
  }
}
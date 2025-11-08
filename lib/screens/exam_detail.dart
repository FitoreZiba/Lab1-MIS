import 'package:exam_schedule/model/Exam.dart';
import 'package:flutter/material.dart';

class Exam_Detail extends StatelessWidget {
  final Exam exam;
  const Exam_Detail({super.key, required this.exam});

  String timeUntilExam() {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);

    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final futureExam = exam.dateTime.isAfter(DateTime.now());
    if(futureExam){
          return "${days.abs()} days, ${hours.abs()} hours";

    }else{
    return "${days.abs()} days, ${hours.abs()} hours ago";
    }
  }

  @override
  Widget build(BuildContext context) {
    final futureExam = exam.dateTime.isAfter(DateTime.now());
    return Scaffold(
      appBar: AppBar(title: Text(exam.name)),
      body: Container(
        decoration: BoxDecoration(
    color: const Color.fromARGB(255, 227, 217, 250),
    borderRadius: BorderRadius.circular(20),
  ),
        margin: const EdgeInsets.all(12), 
        child: Padding(
          padding: const EdgeInsets.only(top: 35, left: 35),
          
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            
          //  Padding(padding: EdgeInsets.only(top: 20, left: 15, right: 20 )),
            children: [
              
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Icon(Icons.calendar_month),
                  ),
                  Text( "Date: ${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}",
                    style: const TextStyle(fontSize: 18,color :Colors.black, fontFamily: 'Times New Roman'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Icon(Icons.access_time_filled),
                  ),
                  Text("Time: ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}"
                  ,style: TextStyle(fontFamily: 'Times New Roman', color: Colors.black, fontSize: 18)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                   Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                     child: Icon(Icons.meeting_room,),
                   ),
                  Text("Classrooms: ${exam.classrooms.join(', ')}",
                  style: TextStyle(fontFamily: 'Times New Roman', color: Colors.black, fontSize: 18)),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                futureExam
                    ? "Time left until exam: ${timeUntilExam()}"
                    : "The exam passed ${timeUntilExam()}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/subject.dart';

class GPAScreen extends StatefulWidget {
  @override
  State<GPAScreen> createState() => _GPAScreenState();
}

class _GPAScreenState extends State<GPAScreen> {
  List<Subject> subjects = [];

  final ScrollController scrollController = ScrollController();

  final ScrollController resultScrollController = ScrollController();

  final List<TextEditingController> nameControllers = [];
  final List<TextEditingController> marksControllers = [];

  double gpa = 0.0;

  @override
  void initState() {
    super.initState();
    addSubject();
  }

  void addSubject() {
    setState(() {
      nameControllers.add(TextEditingController());
      marksControllers.add(TextEditingController());
    });

    Future.delayed(Duration(milliseconds: 200), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,

        duration: Duration(milliseconds: 400),

        curve: Curves.easeInOut,
      );
    });
  }

  void calculateGPA() {
    subjects.clear();

    double total = 0;

    for (int i = 0; i < marksControllers.length; i++) {
      String subjectName = nameControllers[i].text;

      double marks = double.tryParse(marksControllers[i].text) ?? 0;

      Subject subject = Subject(name: subjectName, marks: marks);

      subjects.add(subject);

      total += subject.gpa;
    }

    setState(() {
      gpa = subjects.isEmpty ? 0 : total / subjects.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GPA Calculator")),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: Column(
          children: [
            Expanded(
              child: Scrollbar(
                controller: scrollController,

                thumbVisibility: true,

                child: ListView.builder(
                  controller: scrollController,

                  itemCount: nameControllers.length,

                  itemBuilder: (_, index) {
                    return Card(
                      margin: EdgeInsets.only(bottom: 12),

                      child: Padding(
                        padding: EdgeInsets.all(12),

                        child: Column(
                          children: [
                            TextField(
                              controller: nameControllers[index],

                              decoration: InputDecoration(
                                labelText: "Subject Name",
                                border: OutlineInputBorder(),
                              ),
                            ),

                            SizedBox(height: 10),

                            TextField(
                              controller: marksControllers[index],

                              keyboardType: TextInputType.number,

                              decoration: InputDecoration(
                                labelText: "Marks",
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),

                    onPressed: addSubject,

                    child: Text(
                      "Add Subject",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),

                    onPressed: calculateGPA,

                    child: Text(
                      "Calculate GPA",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            // ElevatedButton(onPressed: addSubject, child: Text("Add Subject")),

            // SizedBox(height: 10),

            // ElevatedButton(
            //   onPressed: calculateGPA,
            //   child: Text("Calculate GPA"),
            // ),
            SizedBox(height: 20),

            Text(
              "GPA: ${gpa.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            Expanded(
              child: Scrollbar(
                controller: resultScrollController,

                thumbVisibility: true,

                child: ListView.builder(
                  controller: resultScrollController,

                  itemCount: subjects.length,

                  itemBuilder: (_, index) {
                    return Card(
                      child: ListTile(
                        title: Text(subjects[index].name),

                        subtitle: Text("Marks: ${subjects[index].marks}"),

                        trailing: Text(subjects[index].gpa.toStringAsFixed(1)),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';
import '../widgets/quick_actions.dart';

class ClassItem {
  final String section;
  final int students;
  final String teacher;
  final String room;

  ClassItem({
    required this.section,
    required this.students,
    required this.teacher,
    required this.room,
  });
}

class ClassesScreen extends StatefulWidget {
  const ClassesScreen({Key? key}) : super(key: key);

  @override
  State<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends State<ClassesScreen> {
  String selectedOverviewClass = "Class 8 - A";
  String searchQuery = "";

  // Mock list of classes
  final List<ClassItem> _allClasses = [
    ClassItem(section: "Class 6 - A", students: 38, teacher: "Ms. Neha Verma", room: "101"),
    ClassItem(section: "Class 7 - A", students: 40, teacher: "Mr. Ramesh Kumar", room: "102"),
    ClassItem(section: "Class 8 - A", students: 42, teacher: "Ms. Priya Sharma", room: "103"),
    ClassItem(section: "Class 9 - A", students: 41, teacher: "Mr. Amit Gupta", room: "104"),
    ClassItem(section: "Class 10 - A", students: 39, teacher: "Ms. Sneha Reddy", room: "105"),
    ClassItem(section: "Class 11 - A", students: 37, teacher: "Mr. Vikas Sharma", room: "201"),
    ClassItem(section: "Class 12 - A", students: 36, teacher: "Ms. Anjali Mehta", room: "202"),
  ];

  void _showAddClassDialog() {
    final nameController = TextEditingController();
    final studentsController = TextEditingController();
    final teacherController = TextEditingController();
    final roomController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text("Add New Class"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Class Name / Section (e.g., Class 8 - B)"),
                ),
                TextField(
                  controller: studentsController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Student Count"),
                ),
                TextField(
                  controller: teacherController,
                  decoration: const InputDecoration(labelText: "Class Teacher"),
                ),
                TextField(
                  controller: roomController,
                  decoration: const InputDecoration(labelText: "Room Number"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  setState(() {
                    _allClasses.add(ClassItem(
                      section: nameController.text,
                      students: int.tryParse(studentsController.text) ?? 30,
                      teacher: teacherController.text.isNotEmpty ? teacherController.text : "Unassigned",
                      room: roomController.text.isNotEmpty ? roomController.text : "TBD",
                    ));
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${nameController.text} added successfully')),
                  );
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Filter classes by search query
    final filteredClasses = _allClasses.where((cls) {
      return cls.section.toLowerCase().contains(searchQuery.toLowerCase()) ||
          cls.teacher.toLowerCase().contains(searchQuery.toLowerCase()) ||
          cls.room.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    // Dynamically retrieve stats based on the selected class dropdown
    int totalStudents = 42;
    int boys = 22;
    int girls = 20;
    String classTeacher = "Ms. Priya Sharma";
    int subjectTeachers = 6;

    if (selectedOverviewClass != "Class 8 - A") {
      final matchingClass = _allClasses.firstWhere(
        (cls) => cls.section == selectedOverviewClass,
        orElse: () => _allClasses[2],
      );
      totalStudents = matchingClass.students;
      boys = (totalStudents * 0.52).floor();
      girls = totalStudents - boys;
      classTeacher = matchingClass.teacher;
      subjectTeachers = 5;
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Class Overview Dropdown Banner
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Class Overview",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B263B),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: DropdownButton<String>(
                    value: selectedOverviewClass,
                    underline: const SizedBox(),
                    icon: const Icon(Icons.keyboard_arrow_down, size: 18),
                    style: const TextStyle(color: Colors.black87, fontSize: 13, fontWeight: FontWeight.bold),
                    onChanged: (newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedOverviewClass = newValue;
                        });
                      }
                    },
                    items: _allClasses.map((ClassItem cls) {
                      return DropdownMenuItem<String>(
                        value: cls.section,
                        child: Text(cls.section),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          // 2. Class Overview Stat Cards (Horizontal scroll)
          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                StatCard(
                  title: "Total Students",
                  value: "$totalStudents",
                  icon: Icons.people,
                  iconColor: Colors.blue,
                  iconBackgroundColor: Colors.blue.withOpacity(0.1),
                ),
                StatCard(
                  title: "Boys",
                  value: "$boys",
                  icon: Icons.male,
                  iconColor: Colors.green,
                  iconBackgroundColor: Colors.green.withOpacity(0.1),
                ),
                StatCard(
                  title: "Girls",
                  value: "$girls",
                  icon: Icons.female,
                  iconColor: Colors.pink,
                  iconBackgroundColor: Colors.pink.withOpacity(0.1),
                ),
                StatCard(
                  title: "Class Teacher",
                  value: classTeacher,
                  icon: Icons.person,
                  iconColor: Colors.purple,
                  iconBackgroundColor: Colors.purple.withOpacity(0.1),
                ),
                StatCard(
                  title: "Subject Teachers",
                  value: "$subjectTeachers",
                  icon: Icons.book,
                  iconColor: Colors.orange,
                  iconBackgroundColor: Colors.orange.withOpacity(0.1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // 3. Class List Section Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Class Details",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B263B),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _showAddClassDialog,
                  icon: const Icon(Icons.add, size: 14, color: Colors.white),
                  label: const Text("Add Class", style: TextStyle(fontSize: 12, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[800],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 4. Search and Filter Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: TextField(
                      onChanged: (val) {
                        setState(() {
                          searchQuery = val;
                        });
                      },
                      decoration: const InputDecoration(
                        hintText: "Search by class or section",
                        hintStyle: TextStyle(fontSize: 12),
                        prefixIcon: Icon(Icons.search, size: 18, color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.tune, size: 18, color: Colors.grey),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Filter clicked")),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 5. Classes Table View
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  // Table Header Row
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Expanded(flex: 3, child: Text("Class / Section", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey))),
                        Expanded(flex: 2, child: Text("Students", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.center)),
                        Expanded(flex: 4, child: Text("Class Teacher", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey))),
                        Expanded(flex: 2, child: Text("Room No.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.center)),
                        Expanded(flex: 1, child: Text("Action", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.right)),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: Colors.grey),
                  // Table Data Rows
                  if (filteredClasses.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Text("No classes found", style: TextStyle(color: Colors.grey)),
                    )
                  else
                    ...filteredClasses.map((cls) {
                      final isSelectedOverview = cls.section == selectedOverviewClass;
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: isSelectedOverview ? Colors.blue[50]?.withOpacity(0.3) : null,
                          border: Border(bottom: BorderSide(color: Colors.grey[100]!)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Row(
                                children: [
                                  Icon(Icons.people_outline, size: 18, color: isSelectedOverview ? Colors.blue : Colors.grey[600]),
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(cls.section, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                      const Text("Section A", style: TextStyle(color: Colors.grey, fontSize: 10)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "${cls.students}",
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Text(cls.teacher, style: const TextStyle(fontSize: 12)),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                cls.room,
                                style: const TextStyle(fontSize: 12),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: InkWell(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Menu for ${cls.section}')),
                                    );
                                  },
                                  child: const Icon(Icons.more_vert, size: 18, color: Colors.grey),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                ],
              ),
            ),
          ),

          // 6. Pagination Footer
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Showing 1 to ${filteredClasses.length} of ${filteredClasses.length} classes",
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_left, size: 18),
                      onPressed: () {},
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue[800],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text("1", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_right, size: 18),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 7. Quick Actions Row
          QuickActionsBar(
            actions: [
              QuickActionItem(title: "Add Class", icon: Icons.add_circle_outline, onTap: _showAddClassDialog),
              QuickActionItem(title: "Assign Class Teacher", icon: Icons.person_add_alt_1, onTap: () {}),
              QuickActionItem(title: "Manage Subjects", icon: Icons.book, onTap: () {}),
              QuickActionItem(title: "Class Report", icon: Icons.bar_chart, onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

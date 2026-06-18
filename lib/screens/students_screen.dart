import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';
import '../widgets/quick_actions.dart';

class StudentItem {
  final String name;
  final String className;
  final String rollNo;
  final String admissionNo;
  final String gender;
  final String parentName;
  final bool isActive;
  final String avatarUrl;

  StudentItem({
    required this.name,
    required this.className,
    required this.rollNo,
    required this.admissionNo,
    required this.gender,
    required this.parentName,
    required this.isActive,
    required this.avatarUrl,
  });
}

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({Key? key}) : super(key: key);

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  String selectedClass = "Class 8 - A";
  String searchQuery = "";
  String statusFilter = "All"; // All, Active, Inactive
  int currentPage = 1;
  final int itemsPerPage = 8;

  // Mock list of 42 students to make pagination work beautifully
  late List<StudentItem> _students;

  @override
  void initState() {
    super.initState();
    _students = [
      StudentItem(name: "Aarav Sharma", className: "Class 8 - A", rollNo: "01", admissionNo: "ADMO0123", gender: "Male", parentName: "Rohit Sharma", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100"),
      StudentItem(name: "Ananya Verma", className: "Class 8 - A", rollNo: "02", admissionNo: "ADMO0124", gender: "Female", parentName: "Neha Verma", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100"),
      StudentItem(name: "Vivaan Mehta", className: "Class 8 - A", rollNo: "03", admissionNo: "ADMO0125", gender: "Male", parentName: "Sandeep Mehta", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100"),
      StudentItem(name: "Myra Singh", className: "Class 8 - A", rollNo: "04", admissionNo: "ADMO0126", gender: "Female", parentName: "Pooja Singh", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=100"),
      StudentItem(name: "Arjun Gupta", className: "Class 8 - A", rollNo: "05", admissionNo: "ADMO0127", gender: "Male", parentName: "Amit Gupta", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100"),
      StudentItem(name: "Diya Patel", className: "Class 8 - A", rollNo: "06", admissionNo: "ADMO0128", gender: "Female", parentName: "Kiran Patel", isActive: false, avatarUrl: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100"),
      StudentItem(name: "Rohan Yadav", className: "Class 8 - A", rollNo: "07", admissionNo: "ADMO0129", gender: "Male", parentName: "Manoj Yadav", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?w=100"),
      StudentItem(name: "Sneha Reddy", className: "Class 8 - A", rollNo: "08", admissionNo: "ADMO0130", gender: "Female", parentName: "Vijay Reddy", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100"),
      
      // Page 2 and onward mock students
      StudentItem(name: "Karan Johar", className: "Class 8 - A", rollNo: "09", admissionNo: "ADMO0131", gender: "Male", parentName: "Yash Johar", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100"),
      StudentItem(name: "Isha Ambani", className: "Class 8 - A", rollNo: "10", admissionNo: "ADMO0132", gender: "Female", parentName: "Mukesh Ambani", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=100"),
      StudentItem(name: "Kabir Singh", className: "Class 8 - A", rollNo: "11", admissionNo: "ADMO0133", gender: "Male", parentName: "Bhupinder Singh", isActive: false, avatarUrl: "https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=100"),
      StudentItem(name: "Kiara Advani", className: "Class 8 - A", rollNo: "12", admissionNo: "ADMO0134", gender: "Female", parentName: "Jagdeep Advani", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100"),
      StudentItem(name: "Dev Patel", className: "Class 8 - A", rollNo: "13", admissionNo: "ADMO0135", gender: "Male", parentName: "Raj Patel", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1500048993953-d23a436266cf?w=100"),
      StudentItem(name: "Priyanka Chopra", className: "Class 8 - A", rollNo: "14", admissionNo: "ADMO0136", gender: "Female", parentName: "Ashok Chopra", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1580489944761-15a19d654956?w=100"),
      StudentItem(name: "Aditya Roy", className: "Class 8 - A", rollNo: "15", admissionNo: "ADMO0137", gender: "Male", parentName: "Salim Roy", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1489980508314-941910ded1f4?w=100"),
      StudentItem(name: "Shraddha Kapoor", className: "Class 8 - A", rollNo: "16", admissionNo: "ADMO0138", gender: "Female", parentName: "Shakti Kapoor", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=100"),

      // More classes mock students
      StudentItem(name: "Rahul Dravid", className: "Class 9 - A", rollNo: "01", admissionNo: "ADMO0201", gender: "Male", parentName: "Sharad Dravid", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1542909168-82c3e7fdca5c?w=100"),
      StudentItem(name: "Sania Mirza", className: "Class 9 - A", rollNo: "02", admissionNo: "ADMO0202", gender: "Female", parentName: "Imran Mirza", isActive: true, avatarUrl: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100"),
    ];

    // Generate padding items up to 42 students total for Class 8 - A
    for (int i = 17; i <= 42; i++) {
      _students.add(StudentItem(
        name: "Student $i",
        className: "Class 8 - A",
        rollNo: i.toString().padLeft(2, '0'),
        admissionNo: "ADMO01${122 + i}",
        gender: i % 2 == 0 ? "Female" : "Male",
        parentName: "Parent $i",
        isActive: i % 7 != 0,
        avatarUrl: "https://images.unsplash.com/photo-${1500000000000 + i}?w=100",
      ));
    }
  }

  void _showAddStudentDialog() {
    final nameController = TextEditingController();
    final rollController = TextEditingController();
    final admissionController = TextEditingController();
    final parentController = TextEditingController();
    String gender = "Male";
    bool isActive = true;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: const Text("Add New Student"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: "Student Name"),
                    ),
                    TextField(
                      controller: rollController,
                      decoration: const InputDecoration(labelText: "Roll No"),
                    ),
                    TextField(
                      controller: admissionController,
                      decoration: const InputDecoration(labelText: "Admission No"),
                    ),
                    TextField(
                      controller: parentController,
                      decoration: const InputDecoration(labelText: "Parent Name"),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text("Gender: "),
                        Radio<String>(
                          value: "Male",
                          groupValue: gender,
                          onChanged: (val) {
                            setModalState(() {
                              gender = val!;
                            });
                          },
                        ),
                        const Text("Male"),
                        Radio<String>(
                          value: "Female",
                          groupValue: gender,
                          onChanged: (val) {
                            setModalState(() {
                              gender = val!;
                            });
                          },
                        ),
                        const Text("Female"),
                      ],
                    ),
                    Row(
                      children: [
                        const Text("Status: "),
                        Switch(
                          value: isActive,
                          onChanged: (val) {
                            setModalState(() {
                              isActive = val;
                            });
                          },
                        ),
                        Text(isActive ? "Active" : "Inactive"),
                      ],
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
                        _students.insert(
                          0,
                          StudentItem(
                            name: nameController.text,
                            className: selectedClass,
                            rollNo: rollController.text.isNotEmpty ? rollController.text : "99",
                            admissionNo: admissionController.text.isNotEmpty ? admissionController.text : "ADMO0999",
                            gender: gender,
                            parentName: parentController.text.isNotEmpty ? parentController.text : "TBD",
                            isActive: isActive,
                            avatarUrl: "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100",
                          ),
                        );
                        currentPage = 1;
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
      },
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Filter by Status", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ListTile(
                title: const Text("All"),
                trailing: statusFilter == "All" ? const Icon(Icons.check, color: Colors.blue) : null,
                onTap: () {
                  setState(() => statusFilter = "All");
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text("Active Only"),
                trailing: statusFilter == "Active" ? const Icon(Icons.check, color: Colors.blue) : null,
                onTap: () {
                  setState(() => statusFilter = "Active");
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text("Inactive Only"),
                trailing: statusFilter == "Inactive" ? const Icon(Icons.check, color: Colors.blue) : null,
                onTap: () {
                  setState(() => statusFilter = "Inactive");
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // 1. Filter students by selected class, search query, and status filter
    final filtered = _students.where((st) {
      final matchesClass = st.className == selectedClass;
      final matchesQuery = st.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          st.admissionNo.toLowerCase().contains(searchQuery.toLowerCase()) ||
          st.parentName.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesStatus = statusFilter == "All" ||
          (statusFilter == "Active" && st.isActive) ||
          (statusFilter == "Inactive" && !st.isActive);
      return matchesClass && matchesQuery && matchesStatus;
    }).toList();

    // Stats calculations
    final totalCount = filtered.length;
    final boysCount = filtered.where((st) => st.gender == "Male").length;
    final girlsCount = filtered.where((st) => st.gender == "Female").length;
    final presentToday = (totalCount * 0.9).round(); // Mock present/absent
    final absentToday = totalCount - presentToday;

    // Pagination bounds
    final totalPages = (totalCount / itemsPerPage).ceil();
    final int safeTotalPages = totalPages == 0 ? 1 : totalPages;
    if (currentPage > safeTotalPages) {
      currentPage = safeTotalPages;
    }
    final startIndex = (currentPage - 1) * itemsPerPage;
    final endIndex = startIndex + itemsPerPage > totalCount ? totalCount : startIndex + itemsPerPage;
    final pageItems = filtered.sublist(startIndex, endIndex);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Class Overview Selector Header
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
                    value: selectedClass,
                    underline: const SizedBox(),
                    icon: const Icon(Icons.keyboard_arrow_down, size: 18),
                    style: const TextStyle(color: Colors.black87, fontSize: 13, fontWeight: FontWeight.bold),
                    onChanged: (newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedClass = newValue;
                          currentPage = 1;
                        });
                      }
                    },
                    items: const [
                      DropdownMenuItem(value: "Class 8 - A", child: Text("Class 8 - A")),
                      DropdownMenuItem(value: "Class 9 - A", child: Text("Class 9 - A")),
                    ],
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
                  value: "$totalCount",
                  icon: Icons.people,
                  iconColor: Colors.blue,
                  iconBackgroundColor: Colors.blue.withOpacity(0.1),
                ),
                StatCard(
                  title: "Boys",
                  value: "$boysCount",
                  icon: Icons.male,
                  iconColor: Colors.green,
                  iconBackgroundColor: Colors.green.withOpacity(0.1),
                ),
                StatCard(
                  title: "Girls",
                  value: "$girlsCount",
                  icon: Icons.female,
                  iconColor: Colors.pink,
                  iconBackgroundColor: Colors.pink.withOpacity(0.1),
                ),
                StatCard(
                  title: "Present Today",
                  value: "$presentToday",
                  icon: Icons.check_circle_outline,
                  iconColor: Colors.purple,
                  iconBackgroundColor: Colors.purple.withOpacity(0.1),
                ),
                StatCard(
                  title: "Absent Today",
                  value: "$absentToday",
                  icon: Icons.cancel_outlined,
                  iconColor: Colors.orange,
                  iconBackgroundColor: Colors.orange.withOpacity(0.1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // 3. Students List Section Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Students List ($totalCount)",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B263B),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _showAddStudentDialog,
                  icon: const Icon(Icons.add, size: 14, color: Colors.white),
                  label: const Text("Add Student", style: TextStyle(fontSize: 12, color: Colors.white)),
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
                          currentPage = 1;
                        });
                      },
                      decoration: const InputDecoration(
                        hintText: "Search by name, roll no. or admission no.",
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
                    color: statusFilter == "All" ? Colors.grey[100] : Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: statusFilter == "All" ? Colors.grey[300]! : Colors.blue),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.tune, size: 18, color: statusFilter == "All" ? Colors.grey : Colors.blue),
                    onPressed: _showFilterSheet,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 5. Students Table View
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  width: 600, // Fixed width for scrollable table effect
                  child: Column(
                    children: [
                      // Table Header Row
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Expanded(flex: 3, child: Text("Student Name", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey))),
                            Expanded(flex: 1, child: Text("Roll No.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.center)),
                            Expanded(flex: 2, child: Text("Admission No.", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.center)),
                            Expanded(flex: 1, child: Text("Gender", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.center)),
                            Expanded(flex: 2, child: Text("Parent Name", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey))),
                            Expanded(flex: 2, child: Text("Status", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.center)),
                            Expanded(flex: 1, child: Text("Action", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.right)),
                          ],
                        ),
                      ),
                      const Divider(height: 1, color: Colors.grey),
                      // Table Data Rows
                      if (pageItems.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Text("No students found", style: TextStyle(color: Colors.grey)),
                        )
                      else
                        ...pageItems.map((st) {
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                            decoration: BoxDecoration(
                              border: Border(bottom: BorderSide(color: Colors.grey[100]!)),
                            ),
                            child: Row(
                              children: [
                                // Student Name + Avatar
                                Expanded(
                                  flex: 3,
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 14,
                                        backgroundImage: NetworkImage(st.avatarUrl),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(st.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), overflow: TextOverflow.ellipsis),
                                            Text(st.className, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Roll Number
                                Expanded(
                                  flex: 1,
                                  child: Text(st.rollNo, style: const TextStyle(fontSize: 12), textAlign: TextAlign.center),
                                ),
                                // Admission Number
                                Expanded(
                                  flex: 2,
                                  child: Text(st.admissionNo, style: const TextStyle(fontSize: 12), textAlign: TextAlign.center),
                                ),
                                // Gender
                                Expanded(
                                  flex: 1,
                                  child: Text(st.gender, style: const TextStyle(fontSize: 12), textAlign: TextAlign.center),
                                ),
                                // Parent Name
                                Expanded(
                                  flex: 2,
                                  child: Text(st.parentName, style: const TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis),
                                ),
                                // Status capsule
                                Expanded(
                                  flex: 2,
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: st.isActive ? Colors.green[50] : Colors.red[50],
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        st.isActive ? "Active" : "Inactive",
                                        style: TextStyle(
                                          color: st.isActive ? Colors.green[800] : Colors.red[800],
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // Action Menu Button
                                Expanded(
                                  flex: 1,
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: InkWell(
                                      onTap: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Menu for ${st.name}')),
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
            ),
          ),

          // 6. Pagination Footer
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Showing ${startIndex + 1} to $endIndex of $totalCount students",
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_left, size: 18),
                      onPressed: currentPage > 1
                          ? () {
                              setState(() {
                                currentPage--;
                              });
                            }
                          : null,
                    ),
                    ...List.generate(safeTotalPages, (index) {
                      final page = index + 1;
                      final isSelected = page == currentPage;
                      return InkWell(
                        onTap: () {
                          setState(() {
                            currentPage = page;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.blue[800] : Colors.transparent,
                            borderRadius: BorderRadius.circular(4),
                            border: isSelected ? null : Border.all(color: Colors.grey[300]!),
                          ),
                          child: Text(
                            "$page",
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }),
                    IconButton(
                      icon: const Icon(Icons.arrow_right, size: 18),
                      onPressed: currentPage < safeTotalPages
                          ? () {
                              setState(() {
                                currentPage++;
                              });
                            }
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 7. Quick Actions Row
          QuickActionsBar(
            actions: [
              QuickActionItem(title: "Add Student", icon: Icons.add_circle_outline, onTap: _showAddStudentDialog),
              QuickActionItem(title: "Import Students", icon: Icons.file_upload_outlined, onTap: () {}),
              QuickActionItem(title: "Download Student List", icon: Icons.file_download_outlined, onTap: () {}),
              QuickActionItem(title: "Generate ID Cards", icon: Icons.badge_outlined, onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

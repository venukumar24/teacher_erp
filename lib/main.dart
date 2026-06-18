import 'package:flutter/material.dart';
import 'widgets/custom_header.dart';
import 'widgets/custom_bottom_nav_bar.dart';
import 'screens/home_screen.dart';
import 'screens/classes_screen.dart';
import 'screens/students_screen.dart';
import 'screens/exams_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/more_screen.dart';
import 'screens/meetings_screen.dart';
import 'screens/employees_screen.dart';

void main() {
  runApp(const TeacherErpApp());
}

class TeacherErpApp extends StatelessWidget {
  const TeacherErpApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teacher ERP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
        fontFamily: 'Roboto',
      ),
      home: const MainLayout(),
    );
  }
}

class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentBottomIndex = 0; // 0: Home, 1: Classes, 2: Students, 3: Exams, 4: Reports, 5: More
  String _moreSubScreen = ""; // Empty: More Hub, "Meetings", "Employees"

  // Active sub-tabs state for each screen
  int _classesActiveTab = 0;
  int _studentsActiveTab = 0;
  int _examsActiveTab = 0;
  int _reportsActiveTab = 0;
  int _meetingsActiveTab = 0;
  int _employeesActiveTab = 0;

  // Global Keys to trigger state filters
  final GlobalKey<EmployeesScreenState> _employeesKey = GlobalKey<EmployeesScreenState>();

  // Helper lists of sub-tabs
  final List<String> _classesTabs = ["Class Details", "Class Timetable", "Class Attendance", "Class Diary", "Assignments", "Class Teachers"];
  final List<String> _studentsTabs = ["Students List", "All Student Siblings", "Student ID Cards"];
  final List<String> _examsTabs = ["Exam Details", "Exam Timetable", "Exam Hall Tickets", "Grade Report", "Grade Report Custom"];
  final List<String> _reportsTabs = ["Overview", "Student Reports", "Attendance Reports", "Exam Reports", "Class Reports", "Custom Reports"];
  final List<String> _meetingsTabs = ["Overview", "Schedule Online Meeting", "Calendar"];
  final List<String> _employeesTabs = ["Employees", "Teachers", "Attender/Aaya"];

  @override
  Widget build(BuildContext context) {
    String headerTitle = "";
    String headerSubtitle = "";
    List<String> headerTabs = [];
    int activeSubTab = 0;
    Function(int) onSubTabChanged = (idx) {};
    Widget activeBody = const SizedBox();

    // Determine title, subtitle, tabs and body based on indices
    if (_currentBottomIndex == 0) {
      headerTitle = "Teacher ERP";
      headerSubtitle = "Welcome back, Ms. Priya Sharma";
      headerTabs = [];
      activeBody = HomeScreen(
        onNavigateTab: (index) {
          setState(() {
            _currentBottomIndex = index;
            _moreSubScreen = "";
          });
        },
      );
    } else if (_currentBottomIndex == 1) {
      headerTitle = "Classes";
      headerSubtitle = "Manage and view class information";
      headerTabs = _classesTabs;
      activeSubTab = _classesActiveTab;
      onSubTabChanged = (idx) {
        setState(() {
          _classesActiveTab = idx;
        });
      };
      activeBody = const ClassesScreen();
    } else if (_currentBottomIndex == 2) {
      headerTitle = "Students";
      headerSubtitle = "Manage and view student information";
      headerTabs = _studentsTabs;
      activeSubTab = _studentsActiveTab;
      onSubTabChanged = (idx) {
        setState(() {
          _studentsActiveTab = idx;
        });
      };
      activeBody = const StudentsScreen();
    } else if (_currentBottomIndex == 3) {
      headerTitle = "Examinations";
      headerSubtitle = "Manage and view examination information";
      headerTabs = _examsTabs;
      activeSubTab = _examsActiveTab;
      onSubTabChanged = (idx) {
        setState(() {
          _examsActiveTab = idx;
        });
      };
      activeBody = const ExamsScreen();
    } else if (_currentBottomIndex == 4) {
      headerTitle = "Reports";
      headerSubtitle = "View and analyze school reports";
      headerTabs = _reportsTabs;
      activeSubTab = _reportsActiveTab;
      onSubTabChanged = (idx) {
        setState(() {
          _reportsActiveTab = idx;
        });
      };
      activeBody = const ReportsScreen();
    } else if (_currentBottomIndex == 5) {
      if (_moreSubScreen == "Meetings") {
        headerTitle = "Meetings";
        headerSubtitle = "Manage and view meetings";
        headerTabs = _meetingsTabs;
        activeSubTab = _meetingsActiveTab;
        onSubTabChanged = (idx) {
          setState(() {
            _meetingsActiveTab = idx;
          });
        };
        activeBody = MeetingsScreen(activeTab: _meetingsActiveTab);
      } else if (_moreSubScreen == "Employees") {
        headerTitle = "Employees";
        headerSubtitle = "Manage and view employee information";
        headerTabs = _employeesTabs;
        activeSubTab = _employeesActiveTab;
        onSubTabChanged = (idx) {
          setState(() {
            _employeesActiveTab = idx;
            // Sync subtab with screen state role list
            final roleName = _employeesTabs[idx];
            _employeesKey.currentState?.setRoleTab(roleName);
          });
        };
        activeBody = EmployeesScreen(key: _employeesKey);
      } else {
        headerTitle = "More Portals";
        headerSubtitle = "Access extended school ERP features";
        headerTabs = [];
        activeBody = MoreScreen(
          onOptionSelected: (option) {
            setState(() {
              _moreSubScreen = option;
            });
          },
        );
      }
    }

    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D1B2A), Color(0xFF1B263B)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100'),
                  ),
                  const SizedBox(height: 8),
                  const Text("Ms. Priya Sharma", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                  Text("Mathematics Dept", style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Dashboard"),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentBottomIndex = 0;
                  _moreSubScreen = "";
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.video_camera_front),
              title: const Text("Meetings"),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentBottomIndex = 5;
                  _moreSubScreen = "Meetings";
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Employees"),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentBottomIndex = 5;
                  _moreSubScreen = "Employees";
                });
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // 1. Unified Gradient Header with nested sub-tabs navigation
          CustomHeader(
            title: headerTitle,
            subtitle: headerSubtitle,
            tabs: headerTabs,
            activeTab: activeSubTab,
            onTabChanged: onSubTabChanged,
            onMenuPressed: () {
              // If we are in a sub-portal of More, the menu button goes back to the More hub
              if (_currentBottomIndex == 5 && _moreSubScreen.isNotEmpty) {
                setState(() {
                  _moreSubScreen = "";
                });
              } else {
                Scaffold.of(context).openDrawer();
              }
            },
          ),
          // Back button indicator when in More sub-portals
          if (_currentBottomIndex == 5 && _moreSubScreen.isNotEmpty)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        _moreSubScreen = "";
                      });
                    },
                    child: const Row(
                      children: [
                        Icon(Icons.arrow_back, size: 16, color: Colors.blue),
                        SizedBox(width: 4),
                        Text("Back to More Hub", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          // 2. Active Screen Content Body
          Expanded(
            child: activeBody,
          ),
        ],
      ),
      // 3. Persistent Unified Bottom Navigation Bar
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentBottomIndex,
        onTap: (index) {
          setState(() {
            _currentBottomIndex = index;
            // Clear sub-screen state when changing primary tabs
            if (index != 5) {
              _moreSubScreen = "";
            }
          });
        },
      ),
    );
  }
}

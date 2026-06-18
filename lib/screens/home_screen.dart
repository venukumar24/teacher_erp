import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';

class HomeScreen extends StatelessWidget {
  final Function(int) onNavigateTab;

  const HomeScreen({
    Key? key,
    required this.onNavigateTab,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header banner space placeholder since CustomHeader is placed globally
          const SizedBox(height: 12),

          // 1. Top Quick Action Grid (Horizontal)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildTopActionItem(context, Icons.how_to_reg, "Mark Attendance", () {
                      onNavigateTab(1); // Go to Classes for attendance
                    }, Colors.purple),
                    _buildTopActionItem(context, Icons.class_, "My Classes", () {
                      onNavigateTab(1); // Classes tab
                    }, Colors.green),
                    _buildTopActionItem(context, Icons.assignment, "Assignments", () {
                      onNavigateTab(1); // Classes -> Assignments
                    }, Colors.orange),
                    _buildTopActionItem(context, Icons.description, "Examinations", () {
                      onNavigateTab(3); // Exams tab
                    }, Colors.blue),
                    _buildTopActionItem(context, Icons.bar_chart, "Reports", () {
                      onNavigateTab(4); // Reports tab
                    }, Colors.red),
                    _buildTopActionItem(context, Icons.calendar_month, "Calendar", () {
                      onNavigateTab(5); // More -> Meetings / Calendar
                    }, Colors.indigo),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 2. Overview Stats (Horizontal scroll)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              "Overview",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B263B),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                StatCard(
                  title: "Classes Assigned",
                  value: "6",
                  icon: Icons.school,
                  iconColor: Colors.blue,
                  iconBackgroundColor: Colors.blue.withOpacity(0.1),
                ),
                StatCard(
                  title: "Total Students",
                  value: "138",
                  icon: Icons.people,
                  iconColor: Colors.green,
                  iconBackgroundColor: Colors.green.withOpacity(0.1),
                ),
                StatCard(
                  title: "Assignments",
                  value: "12",
                  icon: Icons.assignment_outlined,
                  iconColor: Colors.orange,
                  iconBackgroundColor: Colors.orange.withOpacity(0.1),
                ),
                StatCard(
                  title: "Exams Scheduled",
                  value: "2",
                  icon: Icons.event,
                  iconColor: Colors.purple,
                  iconBackgroundColor: Colors.purple.withOpacity(0.1),
                ),
                StatCard(
                  title: "Teaching Hours",
                  value: "18h 30m",
                  icon: Icons.timer,
                  iconColor: Colors.red,
                  iconBackgroundColor: Colors.red.withOpacity(0.1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // 3. Today's Schedule
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Today's Schedule",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B263B),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    onNavigateTab(1); // Go to classes timetable
                  },
                  child: const Text(
                    "View Timetable >",
                    style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              _buildScheduleCard("08:00 AM\n- 08:45 AM", "Mathematics", "Class 8 - A", "Room 101", false),
              _buildScheduleCard("09:00 AM\n- 09:45 AM", "Mathematics", "Class 9 - B", "Room 103", false),
              _buildScheduleCard("10:00 AM\n- 10:45 AM", "Mathematics", "Class 8 - C", "Room 105", false),
              _buildScheduleCard("10:45 AM\n- 11:00 AM", "Break Time", "", "", true),
              _buildScheduleCard("11:00 AM\n- 11:45 AM", "Mathematics", "Class 10 - A", "Room 106", false),
            ],
          ),
          const SizedBox(height: 16),

          // 4. Pending Tasks & Upcoming Events Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Pending Tasks Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Pending Tasks",
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1B263B)),
                          ),
                          InkWell(
                            onTap: () {},
                            child: const Text("View All", style: TextStyle(color: Colors.blue, fontSize: 11, fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                      const SizedBox(height: 8),
                      _buildPendingTaskCard(Icons.checklist, "Check Assignments", "8 Pending", Colors.purple),
                      _buildPendingTaskCard(Icons.grade, "Grade Submissions", "5 Pending", Colors.orange),
                      _buildPendingTaskCard(Icons.how_to_reg, "Mark Attendance", "2 Classes", Colors.blue),
                      _buildPendingTaskCard(Icons.campaign, "Announcements", "1 Unread", Colors.green),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Upcoming Events Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Upcoming Events",
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1B263B)),
                          ),
                          InkWell(
                            onTap: () {},
                            child: const Text("View Calendar", style: TextStyle(color: Colors.blue, fontSize: 11, fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                      const SizedBox(height: 8),
                      _buildUpcomingEventCard("MAY\n25", "Unit Test - Mathematics (Class 8)", "10:00 AM | Exam Hall 1"),
                      _buildUpcomingEventCard("MAY\n27", "Parent Teacher Meeting", "11:30 AM | Conference Room"),
                      _buildUpcomingEventCard("MAY\n31", "Science Exhibition", "01:00 PM | School Auditorium"),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // 5. Staff Meeting Announcement Card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.volume_up, color: Colors.green, size: 18),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "Staff Meeting",
                        style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B263B)),
                      ),
                      const Spacer(),
                      const Text(
                        "20 May 2024",
                        style: TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Monthly staff meeting will be held on 22 May 2024 at 3:00 PM in the conference room. All teachers are requested to attend.",
                    style: TextStyle(color: Colors.black87, fontSize: 12, height: 1.4),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        "New",
                        style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildTopActionItem(BuildContext context, IconData icon, String label, VoidCallback onTap, Color color) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 85,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleCard(String time, String subject, String className, String room, bool isBreak) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isBreak ? Colors.purple[50]?.withOpacity(0.3) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 1),
          ),
        ],
        border: Border.all(color: isBreak ? Colors.purple[100]! : Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Time Column
          SizedBox(
            width: 80,
            child: Text(
              time,
              style: TextStyle(
                color: isBreak ? Colors.purple[600] : Colors.blue[800],
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            height: 24,
            width: 1,
            color: Colors.grey[300],
          ),
          const SizedBox(width: 16),
          // Icon & Class Details
          Icon(
            isBreak ? Icons.local_cafe : Icons.menu_book,
            color: isBreak ? Colors.purple : Colors.blue,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isBreak ? Colors.purple[900] : const Color(0xFF1B263B),
                  ),
                ),
                if (!isBreak) ...[
                  const SizedBox(height: 2),
                  Text(
                    className,
                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                  ),
                ],
              ],
            ),
          ),
          if (!isBreak) ...[
            Row(
              children: [
                const Icon(Icons.location_on, size: 12, color: Colors.grey),
                const SizedBox(width: 2),
                Text(
                  room,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(width: 12),
            const Icon(Icons.more_vert, color: Colors.grey, size: 20),
          ],
        ],
      ),
    );
  }

  Widget _buildPendingTaskCard(IconData icon, String title, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            status,
            style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 4),
          Icon(Icons.arrow_forward_ios, color: color, size: 10),
        ],
      ),
    );
  }

  Widget _buildUpcomingEventCard(String date, String title, String details) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              date,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blue[800], fontSize: 9, fontWeight: FontWeight.bold, height: 1.1),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black87),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  details,
                  style: const TextStyle(color: Colors.grey, fontSize: 9),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

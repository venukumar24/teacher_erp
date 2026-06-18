import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';
import '../widgets/quick_actions.dart';

class MeetingItem {
  final String title;
  final String category;
  final String date;
  final String time;
  final int participants;

  MeetingItem({
    required this.title,
    required this.category,
    required this.date,
    required this.time,
    required this.participants,
  });
}

class MeetingsScreen extends StatefulWidget {
  const MeetingsScreen({Key? key}) : super(key: key);

  @override
  State<MeetingsScreen> createState() => _MeetingsScreenState();
}

class _MeetingsScreenState extends State<MeetingsScreen> {
  int selectedDateDay = 24; // Default selected day (May 24)
  final List<MeetingItem> _meetings = [
    MeetingItem(title: "Class 8 - A Parent Teacher Meeting", category: "Parent Teacher Meeting", date: "24 May 2024", time: "10:00 AM", participants: 12),
    MeetingItem(title: "Staff Meeting", category: "Monthly Staff Meeting", date: "25 May 2024", time: "03:00 PM", participants: 18),
    MeetingItem(title: "Science Department Meeting", category: "Department Meeting", date: "27 May 2024", time: "11:00 AM", participants: 8),
    MeetingItem(title: "Project Discussion - Grade 10", category: "Academic Discussion", date: "29 May 2024", time: "02:30 PM", participants: 6),
    MeetingItem(title: "School Management Meeting", category: "Management Meeting", date: "31 May 2024", time: "04:00 PM", participants: 15),
  ];

  void _showJoinMeetingOverlay(String meetingTitle) {
    bool isMuted = false;
    bool isVideoOff = false;

    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.9),
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (context, anim1, anim2) {
        return StatefulBuilder(
          builder: (context, setOverlayState) {
            return Scaffold(
              backgroundColor: Colors.transparent,
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      // Top header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                meetingTitle,
                                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              const Text("PTM Session - Live", style: TextStyle(color: Colors.green, fontSize: 12)),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
                            child: const Text("REC", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                      const Spacer(),
                      // Simulated video feed box
                      Container(
                        height: 350,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[900],
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Center(
                          child: isVideoOff
                              ? const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.videocam_off, color: Colors.white54, size: 48),
                                    SizedBox(height: 8),
                                    Text("Your video is turned off", style: TextStyle(color: Colors.white70)),
                                  ],
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(24),
                                  child: Image.network(
                                    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                ),
                        ),
                      ),
                      const Spacer(),
                      // Bottom controllers row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Mute
                          FloatingActionButton(
                            backgroundColor: isMuted ? Colors.red : Colors.white24,
                            child: Icon(isMuted ? Icons.mic_off : Icons.mic, color: Colors.white),
                            onPressed: () {
                              setOverlayState(() {
                                isMuted = !isMuted;
                              });
                            },
                          ),
                          // Camera
                          FloatingActionButton(
                            backgroundColor: isVideoOff ? Colors.red : Colors.white24,
                            child: Icon(isVideoOff ? Icons.videocam_off : Icons.videocam, color: Colors.white),
                            onPressed: () {
                              setOverlayState(() {
                                isVideoOff = !isVideoOff;
                              });
                            },
                          ),
                          // Leave
                          FloatingActionButton(
                            backgroundColor: Colors.red,
                            child: const Icon(Icons.call_end, color: Colors.white),
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("You left the meeting")),
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showScheduleMeetingDialog() {
    final titleController = TextEditingController();
    final categoryController = TextEditingController();
    final dateController = TextEditingController();
    final timeController = TextEditingController();
    final participantsController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text("Schedule Online Meeting"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Meeting Topic / Class"),
                ),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: "Category (e.g. Department Meeting)"),
                ),
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(labelText: "Date (e.g. 24 May 2024)"),
                ),
                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(labelText: "Time (e.g. 10:00 AM)"),
                ),
                TextField(
                  controller: participantsController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Expected Participants"),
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
                if (titleController.text.isNotEmpty) {
                  setState(() {
                    _meetings.add(MeetingItem(
                      title: titleController.text,
                      category: categoryController.text.isNotEmpty ? categoryController.text : "Online Meeting",
                      date: dateController.text.isNotEmpty ? dateController.text : "24 May 2024",
                      time: timeController.text.isNotEmpty ? timeController.text : "10:00 AM",
                      participants: int.tryParse(participantsController.text) ?? 10,
                    ));
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${titleController.text} scheduled successfully')),
                  );
                }
              },
              child: const Text("Schedule"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine meetings scheduled for the currently selected calendar date
    final String selectedDateString = "$selectedDateDay May 2024";
    final selectedDayMeetings = _meetings.where((mt) => mt.date == selectedDateString).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Overview Section
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Overview",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B263B),
              ),
            ),
          ),
          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                StatCard(
                  title: "Upcoming Meetings",
                  value: "${_meetings.length}",
                  icon: Icons.video_camera_front,
                  iconColor: Colors.blue,
                  iconBackgroundColor: Colors.blue.withOpacity(0.1),
                ),
                StatCard(
                  title: "Completed Meetings",
                  value: "18",
                  icon: Icons.check_circle_outline,
                  iconColor: Colors.green,
                  iconBackgroundColor: Colors.green.withOpacity(0.1),
                ),
                StatCard(
                  title: "Pending Meetings",
                  value: "3",
                  icon: Icons.hourglass_top,
                  iconColor: Colors.orange,
                  iconBackgroundColor: Colors.orange.withOpacity(0.1),
                ),
                StatCard(
                  title: "Total Participants",
                  value: "96",
                  icon: Icons.group,
                  iconColor: Colors.purple,
                  iconBackgroundColor: Colors.purple.withOpacity(0.1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // 2. Upcoming Meetings List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Upcoming Meetings (${_meetings.length})",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B263B),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("View All", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _meetings.length,
                separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.grey),
                itemBuilder: (context, index) {
                  final mt = _meetings[index];
                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Meeting icon
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.videocam_outlined, color: Colors.blue[800], size: 20),
                        ),
                        const SizedBox(width: 12),
                        // Text details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                mt.title,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1B263B)),
                              ),
                              Text(
                                mt.category,
                                style: TextStyle(color: Colors.grey[500], fontSize: 11),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Icon(Icons.calendar_today, size: 10, color: Colors.grey[600]),
                                  const SizedBox(width: 4),
                                  Text(mt.date, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                                  const SizedBox(width: 12),
                                  Icon(Icons.access_time, size: 10, color: Colors.grey[600]),
                                  const SizedBox(width: 4),
                                  Text(mt.time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                                  const SizedBox(width: 12),
                                  Icon(Icons.group_outlined, size: 10, color: Colors.grey[600]),
                                  const SizedBox(width: 4),
                                  Text("${mt.participants} Part.", style: const TextStyle(fontSize: 10, color: Colors.grey)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Join Button
                        ElevatedButton(
                          onPressed: () => _showJoinMeetingOverlay(mt.title),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[800],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text("Join", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.more_vert, color: Colors.grey, size: 20),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 20),

          // 3. Calendar Grid & Strip Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Calendar",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B263B),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(6)),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 12, color: Colors.grey),
                      const SizedBox(width: 6),
                      const Text("May 2024", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 6),
                      Icon(Icons.keyboard_arrow_left, size: 16, color: Colors.grey[600]),
                      Icon(Icons.keyboard_arrow_right, size: 16, color: Colors.grey[600]),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Weekly Calendar strip (19 to 31 May)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCalendarDayHeader("Sun"),
                      _buildCalendarDayHeader("Mon"),
                      _buildCalendarDayHeader("Tue"),
                      _buildCalendarDayHeader("Wed"),
                      _buildCalendarDayHeader("Thu"),
                      _buildCalendarDayHeader("Fri"),
                      _buildCalendarDayHeader("Sat"),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCalendarDayNumber(19),
                      _buildCalendarDayNumber(20),
                      _buildCalendarDayNumber(21),
                      _buildCalendarDayNumber(22),
                      _buildCalendarDayNumber(23),
                      _buildCalendarDayNumber(24),
                      _buildCalendarDayNumber(25),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCalendarDayNumber(26),
                      _buildCalendarDayNumber(27),
                      _buildCalendarDayNumber(28),
                      _buildCalendarDayNumber(29),
                      _buildCalendarDayNumber(30),
                      _buildCalendarDayNumber(31),
                      _buildCalendarDayNumber(1, isNextMonth: true),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Events lists for selected date
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Schedule for $selectedDateString",
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                if (selectedDayMeetings.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: const Center(
                      child: Text("No meetings scheduled for this day", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ),
                  )
                else
                  ...selectedDayMeetings.map((mt) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(mt.time, style: TextStyle(color: Colors.blue[800], fontSize: 11, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 2),
                              const Text("Duration: 1h", style: TextStyle(color: Colors.grey, fontSize: 9)),
                            ],
                          ),
                          const SizedBox(width: 12),
                          Container(height: 24, width: 1, color: Colors.grey[300]),
                          const SizedBox(width: 12),
                          const Icon(Icons.videocam, color: Colors.blue, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(mt.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF1B263B))),
                                Text(mt.category, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(4)),
                            child: Text("Upcoming", style: TextStyle(color: Colors.blue[800], fontSize: 9, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.more_vert, color: Colors.grey, size: 18),
                        ],
                      ),
                    );
                  }).toList(),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // 4. Quick Actions
          QuickActionsBar(
            actions: [
              QuickActionItem(title: "Schedule Meeting", icon: Icons.add_circle_outline, onTap: _showScheduleMeetingDialog),
              QuickActionItem(title: "View Calendar", icon: Icons.calendar_month, onTap: () {}),
              QuickActionItem(title: "Meeting History", icon: Icons.history, onTap: () {}),
              QuickActionItem(title: "Meeting Link Settings", icon: Icons.link, onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarDayHeader(String day) {
    return Expanded(
      child: Center(
        child: Text(
          day,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildCalendarDayNumber(int num, {bool isNextMonth = false}) {
    final isSelected = num == selectedDateDay && !isNextMonth;
    return Expanded(
      child: InkWell(
        onTap: isNextMonth
            ? null
            : () {
                setState(() {
                  selectedDateDay = num;
                });
              },
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue[800] : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Text(
            "$num",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isNextMonth
                  ? Colors.grey[300]
                  : (isSelected ? Colors.white : Colors.black87),
            ),
          ),
        ),
      ),
    );
  }
}

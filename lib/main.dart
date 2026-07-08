import 'package:basic_ui_part_two/learning_dashboard_tile.dart';
import 'package:basic_ui_part_two/lesson_tile.dart';
import 'package:basic_ui_part_two/summary_card.dart';
import 'package:basic_ui_part_two/topic_card.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Basic UI - Part Two"),
        backgroundColor: const Color.fromARGB(255, 39, 118, 196),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LearningDashboardTitle(),
              const SizedBox(height: 24),
              const Text(
                "Summary",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  SummaryCard(
                    title: "Topics",
                    value: "12",
                    icon: Icons.menu_book,
                    color: Colors.blue,
                  ),
                  SummaryCard(
                    title: "Lessons",
                    value: "28",
                    icon: Icons.check_circle,
                    color: Colors.green,
                  ),
                  SummaryCard(
                    title: "Study Time",
                    value: "5h 30m",
                    icon: Icons.timer,
                    color: Colors.purple,
                  ),
                  SummaryCard(
                    title: "Badges",
                    value: "8",
                    icon: Icons.star,
                    color: Colors.orange,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                "Recent Lessons",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  LessonTile(
                    title: "Getting Started with Flutter",
                    subtitle: "Introduction",
                    icon: Icons.phone_android,
                    color: Colors.blue,
                  ),
                  LessonTile(
                    title: "Widgets in Flutter",
                    subtitle: "Core Concepts",
                    icon: Icons.widgets,
                    color: Colors.green,
                  ),
                  LessonTile(
                    title: "Layout Widgets",
                    subtitle: "Row, Column, Container",
                    icon: Icons.brush,
                    color: Colors.orange,
                  ),
                  LessonTile(
                    title: "State Management Basics",
                    subtitle: "setState and beyond",
                    icon: Icons.star,
                    color: Colors.purple,
                  ),
                  LessonTile(
                    title: "Handling User Input",
                    subtitle: "Buttons, TextField, Forms",
                    icon: Icons.settings,
                    color: Colors.teal,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                "Popular Topics",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  int columnCount = 3;
                  if (constraints.maxWidth < 500) {
                    columnCount = 2;
                  }
                  if (constraints.maxWidth < 320) {
                    columnCount = 1;
                  }
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: columnCount,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: const [
                      TopicCard(
                        title: "Widgets",
                        icon: Icons.widgets,
                        color: Colors.blue,
                      ),
                      TopicCard(
                        title: "Layouts",
                        icon: Icons.dashboard,
                        color: Colors.green,
                      ),
                      TopicCard(
                        title: "State",
                        icon: Icons.sync,
                        color: Colors.purple,
                      ),
                      TopicCard(
                        title: "Forms",
                        icon: Icons.edit_note,
                        color: Colors.orange,
                      ),
                      TopicCard(
                        title: "Navigation",
                        icon: Icons.navigation,
                        color: Colors.teal,
                      ),
                      TopicCard(
                        title: "Themes",
                        icon: Icons.palette,
                        color: Colors.pink,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,

                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    debugPrint("Continue Learning clicked");
                  },
                  icon: Icon(Icons.emoji_events),
                  label: Text(
                    "Continue Learning",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const Center(
                child: Text(
                  "Keep learning. Keep building.",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

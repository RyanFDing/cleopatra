import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentStreak = 5;
  double weeklyProgress = 0.75;
  String currentLevel = "A1 Beginner";
  String userName = "Alex";
  
  // Mock data for weekly calendar
  List<Map<String, dynamic>> weekData = [
    {'day': 'M', 'date': '26', 'completed': true, 'isToday': false},
    {'day': 'T', 'date': '27', 'completed': true, 'isToday': false},
    {'day': 'W', 'date': '28', 'completed': true, 'isToday': true},
    {'day': 'T', 'date': '29', 'completed': false, 'isToday': false},
    {'day': 'F', 'date': '30', 'completed': false, 'isToday': false},
    {'day': 'S', 'date': '31', 'completed': false, 'isToday': false},
    {'day': 'S', 'date': '32', 'completed': false, 'isToday': false},
  ];

  // Navigation data
  List<Map<String, dynamic>> learningActivities = [
    {
      'title': 'Lessons',
      'subtitle': 'Interactive learning modules',
      'icon': Icons.school,
      'color': const Color(0xFF4CAF50),
      'progress': 0.65,
      'count': '12 available',
      'route': '/lessons',
    },
    {
      'title': 'Quizzes',
      'subtitle': 'Test your knowledge',
      'icon': Icons.quiz,
      'color': const Color(0xFF2196F3),
      'progress': 0.45,
      'count': '8 completed',
      'route': '/quizzes',
    },
    {
      'title': 'Roleplay',
      'subtitle': 'Practice conversations',
      'icon': Icons.people,
      'color': const Color(0xFFFF9800),
      'progress': 0.30,
      'count': '5 scenarios',
      'route': '/roleplay',
    },
    {
      'title': 'Flashcards',
      'subtitle': 'Memorize vocabulary',
      'icon': Icons.style,
      'color': const Color(0xFF9C27B0),
      'progress': 0.80,
      'count': '156 words',
      'route': '/flashcards',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildCurrentLevelCard(),
              const SizedBox(height: 24),
              _buildLearningActivitiesGrid(),
              const SizedBox(height: 24),
              _buildWeeklyJourneyCard(),
              const SizedBox(height: 24),
              _buildWeeklyMasteryCard(),
              const SizedBox(height: 24),
              _buildTodaysFocusCard(),
              const SizedBox(height: 24),
              _buildQuickActions(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, $userName!',
              style: GoogleFonts.inter(
                fontSize: 36,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF353E49),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Ready for today's adventure?",
              style: GoogleFonts.inter(
                fontSize: 21,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF646C76),
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: _showUserProfile,
          child: Container(
            width: 57,
            height: 57,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [Color(0xFF8F3ED4), Color(0xFFB968C7)],
              ),
            ),
            child: const Icon(
              Icons.person,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentLevelCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 79,
            height: 79,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF8F3ED4), Color(0xFFB968C7)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.school,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Level',
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF333C48),
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: _showLevelDetails,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7E7F9),
                      border: Border.all(color: const Color(0xFFF1E0FB)),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Text(
                      currentLevel,
                      style: GoogleFonts.inter(
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF8F3ED4),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLearningActivitiesGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Learning Activities',
          style: GoogleFonts.inter(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF353E49),
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemCount: learningActivities.length,
          itemBuilder: (context, index) {
            final activity = learningActivities[index];
            return _buildActivityCard(activity);
          },
        ),
      ],
    );
  }

  Widget _buildActivityCard(Map<String, dynamic> activity) {
    return GestureDetector(
      onTap: () => _navigateToActivity(activity),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: activity['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    activity['icon'],
                    color: activity['color'],
                    size: 28,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: activity['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${(activity['progress'] * 100).toInt()}%',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: activity['color'],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              activity['title'],
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF353E49),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              activity['subtitle'],
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFF646C76),
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: activity['progress'],
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(activity['color']),
                    minHeight: 4,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  activity['count'],
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFF646C76),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyJourneyCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "This Week's Journey",
            style: GoogleFonts.inter(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF3E4652),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: weekData.map((day) => _buildDayItem(day)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDayItem(Map<String, dynamic> day) {
    bool isCompleted = day['completed'];
    bool isToday = day['isToday'];
    
    return GestureDetector(
      onTap: () => _onDayTapped(day),
      child: Column(
        children: [
          Text(
            day['day'],
            style: GoogleFonts.inter(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF6E7681),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: isCompleted ? const Color(0xFF4CAF50) : const Color(0xFFE0E4E7),
              borderRadius: BorderRadius.circular(32),
              border: isToday ? Border.all(color: const Color(0xFF8F3ED4), width: 3) : null,
            ),
            child: Icon(
              isCompleted ? Icons.check : Icons.calendar_today,
              color: isCompleted ? Colors.white : const Color(0xFF9E9E9E),
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            day['date'],
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF8D939D),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyMasteryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Weekly Mastery',
            style: GoogleFonts.inter(
              fontSize: 25,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF353E4B),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 195,
            height: 196,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 195,
                  height: 195,
                  child: CircularProgressIndicator(
                    value: weeklyProgress,
                    strokeWidth: 12,
                    backgroundColor: const Color(0xFFE0E4E7),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${(weeklyProgress * 100).toInt()}%',
                      style: GoogleFonts.inter(
                        fontSize: 35,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF333C49),
                      ),
                    ),
                    Text(
                      'completed',
                      style: GoogleFonts.inter(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF9297A1),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "You're doing amazing! Keep up the great work.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 21,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF646D79),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodaysFocusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 51,
                height: 51,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2196F3), Color(0xFF21CBF3)],
                  ),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: const Icon(
                  Icons.lightbulb,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                "Today's Focus",
                style: GoogleFonts.inter(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3A4049),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Practice past tense verbs and common expressions',
            style: GoogleFonts.inter(
              fontSize: 21,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF545963),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _startTodaysLesson,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8F3ED4),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                "Start Today's Lesson",
                style: GoogleFonts.inter(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFFEF3E5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: GoogleFonts.inter(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF353E49),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildQuickActionButton(
                'Daily Challenge',
                Icons.emoji_events,
                const Color(0xFFFF9800),
                () => _navigateToActivity({'route': '/daily-challenge', 'title': 'Daily Challenge'}),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildQuickActionButton(
                'Vocabulary',
                Icons.book,
                const Color(0xFF4CAF50),
                () => _navigateToActivity({'route': '/vocabulary', 'title': 'Vocabulary'}),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionButton(String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', true, () {}),
          _buildNavItem(Icons.school, 'Learn', false, () => _navigateToActivity({'route': '/lessons', 'title': 'Lessons'})),
          _buildNavItem(Icons.assessment, 'Progress', false, () => _navigateToActivity({'route': '/progress', 'title': 'Progress'})),
          _buildNavItem(Icons.person, 'Profile', false, _showUserProfile),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFF8F3ED4) : const Color(0xFF9E9E9E),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: isActive ? const Color(0xFF8F3ED4) : const Color(0xFF9E9E9E),
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToActivity(Map<String, dynamic> activity) {
    // Show navigation message for now
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigating to ${activity['title']}...'),
        backgroundColor: const Color(0xFF8F3ED4),
      ),
    );
    
    // Here you would implement actual navigation:
    // Navigator.pushNamed(context, activity['route']);
    // or
    // Navigator.push(context, MaterialPageRoute(builder: (context) => LessonsScreen()));
  }

  void _showUserProfile() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'User Profile',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileItem('Name', userName),
            _buildProfileItem('Level', currentLevel),
            _buildProfileItem('Current Streak', '$currentStreak days'),
            _buildProfileItem('Weekly Progress', '${(weeklyProgress * 100).toInt()}%'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: GoogleFonts.inter(color: const Color(0xFF8F3ED4)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label:',
            style: GoogleFonts.inter(fontWeight: FontWeight.w500),
          ),
          Text(
            value,
            style: GoogleFonts.inter(color: const Color(0xFF8F3ED4)),
          ),
        ],
      ),
    );
  }

  void _showLevelDetails() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Level Details',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current Level: $currentLevel'),
            const SizedBox(height: 8),
            Text('Progress: ${(weeklyProgress * 100).toInt()}% this week'),
            const SizedBox(height: 8),
            const Text('Skills learned: Basic vocabulary, present tense'),
            const SizedBox(height: 8),
            const Text('Next milestone: A2 Elementary'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: GoogleFonts.inter(color: const Color(0xFF8F3ED4)),
            ),
          ),
        ],
      ),
    );
  }

  void _onDayTapped(Map<String, dynamic> day) {
    if (day['completed']) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Great job! You completed your lesson on day ${day['date']}'),
          backgroundColor: Colors.green,
        ),
      );
    } else if (day['isToday']) {
      _startTodaysLesson();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('This lesson will be available on day ${day['date']}'),
        ),
      );
    }
  }

  void _startTodaysLesson() {
    setState(() {
      // Update today's completion status
      for (var day in weekData) {
        if (day['isToday']) {
          day['completed'] = true;
          break;
        }
      }
      // Update progress
      weeklyProgress = (weeklyProgress + 0.1).clamp(0.0, 1.0);
      currentStreak++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Starting today\'s lesson: Past tense verbs!'),
        backgroundColor: Color(0xFF8F3ED4),
      ),
    );

    // Navigate to lessons screen
    _navigateToActivity({'route': '/lessons', 'title': 'Today\'s Lesson'});
  }
}
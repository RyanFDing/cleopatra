import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  int currentStreak = 7;
  int lessonProgress = 1;
  int totalLessons = 5;
  String userName = "Alex";
  
  // Daily lessons data
  List<Map<String, dynamic>> dailyLessons = [
    {
      'title': 'Vocabulary Flashcards',
      'subtitle': 'Learn 10 new words',
      'icon': Icons.style,
      'color': const Color(0xFF9C27B0),
      'progress': 0.0,
      'isCompleted': false,
      'type': 'flashcards',
    },
    {
      'title': 'Grammar Tip of the Day',
      'subtitle': 'Past perfect tense',
      'icon': Icons.menu_book,
      'color': const Color(0xFF4CAF50),
      'progress': 1.0,
      'isCompleted': true,
      'type': 'grammar',
    },
    {
      'title': 'Roleplay with AI Tutor',
      'subtitle': 'Restaurant conversation',
      'icon': Icons.people,
      'color': const Color(0xFFFF9800),
      'progress': 0.0,
      'isCompleted': false,
      'type': 'roleplay',
    },
    {
      'title': 'Listening Challenge',
      'subtitle': 'News podcast - 5 minutes',
      'icon': Icons.headphones,
      'color': const Color(0xFF2196F3),
      'progress': 0.0,
      'isCompleted': false,
      'type': 'listening',
    },
    {
      'title': 'Mini Quiz',
      'subtitle': 'Test your knowledge',
      'icon': Icons.quiz,
      'color': const Color(0xFFE91E63),
      'progress': 0.0,
      'isCompleted': false,
      'type': 'quiz',
    },
  ];

  // Special activities
  Map<String, dynamic> specialActivity = {
    'title': 'Talk with Cleopatra',
    'subtitle': 'Historical roleplay challenge',
    'icon': Icons.auto_stories,
    'color': const Color(0xFF9C27B0),
    'isUnlocked': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              _buildStreakTracker(),
              _buildLessonProgress(),
              _buildDailyLessonsSection(),
              _buildSpecialActivity(),
              _buildProgressIndicator(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                color: Color(0xFF7B8188),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Friday, August 1, 2025',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF7B8188),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Welcome back, $userName!',
            style: GoogleFonts.inter(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF39414C),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Container(
                width: 10,
                height: 11,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "Today's Lesson Dashboard",
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF737A82),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStreakTracker() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8F3ED4), Color(0xFFB968C7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8F3ED4).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.local_fire_department,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Streak',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '$currentStreak',
                      style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'days',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: _showStreakDetails,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'View',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonProgress() {
    double progressPercentage = lessonProgress / totalLessons;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(21),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Lesson Progress',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF464E59),
                ),
              ),
              Text(
                '$lessonProgress/$totalLessons completed',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  color: const Color(0xFF7A818B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: progressPercentage,
            backgroundColor: const Color(0xFFE8EAED),
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Text(
            '${(progressPercentage * 100).toInt()}% of today\'s lessons completed',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF737A82),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyLessonsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's Lesson Plan",
                style: GoogleFonts.inter(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3F4751),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF0CD),
                  border: Border.all(color: const Color(0xFFFDE896)),
                  borderRadius: BorderRadius.circular(21),
                ),
                child: Text(
                  'Daily Lessons',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFC77B3F),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...dailyLessons.map((lesson) => _buildLessonCard(lesson)).toList(),
        ],
      ),
    );
  }

  Widget _buildLessonCard(Map<String, dynamic> lesson) {
    bool isCompleted = lesson['isCompleted'];
    double progress = lesson['progress'];
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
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
          Row(
            children: [
              Container(
                width: 65,
                height: 66,
                decoration: BoxDecoration(
                  color: lesson['color'].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  lesson['icon'],
                  color: lesson['color'],
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson['title'],
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF48505B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lesson['subtitle'],
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF777F89),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => _startLesson(lesson),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: isCompleted 
                        ? const Color(0xFFD1FAE5)
                        : const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isCompleted) ...[
                        const Icon(
                          Icons.check,
                          color: Color(0xFF3F997B),
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Text(
                        isCompleted ? 'Done' : 'Start',
                        style: GoogleFonts.inter(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: isCompleted 
                              ? const Color(0xFF3F997B)
                              : const Color(0xFF69707D),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: const Color(0xFFE8EAED),
            valueColor: AlwaysStoppedAnimation<Color>(lesson['color']),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialActivity() {
    bool isUnlocked = _getCompletedLessonsCount() >= 4;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: GestureDetector(
        onTap: isUnlocked ? () => _startSpecialActivity() : null,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: isUnlocked 
                ? const LinearGradient(
                    colors: [Color(0xFF9C27B0), Color(0xFFE91E63)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: isUnlocked ? null : const Color(0xFFE5E7EB),
            borderRadius: BorderRadius.circular(19),
            boxShadow: isUnlocked ? [
              BoxShadow(
                color: const Color(0xFF9C27B0).withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ] : null,
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: isUnlocked 
                      ? Colors.white.withOpacity(0.2)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  isUnlocked ? Icons.auto_stories : Icons.lock,
                  color: isUnlocked ? Colors.white : const Color(0xFF9E9E9E),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      specialActivity['title'],
                      style: GoogleFonts.inter(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: isUnlocked 
                            ? const Color(0xFFFAEFFA)
                            : const Color(0xFF7A818E),
                      ),
                    ),
                    if (!isUnlocked) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Complete ${4 - _getCompletedLessonsCount()} more activities',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: const Color(0xFF7A818E),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (isUnlocked)
                const Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                  size: 24,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    int completedLessons = _getCompletedLessonsCount();
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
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
        children: [
          Text(
            'Daily Progress',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF39414C),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildProgressStat('Completed', '$completedLessons', const Color(0xFF4CAF50)),
              _buildProgressStat('Remaining', '${dailyLessons.length - completedLessons}', const Color(0xFFFF9800)),
              _buildProgressStat('Streak', '$currentStreak days', const Color(0xFF8F3ED4)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF737A82),
          ),
        ),
      ],
    );
  }

  int _getCompletedLessonsCount() {
    return dailyLessons.where((lesson) => lesson['isCompleted']).length;
  }

  void _startLesson(Map<String, dynamic> lesson) {
    if (lesson['isCompleted']) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${lesson['title']} already completed today!'),
          backgroundColor: const Color(0xFF4CAF50),
        ),
      );
      return;
    }

    // Mark lesson as completed and update progress
    setState(() {
      lesson['isCompleted'] = true;
      lesson['progress'] = 1.0;
      lessonProgress++;
      
      // Update streak if all lessons are completed
      if (_getCompletedLessonsCount() == dailyLessons.length) {
        currentStreak++;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Starting ${lesson['title']}...'),
        backgroundColor: lesson['color'],
      ),
    );

    // Here you would navigate to the specific lesson type
    _navigateToLessonType(lesson['type']);
  }

  void _navigateToLessonType(String type) {
    // Navigate to specific lesson screens based on type
    switch (type) {
      case 'flashcards':
        // Navigator.push(context, MaterialPageRoute(builder: (context) => FlashcardsScreen()));
        break;
      case 'grammar':
        // Navigator.push(context, MaterialPageRoute(builder: (context) => GrammarScreen()));
        break;
      case 'roleplay':
        // Navigator.push(context, MaterialPageRoute(builder: (context) => RoleplayScreen()));
        break;
      case 'listening':
        // Navigator.push(context, MaterialPageRoute(builder: (context) => ListeningScreen()));
        break;
      case 'quiz':
        // Navigator.push(context, MaterialPageRoute(builder: (context) => QuizScreen()));
        break;
    }
  }

  void _startSpecialActivity() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Starting special roleplay with Cleopatra!'),
        backgroundColor: Color(0xFF9C27B0),
      ),
    );
    // Navigate to special activity screen
  }

  void _showStreakDetails() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.local_fire_department, color: Color(0xFFFF6B35)),
            const SizedBox(width: 8),
            Text(
              'Streak Details',
              style: GoogleFonts.inter(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStreakDetailItem('Current Streak', '$currentStreak days'),
            _buildStreakDetailItem('Longest Streak', '12 days'),
            _buildStreakDetailItem('This Week', '7/7 days'),
            _buildStreakDetailItem('This Month', '28/31 days'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F9FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.tips_and_updates, color: Color(0xFF0284C7)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Keep your streak alive by completing at least one lesson daily!',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF0284C7),
                      ),
                    ),
                  ),
                ],
              ),
            ),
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

  Widget _buildStreakDetailItem(String label, String value) {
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
            style: GoogleFonts.inter(
              color: const Color(0xFF8F3ED4),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
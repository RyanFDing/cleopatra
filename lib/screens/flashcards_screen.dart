import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  int currentIndex = 0;
  bool isFlipped = false;
  int knownCount = 0;
  int unknownCount = 0;
  int learningCount = 0;
  
  // Sample flashcard data
  final List<Flashcard> flashcards = [
    Flashcard(
      word: 'Beautiful', 
      pronunciation: "/'bju:tifəl/", 
      definition: 'Having beauty; very attractive or pleasing'
    ),
    Flashcard(
      word: 'Wonderful', 
      pronunciation: "/'wʌndəfəl/", 
      definition: 'Inspiring delight, pleasure, or admiration; extremely good'
    ),
    Flashcard(
      word: 'Amazing', 
      pronunciation: "/ə'meɪzɪŋ/", 
      definition: 'Causing great surprise or wonder; astonishing'
    ),
    Flashcard(
      word: 'Fantastic', 
      pronunciation: "/fæn'tæstɪk/", 
      definition: 'Extraordinarily good or attractive'
    ),
    Flashcard(
      word: 'Excellent', 
      pronunciation: "/'eksələnt/", 
      definition: 'Extremely good; outstanding'
    ),
  ];

  void nextCard() {
    if (currentIndex < flashcards.length - 1) {
      setState(() {
        currentIndex++;
        isFlipped = false;
      });
    }
  }

  void previousCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        isFlipped = false;
      });
    }
  }

  void markAsKnown() {
    setState(() {
      knownCount++;
      flashcards[currentIndex].status = CardStatus.known;
    });
    nextCard();
  }

  void markAsUnknown() {
    setState(() {
      unknownCount++;
      flashcards[currentIndex].status = CardStatus.unknown;
    });
    nextCard();
  }

  void flipCard() {
    setState(() {
      isFlipped = !isFlipped;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentCard = flashcards[currentIndex];
    final progress = (currentIndex + 1) / flashcards.length;
    final unseenCount = flashcards.where((card) => card.status == CardStatus.unseen).length;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FD),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              // Header Section
              Positioned(
                left: 38,
                top: 50,
                right: 38,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: Image.network(
                        'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F4f943bef5f592c06d555a4239ac55a03ed3cd2bfImage.png?alt=media&token=b0dd9a92-1f91-49ec-9e56-3bea726bbcb1',
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 19),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Flashcard Review',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF38414E),
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'Cleopatra Learning',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF676F7D),
                              fontSize: 21,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.network(
                        'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F9d7f67d701127d052ff2e1c993f31c8260fc1d90Image.png?alt=media&token=e35a02e1-69f2-4c14-9624-8682445c61a7',
                        width: 51,
                        height: 51,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),

              // Progress Section
              Positioned(
                left: 35,
                top: 169,
                right: 35,
                child: Container(
                  height: 116,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 3,
                        top: 3,
                        right: 3,
                        bottom: 3,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEFEFF),
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 29,
                        top: 31,
                        child: Text(
                          'Progress',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF575F6D),
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 29,
                        top: 30,
                        child: Text(
                          '${currentIndex + 1}/${flashcards.length}',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF5C6572),
                            fontSize: 24,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 25,
                        right: 25,
                        top: 71,
                        child: Container(
                          height: 19,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8E8E8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: progress,
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF6C5CE7),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Navigation Header
              Positioned(
                left: 0,
                top: 309,
                right: 0,
                child: Container(
                  height: 103,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 38,
                        top: 12,
                        child: GestureDetector(
                          onTap: previousCard,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(35),
                            child: Image.network(
                              'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F67378d87123e88e8230d1f8f16b9e6788be62f3bImage.png?alt=media&token=916d9ef1-99a1-4562-887b-684131383f52',
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.network(
                                  'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F4607d27810770fedbae01e2e60d4cb2114006735Image.png?alt=media&token=f101d79d-794a-4a3e-bcd4-ed7fa4c1ecb9',
                                  width: 24,
                                  height: 22,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'Vocabulary',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFF545C6B),
                                    fontSize: 21,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap card to flip',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF9296A4),
                                fontSize: 19,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 38,
                        top: 12,
                        child: GestureDetector(
                          onTap: nextCard,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(35),
                            child: Image.network(
                              'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F128084013fe2cb975a0cd3d225a9a8a41b000324Image.png?alt=media&token=4805530f-7ff8-44b2-810a-37cae4cc0578',
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Main Flashcard Section
              Positioned(
                left: 36,
                top: 428,
                right: 36,
                bottom: 180,
                child: Container(
                  child: Stack(
                    children: [
                      // Flashcard
                      Positioned(
                        left: 50,
                        top: 0,
                        right: 50,
                        child: GestureDetector(
                          onTap: flipCard,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: 413,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                // Background image
                                Positioned.fill(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(25),
                                    child: Image.network(
                                      'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F6b58b997ec3969ca9bb28d650873e205acbc0d45Background.png?alt=media&token=582fafe0-d79b-4656-b55c-38469b649902',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                // Card content
                                if (!isFlipped) ...[
                                  // Front of card - showing word and pronunciation
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    top: 100,
                                    child: Column(
                                      children: [
                                        Text(
                                          currentCard.word,
                                          style: GoogleFonts.inter(
                                            color: const Color(0xFF2B3442),
                                            fontSize: 46,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        Text(
                                          currentCard.pronunciation,
                                          style: GoogleFonts.inter(
                                            color: const Color(0xFF646D79),
                                            fontSize: 21,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Play button
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    top: 242,
                                    child: Center(
                                      child: GestureDetector(
                                        onTap: () {
                                          // TODO: Implement audio playback
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('Audio playback would start here')),
                                          );
                                        },
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(35),
                                          child: Image.network(
                                            'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2Fd96000b7dc27537276bdb11e160c0322a40038acImage.png?alt=media&token=d21caef5-dbd6-4d02-bb30-1c8849e1045a',
                                            width: 70,
                                            height: 70,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ] else ...[
                                  // Back of card - showing definition
                                  Positioned.fill(
                                    child: Container(
                                      padding: const EdgeInsets.all(40),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            currentCard.word,
                                            style: GoogleFonts.inter(
                                              color: const Color(0xFF2B3442),
                                              fontSize: 32,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 30),
                                          Text(
                                            currentCard.definition,
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: const Color(0xFF646D79),
                                              fontSize: 20,
                                              height: 1.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Action Buttons
              Positioned(
                left: 58,
                right: 58,
                bottom: 50,
                child: Row(
                  children: [
                    // Don't Know Button
                    Expanded(
                      child: GestureDetector(
                        onTap: markAsUnknown,
                        child: Container(
                          height: 97,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 5,
                                top: 5,
                                right: 5,
                                bottom: 5,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(23),
                                  child: Image.network(
                                    'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F336c84249ec0d8ac030af348d3378fda2275ea2cBackground.png?alt=media&token=3da4cb91-633c-4fef-9826-87dd13637766',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 45,
                                top: 34,
                                child: Image.network(
                                  'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2Fea84abbaba3ab586021f9acbeeec847f14b5bba4Image.png?alt=media&token=92954298-0755-4259-95db-c4a2e25e9f03',
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                left: 80,
                                right: 20,
                                top: 32,
                                child: Text(
                                  "Don't Know",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFFEF0F0),
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 17),
                    // I Know This Button
                    Expanded(
                      child: GestureDetector(
                        onTap: markAsKnown,
                        child: Container(
                          height: 97,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 5,
                                top: 5,
                                right: 5,
                                bottom: 5,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(23),
                                  child: Image.network(
                                    'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2Fce181f2d88d71bd04ca8fc87b1bb23c773cf5548Background.png?alt=media&token=7c3bd268-8296-4a7a-b101-395501becc0f',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 45,
                                top: 34,
                                child: Image.network(
                                  'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2Fbb4ea9ecba405e415cecf1589731753c10c96567Image.png?alt=media&token=91079928-a668-40f2-858d-a66c0478cf3f',
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                left: 80,
                                right: 20,
                                top: 32,
                                child: Text(
                                  'I Know This',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFE5F7F0),
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Statistics Section
              Positioned(
                left: 38,
                right: 38,
                bottom: 165,
                child: Container(
                  height: 134,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 2,
                        top: 2,
                        right: 2,
                        bottom: 2,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFEFF),
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Known
                      Positioned(
                        left: 83,
                        top: 35,
                        child: Column(
                          children: [
                            Text(
                              '$knownCount',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF26BD89),
                                fontSize: 38,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Known',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF7A818C),
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Learning
                      Positioned(
                        left: 269,
                        top: 40,
                        child: Column(
                          children: [
                            Image.network(
                              'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F942ef5b45cb0f9929b1863e8bec60848e410581aImage.png?alt=media&token=5572f71d-045b-44dc-90d1-b4bd887b3e45',
                              width: 23,
                              height: 29,
                              fit: BoxFit.cover,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Learning',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF7B828C),
                                fontSize: 19,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Unseen
                      Positioned(
                        left: 470,
                        top: 40,
                        child: Column(
                          children: [
                            Image.network(
                              'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F16623b6033fd9195921342266f819be6cc4e4198Image.png?alt=media&token=61571e75-4a39-4f40-b13a-7580b364103a',
                              width: 22,
                              height: 29,
                              fit: BoxFit.cover,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Unseen',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF79808B),
                                fontSize: 19,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Data models
class Flashcard {
  final String word;
  final String pronunciation;
  final String definition;
  CardStatus status;

  Flashcard({
    required this.word,
    required this.pronunciation,
    required this.definition,
    this.status = CardStatus.unseen,
  });
}

enum CardStatus {
  unseen,
  known,
  unknown,
  learning,
}
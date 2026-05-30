import 'package:flutter/material.dart';
import 'package:application_belajar/widgets/mascot_painter.dart';
import 'package:application_belajar/widgets/sparkle_painter.dart';
import 'package:application_belajar/widgets/coin_widget.dart';

// ═══════════════════════════════════════════════════════════════════════════
// PAGE 1 ILLUSTRATION: Mascot with sparkles
// ═══════════════════════════════════════════════════════════════════════════

class WelcomeIllustration extends StatefulWidget {
  const WelcomeIllustration({super.key});

  @override
  State<WelcomeIllustration> createState() => _WelcomeIllustrationState();
}

class _WelcomeIllustrationState extends State<WelcomeIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _sparkleController;

  @override
  void initState() {
    super.initState();
    _sparkleController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _sparkleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Sparkles background
          AnimatedBuilder(
            animation: _sparkleController,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(320, 300),
                painter: SparklePainter(
                  animationValue: _sparkleController.value,
                ),
              );
            },
          ),
          // Mascot character
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(scale: value, child: child);
            },
            child: SizedBox(
              width: 200,
              height: 220,
              child: CustomPaint(painter: MascotPainter()),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// PAGE 2 ILLUSTRATION: Task cards with coins + small mascot
// ═══════════════════════════════════════════════════════════════════════════

class TaskCoinsIllustration extends StatefulWidget {
  const TaskCoinsIllustration({super.key});

  @override
  State<TaskCoinsIllustration> createState() => _TaskCoinsIllustrationState();
}

class _TaskCoinsIllustrationState extends State<TaskCoinsIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: AnimatedBuilder(
        animation: _floatController,
        builder: (context, child) {
          final floatOffset = _floatController.value * 6;
          return Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // ── Task Cards (stacked, slightly offset) ──
              Positioned(
                top: 10 + floatOffset,
                right: 20,
                child: _buildTaskCard(
                  icon: Icons.book_outlined,
                  iconColor: const Color(0xFF7C3AED),
                  title: 'Tugas',
                  subtitle: 'Catat Materi',
                  width: 220,
                ),
              ),
              Positioned(
                top: 85 + floatOffset * 0.7,
                right: 40,
                child: _buildTaskCard(
                  icon: Icons.wb_sunny_outlined,
                  iconColor: const Color(0xFF7C3AED),
                  title: 'Harian',
                  subtitle: 'Jemur',
                  width: 200,
                ),
              ),
              Positioned(
                top: 155 + floatOffset * 0.4,
                right: 60,
                child: _buildTaskCard(
                  icon: Icons.shopping_bag_outlined,
                  iconColor: const Color(0xFF7C3AED),
                  title: 'Kebutuhan',
                  subtitle: 'Belanja',
                  width: 180,
                  showDots: true,
                ),
              ),

              // ── Floating Coins ──
              Positioned(
                top: 5 - floatOffset * 0.5,
                right: 30,
                child: Transform.translate(
                  offset: Offset(0, -floatOffset * 0.8),
                  child: const CoinWidget(size: 30),
                ),
              ),
              Positioned(
                top: 80 - floatOffset * 0.3,
                right: 15,
                child: Transform.translate(
                  offset: Offset(0, -floatOffset * 0.5),
                  child: const CoinWidget(size: 24),
                ),
              ),
              Positioned(
                top: 140,
                right: 25,
                child: Transform.translate(
                  offset: Offset(0, -floatOffset * 0.6),
                  child: const CoinWidget(size: 20),
                ),
              ),

              // ── Mascot (small, on the left) ──
              Positioned(
                bottom: 20,
                left: 10,
                child: Transform.translate(
                  offset: Offset(0, -floatOffset * 0.4),
                  child: SizedBox(
                    width: 120,
                    height: 140,
                    child: CustomPaint(painter: MascotPainter()),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTaskCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required double width,
    bool showDots = true,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8D5FF), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C3AED).withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          if (showDots)
            const Icon(Icons.more_horiz, color: Color(0xFF9CA3AF), size: 20),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// PAGE 3 ILLUSTRATION: Puzzle Progress + grid + mascot
// ═══════════════════════════════════════════════════════════════════════════

class PuzzleIllustration extends StatefulWidget {
  const PuzzleIllustration({super.key});

  @override
  State<PuzzleIllustration> createState() => _PuzzleIllustrationState();
}

class _PuzzleIllustrationState extends State<PuzzleIllustration>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          final pulse = _pulseController.value;
          return Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // ── Puzzle Progress Card ──
              Positioned(
                top: 0,
                left: 20,
                right: 20,
                child: _buildPuzzleProgressCard(),
              ),

              // ── Puzzle Grid ──
              Positioned(
                top: 80,
                left: 30,
                child: Transform.translate(
                  offset: Offset(0, pulse * 3),
                  child: _buildPuzzleGrid(),
                ),
              ),

              // ── Mascot (right side) ──
              Positioned(
                bottom: 10,
                right: 10,
                child: Transform.translate(
                  offset: Offset(0, -pulse * 4),
                  child: SizedBox(
                    width: 110,
                    height: 130,
                    child: CustomPaint(painter: MascotPainter()),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPuzzleProgressCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8D5FF)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C3AED).withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF7C3AED), Color(0xFFC4B5FD)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.extension, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Puzzle Progress',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Complete tasks and get puzzle pieces!',
                  style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPuzzleGrid() {
    // Use the actual puzzle image matching the Puzzle Collection & Home screen
    // Empty cell colors matching PuzzleWidget style
    const cellColors = [
      Color(0xFFF0EADB), // cream
      Color(0xFFE5DDF5), // lavender
      Color(0xFFF0EADB), // cream
      Color(0xFFE5DDF5), // lavender
      Color(0xFFF0EADB), // cream
      Color(0xFFE5DDF5), // lavender
    ];

    return Container(
      width: 180,
      height: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFEDEDED),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            // Actual puzzle image background (same as Puzzle Collection)
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Image.asset(
                'assets/images/puzzle_1.png',
                fit: BoxFit.cover,
              ),
            ),
            // Grid overlay showing partially completed puzzle (5/6 revealed)
            Column(
              children: [
                Expanded(
                  child: Row(
                    children: List.generate(3, (i) => _buildGridCell(i, 5, cellColors)),
                  ),
                ),
                Expanded(
                  child: Row(
                    children: List.generate(3, (i) => _buildGridCell(i + 3, 5, cellColors)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridCell(int index, int completedPieces, List<Color> cellColors) {
    final isCompleted = index < completedPieces;
    final color = isCompleted
        ? Colors.transparent
        : cellColors[index % cellColors.length];

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: color,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.7),
            width: 0.5,
          ),
        ),
        child: !isCompleted
            ? Center(
                child: Icon(
                  Icons.extension,
                  color: const Color(0xFF7C3AED).withValues(alpha: 0.3),
                  size: 20,
                ),
              )
            : null,
      ),
    );
  }
}

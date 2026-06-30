import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:colormatch/controllers/game_controller.dart';
import 'package:colormatch/utils/constants.dart';
import 'package:colormatch/widgets/game_header.dart';
import 'package:colormatch/widgets/game_play_ui.dart';
import 'package:colormatch/widgets/game_over_display.dart';
import 'package:colormatch/widgets/game_info_dialogs.dart';
import 'package:colormatch/widgets/pause_menu.dart';
import 'package:colormatch/widgets/game_menu.dart';
import 'package:colormatch/widgets/starfield_painter.dart';
import 'package:colormatch/widgets/particle_widget.dart';
import 'package:colormatch/screens/about_us_screen.dart';
import 'package:colormatch/screens/contact_us_screen.dart';
import 'package:colormatch/screens/how_to_play_screen.dart';
import 'package:colormatch/screens/privacy_policy_screen.dart';
import 'package:colormatch/screens/daily_challenge_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late final GameController _controller;
  late AnimationController _pulseController;
  late AnimationController _bounceController;
  late AnimationController _colorTransitionController;
  late AnimationController _particleController;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  String _lastDisplayText = '';

  @override
  void initState() {
    super.initState();
    _controller = GameController()..init();
    _controller.onAchievementUnlocked = _showAchievementDialog;
    _controller.onWrongAnswer = () => _shakeController.forward(from: 0);
    _controller.addListener(_onControllerChanged);
    _pulseController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _bounceController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _colorTransitionController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _particleController = AnimationController(vsync: this, duration: const Duration(milliseconds: 50));
    _particleController.addListener(() => _controller.updateParticles());
    _shakeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _shakeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 10.0, end: -8.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -8.0, end: 5.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 5.0, end: -3.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -3.0, end: 0.0), weight: 1),
    ]).animate(_shakeController);
  }

  void _onControllerChanged() {
    if (!mounted) return;
    setState(() {});
    if (_controller.displayText != _lastDisplayText) {
      _lastDisplayText = _controller.displayText;
      _colorTransitionController.forward(from: 0);
    }
    if (_controller.particles.isNotEmpty && !_particleController.isAnimating) {
      _particleController.forward(from: 0);
    }
    if (_controller.particles.isEmpty && _particleController.isAnimating) {
      _particleController.stop();
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    _pulseController.dispose();
    _bounceController.dispose();
    _colorTransitionController.dispose();
    _particleController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  void _showAchievementDialog() {
    final a = _controller.achievements[_controller.unlockedAchievements.last];
    if (a == null) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        Icon(a.icon, color: Colors.amber),
        const SizedBox(width: 12),
        Expanded(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Achievement Unlocked!', style: TextStyle(fontWeight: FontWeight.bold)),
          Text(a.name),
        ])),
      ]),
      backgroundColor: const Color(0xFF1A1A2E),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 3),
    ));
  }

  void _showPauseDialog() {
    HapticFeedback.lightImpact();
    _controller.setPaused(true);
    showPauseMenu(
      context,
      onResume: () => _controller.setPaused(false),
      onRestart: () {
        _controller.setPaused(false);
        _controller.endGame(playHaptic: false);
        _controller.startGame(
          mode: _controller.currentMode,
          difficulty: _controller.currentDifficulty,
        );
      },
      onMainMenu: () {
        _controller.setPaused(false);
        _controller.returnToMainMenu();
      },
    );
  }

  void _showMenu() {
    HapticFeedback.lightImpact();
    showGameMenu(context,
      onAchievementsTap: _showAchievements,
      onStatisticsTap: _showStatistics,
      onHowToPlayTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HowToPlayScreen())),
      onAboutUsTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutUsScreen())),
      onPrivacyPolicyTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())),
      onContactUsTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactUsScreen())),
    );
  }

  void _showAchievements() {
    showDialog(
      context: context,
      builder: (_) => AchievementsDialog(
        achievements: _controller.achievements,
        unlockedAchievements: _controller.unlockedAchievements,
      ),
    );
  }

  void _showStatistics() {
    showDialog(
      context: context,
      builder: (_) => StatisticsDialog(
        highScore: _controller.highScore,
        highScoreTimeAttack: _controller.highScoreTimeAttack,
        highScoreChallenge: _controller.highScoreChallenge,
        totalGames: _controller.totalGames,
        totalMatches: _controller.totalMatches,
        maxCombo: _controller.maxCombo,
      ),
    );
  }

  void _openDailyChallenge() async {
    _controller.validateStreak();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DailyChallengeScreen(
        streakCount: _controller.streakCount,
      )),
    );
    if (result == true) {
      _controller.startGame(mode: GameMode.challenge, difficulty: Difficulty.hard, dailyChallenge: true);
    }
  }

  void _startGame(GameMode mode, Difficulty difficulty) {
    _controller.startGame(mode: mode, difficulty: difficulty);
  }

  void _restartGame() {
    _controller.startGame(mode: _controller.currentMode, difficulty: _controller.currentDifficulty);
  }

  void _goToMainMenu() => _controller.returnToMainMenu();

  bool _isNewHighScore() {
    if (_controller.score <= 0) return false;
    if (_controller.currentMode == GameMode.classic) return _controller.score == _controller.highScore;
    if (_controller.currentMode == GameMode.timeAttack) return _controller.score == _controller.highScoreTimeAttack;
    return _controller.score == _controller.highScoreChallenge;
  }

  int _getHighScore() {
    if (_controller.currentMode == GameMode.classic) return _controller.highScore;
    if (_controller.currentMode == GameMode.timeAttack) return _controller.highScoreTimeAttack;
    return _controller.highScoreChallenge;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [Color(0xFF0F0F23), Color(0xFF1A1A2E), Color(0xFF16213E)],
      )),
      child: Stack(children: [
        Positioned.fill(child: CustomPaint(painter: StarfieldPainter())),
        SafeArea(child: Column(children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              _controller.gameOver ? 0 : 16,
              _controller.gameOver ? 0 : 12,
              _controller.gameOver ? 0 : 16,
              0,
            ),
            child: Row(children: [
              if (!_controller.gameOver)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.white.withValues(alpha: 0.2), Colors.white.withValues(alpha: 0.1)],
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: IconButton(
                    onPressed: _controller.isPlaying ? _showPauseDialog : _showMenu,
                    icon: Icon(
                      _controller.isPlaying ? Icons.pause_rounded : Icons.menu_rounded,
                      color: Colors.white, size: 26,
                    ),
                  ),
                ),
              if (_controller.isPlaying)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8, right: 12),
                    child: GameHeader(
                      currentMode: _controller.currentMode,
                      score: _controller.score,
                      timeLeft: _controller.timeLeft,
                      timerWarning: _controller.timerWarning,
                      lives: _controller.lives,
                      highScore: _controller.highScore,
                      highScoreTimeAttack: _controller.highScoreTimeAttack,
                      highScoreChallenge: _controller.highScoreChallenge,
                    ),
                  ),
                )
              else if (!_controller.gameOver)
                const Spacer(),
              if (!_controller.isPlaying && !_controller.gameOver)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.amber.withValues(alpha: 0.25), Colors.orange.withValues(alpha: 0.15)],
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: IconButton(
                    onPressed: _openDailyChallenge,
                    icon: const Icon(Icons.emoji_events_rounded, color: Color(0xFFFFD740), size: 26),
                  ),
                ),
            ]),
          ),
          if (_controller.isPlaying)
            Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 4),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
                child: _controller.currentCombo >= 2
                  ? Container(
                      key: const ValueKey('combo'),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.orange.withValues(alpha: 0.3),
                            Colors.deepOrange.withValues(alpha: 0.15),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.local_fire_department, color: Colors.orange, size: 22),
                          const SizedBox(width: 8),
                          Text(
                            '${_controller.currentCombo}x',
                            style: const TextStyle(
                              color: Colors.orange,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(key: ValueKey('no_combo')),
              ),
            ),
          Expanded(child: Center(child: SingleChildScrollView(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(alignment: Alignment.center, children: [
                AnimatedBuilder(
                  animation: _shakeAnimation,
                  builder: (_, child) => Transform.translate(offset: Offset(_shakeAnimation.value, 0), child: child),
                  child: _buildGameContent(),
                ),
                ..._controller.particles.map((p) => Positioned(left: p.x, top: p.y, child: ParticleWidget(particle: p))),
              ]),
              const SizedBox(height: 40),
              if (_controller.isPlaying && !_controller.gameOver)
                OptionsGrid(
                  options: _controller.options,
                  optionsIcons: _controller.optionsIcons,
                  optionColors: _controller.optionColors,
                  onAnswer: (i) { HapticFeedback.lightImpact(); _controller.checkAnswer(i); _bounceController.forward(from: 0); },
                  pulseController: _pulseController,
                ),
            ],
          )))),
        ])),
      ]),
    ),
  );

  Widget _buildGameContent() {
    if (!_controller.isPlaying && !_controller.gameOver) {
      return ColorMatchIntroScreen(pulseController: _pulseController, onStartGame: _startGame);
    }
    if (_controller.gameOver) {
      return GameOverDisplay(
        currentMode: _controller.currentMode, score: _controller.score,
        challengeTarget: _controller.challengeTarget,
        isNewHighScore: _isNewHighScore(), highScore: _getHighScore(),
        onPlayAgain: _restartGame, onMainMenu: _goToMainMenu,
      );
    }
    return GameColorDisplay(
      displayColor: _controller.displayColor, displayText: _controller.displayText,
      displayIcon: _controller.displayIcon,
      colorTransitionController: _colorTransitionController, bounceController: _bounceController,
    );
  }
}

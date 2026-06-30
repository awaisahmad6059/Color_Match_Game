import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:colormatch/utils/constants.dart';
import 'package:colormatch/utils/storage_service.dart';
import 'package:colormatch/utils/game_utils.dart';
import 'package:colormatch/models/models.dart';

class GameController extends ChangeNotifier {
  final Random _random = Random();
  Timer? _timer;
  bool _disposed = false;
  int _correctAnswersInRound = 0;

  final List<Particle> particles = [];
  Color previousColor = Colors.black;
  Color displayColor = Colors.black;
  String displayText = '';
  List<String> options = [];
  int score = 0;
  int highScore = 0;
  int highScoreTimeAttack = 0;
  int highScoreChallenge = 0;
  int lives = 3;
  bool gameOver = false;
  int correctIndex = 0;
  int timeLeft = 30;
  bool isPlaying = false;
  bool isPaused = false;
  int totalMatches = 0;
  int totalGames = 0;
  int maxCombo = 0;
  int currentCombo = 0;
  int lastAnswerTime = 0;
  GameMode currentMode = GameMode.classic;
  Difficulty currentDifficulty = Difficulty.medium;
  int challengeTarget = 0;
  bool timerWarning = false;
  int streakCount = 0;
  String lastPlayedDate = '';
  bool isDailyChallenge = false;
  IconData? displayIcon;
  List<IconData?> optionsIcons = [];
  List<Color?> optionColors = [];

  bool isDistractionMode = false;
  int distractionThreshold = 5;

  final Set<String> unlockedAchievements = {};
  final Map<String, Achievement> achievements = {
    'first_win': Achievement('First Win', 'Win your first game', Icons.star, 1),
    'score_100': Achievement('Century', 'Score 100 points in Classic', Icons.emoji_events, 2),
    'score_200': Achievement('High Scorer', 'Score 200 points in Classic', Icons.workspace_premium, 3),
    'combo_5': Achievement('Combo King', 'Get 5 consecutive matches', Icons.local_fire_department, 4),
    'combo_10': Achievement('Unstoppable', 'Get 10 consecutive matches', Icons.whatshot, 5),
    'time_attack_master': Achievement('Speed Demon', 'Score 50 in Time Attack', Icons.timer, 6),
    'challenge_master': Achievement('Challenger', 'Complete Challenge mode', Icons.military_tech, 7),
    'total_50': Achievement('Dedicated', 'Play 50 games', Icons.games, 8),
    'perfect_game': Achievement('Perfection', 'Win without losing lives in Classic', Icons.diamond, 9),
  };

  VoidCallback? onAchievementUnlocked;
  VoidCallback? onWrongAnswer;

  void init() {
    loadProgress();
    generateRound();
  }

  void loadProgress() {
    highScore = StorageService.getInt('highScore', 0);
    highScoreTimeAttack = StorageService.getInt('highScoreTimeAttack', 0);
    highScoreChallenge = StorageService.getInt('highScoreChallenge', 0);
    totalMatches = StorageService.getInt('totalMatches', 0);
    totalGames = StorageService.getInt('totalGames', 0);
    maxCombo = StorageService.getInt('maxCombo', 0);
    currentDifficulty =
        Difficulty.values[StorageService.getInt('difficulty', 1)];
    unlockedAchievements.addAll(StorageService.getStringList('achievements'));
    loadStreak();
  }

  void loadStreak() {
    streakCount = StorageService.getInt('streakCount', 0);
    lastPlayedDate = StorageService.getString('lastPlayedDate', '');
  }

  void validateStreak() {
    if (lastPlayedDate.isEmpty) return;
    final today = DateTime.now();
    final todayStr = _dateString(today);
    if (lastPlayedDate == todayStr) return;
    final lastDate = DateTime.parse(lastPlayedDate);
    final diff = today.difference(lastDate).inDays;
    if (diff > 1) {
      streakCount = 0;
      saveStreak();
    }
  }

  Future<void> saveStreak() async {
    await StorageService.setInt('streakCount', streakCount);
    await StorageService.setString('lastPlayedDate', lastPlayedDate);
  }

  void incrementStreak() {
    streakCount++;
    lastPlayedDate = _dateString(DateTime.now());
    saveStreak();
  }

  String _dateString(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> saveProgress() async {
    await StorageService.setInt('highScore', highScore);
    await StorageService.setInt('highScoreTimeAttack', highScoreTimeAttack);
    await StorageService.setInt('highScoreChallenge', highScoreChallenge);
    await StorageService.setInt('totalMatches', totalMatches);
    await StorageService.setInt('totalGames', totalGames);
    await StorageService.setInt('maxCombo', maxCombo);
    await StorageService.setInt('difficulty', currentDifficulty.index);
    await StorageService.setStringList(
      'achievements',
      unlockedAchievements.toList(),
    );
  }

  void generateRound() {
    if (isDailyChallenge) {
      _generateFruitRound();
    } else {
      _generateColorRound();
    }
  }

  void _generateColorRound() {
    final colorNames = GameConstants.difficultyColors[currentDifficulty]!;
    final colorValues =
        colorNames.map((n) => GameConstants.colorMap[n]!).toList();
    previousColor = displayColor;
    final idx = _random.nextInt(colorNames.length);
    displayText = colorNames[idx];
    displayColor = colorValues[idx];
    displayIcon = null;
    final shuffled = List<String>.from(colorNames)..shuffle();
    final wrong =
        shuffled.where((n) => n != displayText).take(colorNames.length - 1).toList();
    options = [...wrong, displayText]..shuffle();
    optionsIcons = List.generate(options.length, (_) => null);
    if (isDistractionMode) {
      final allColors = GameConstants.colorMap.values.toList();
      optionColors = options.map((opt) {
        final wrongColors = allColors.where((c) => c != GameConstants.colorMap[opt]).toList();
        return wrongColors[_random.nextInt(wrongColors.length)];
      }).toList();
    } else {
      optionColors = List.generate(options.length, (_) => null);
    }
    correctIndex = options.indexOf(displayText);
    lastAnswerTime = DateTime.now().millisecondsSinceEpoch;
  }

  void _generateFruitRound() {
    previousColor = displayColor;
    final idx = _random.nextInt(kFruits.length);
    final fruit = kFruits[idx];
    displayText = fruit.name;
    displayIcon = fruit.icon;
    displayColor = fruit.color;
    final shuffled = List<FruitEntry>.from(kFruits)..shuffle();
    options = shuffled.map((f) => f.name).toList();
    optionsIcons = shuffled.map((f) => f.icon).toList();
    if (isDistractionMode) {
      final allColors = GameConstants.colorMap.values.toList();
      optionColors = options.map((opt) {
        final wrongColors = allColors.where((c) => c != GameConstants.colorMap[opt]).toList();
        return wrongColors[_random.nextInt(wrongColors.length)];
      }).toList();
    } else {
      optionColors = List.generate(options.length, (_) => null);
    }
    correctIndex = options.indexOf(fruit.name);
    lastAnswerTime = DateTime.now().millisecondsSinceEpoch;
  }

  void startGame({GameMode mode = GameMode.classic, Difficulty? difficulty, bool dailyChallenge = false}) {
    _timer?.cancel();
    currentMode = mode;
    if (difficulty != null) currentDifficulty = difficulty;
    isDailyChallenge = dailyChallenge;
    score = 0;
    lives = currentMode == GameMode.classic ? 3 : 999;
    gameOver = false;
    isPlaying = true;
    isPaused = false;
    currentCombo = 0;
    timerWarning = false;
    _correctAnswersInRound = 0;
    isDistractionMode = false;
    if (isDailyChallenge) {
      distractionThreshold = 3;
    } else {
      distractionThreshold = switch (currentDifficulty) {
        Difficulty.easy => 5,
        Difficulty.medium => 3,
        Difficulty.hard => 2,
      };
    }
    if (isDailyChallenge) {
      timeLeft = 30;
      challengeTarget = 15;
    } else if (mode == GameMode.classic) {
      timeLeft = 30;
    } else if (mode == GameMode.timeAttack) {
      timeLeft = 60;
    } else {
      challengeTarget = 20 + _random.nextInt(21);
      timeLeft = 45 + _random.nextInt(16);
    }
    particles.clear();
    generateRound();
    _startTimer();
    notifyListeners();
  }

  void returnToMainMenu() {
    _timer?.cancel();
    gameOver = false;
    isPlaying = false;
    score = 0;
    lives = 3;
    timerWarning = false;
    particles.clear();
    notifyListeners();
  }

  void checkAnswer(int index) {
    if (gameOver || !isPlaying || isPaused) return;
    final timeTaken =
        (DateTime.now().millisecondsSinceEpoch - lastAnswerTime) ~/ 1000;
    if (index == correctIndex) {
      _correctAnswersInRound++;
      if (!isDistractionMode && _correctAnswersInRound >= distractionThreshold) {
        isDistractionMode = true;
      }
      currentCombo++;
      if (currentCombo > maxCombo) maxCombo = currentCombo;
      totalMatches++;
      int points = 10;
      if (timeTaken <= 2) { points += 5; }
      else if (timeTaken <= 4) { points += 3; }
      if (currentCombo >= 3) points += (currentCombo - 2) * 2;
      if (currentCombo >= 5) points *= 2;
      score += points;
      HapticFeedback.lightImpact();
      spawnParticles();
      generateRound();
    } else {
      currentCombo = 0;
      lives--;
      HapticFeedback.heavyImpact();
      onWrongAnswer?.call();
      if (lives <= 0 || currentMode == GameMode.timeAttack) {
        endGame();
        notifyListeners();
        return;
      }
      generateRound();
    }
    notifyListeners();
  }

  void spawnParticles() {
    for (int i = 0; i < 12; i++) {
      particles.add(Particle(
        x: 0,
        y: 0,
        vx: (_random.nextDouble() - 0.5) * 10,
        vy: (_random.nextDouble() - 0.5) * 10 - 5,
        color: displayColor,
        life: 1.0,
      ));
    }
  }

  void updateParticles() {
    for (var p in particles) {
      p.x += p.vx;
      p.y += p.vy;
      p.vy += 0.5;
      p.life -= 0.03;
    }
    particles.removeWhere((p) => p.life <= 0);
    notifyListeners();
  }

  void endGame({bool playHaptic = true}) {
    _timer?.cancel();
    if (playHaptic) HapticFeedback.heavyImpact();
    totalGames++;
    gameOver = true;
    isPlaying = false;
    timerWarning = false;
    if (currentMode == GameMode.classic) {
      if (score > highScore) highScore = score;
    } else if (currentMode == GameMode.timeAttack) {
      if (score > highScoreTimeAttack) highScoreTimeAttack = score;
    } else {
      if (score > highScoreChallenge) highScoreChallenge = score;
    }
    if (isDailyChallenge && score >= challengeTarget) {
      incrementStreak();
    }
    isDailyChallenge = false;
    checkAchievements();
    saveProgress();
    notifyListeners();
  }

  void checkAchievements() {
    final toUnlock = <String>[];
    if (totalGames >= 1 && !unlockedAchievements.contains('first_win')) {
      toUnlock.add('first_win');
    }
    if (currentMode == GameMode.classic &&
        score >= 100 &&
        !unlockedAchievements.contains('score_100')) {
      toUnlock.add('score_100');
    }
    if (currentMode == GameMode.classic &&
        score >= 200 &&
        !unlockedAchievements.contains('score_200')) {
      toUnlock.add('score_200');
    }
    if (currentCombo >= 5 && !unlockedAchievements.contains('combo_5')) {
      toUnlock.add('combo_5');
    }
    if (currentCombo >= 10 && !unlockedAchievements.contains('combo_10')) {
      toUnlock.add('combo_10');
    }
    if (currentMode == GameMode.timeAttack &&
        score >= 50 &&
        !unlockedAchievements.contains('time_attack_master')) {
      toUnlock.add('time_attack_master');
    }
    if (currentMode == GameMode.challenge &&
        score >= challengeTarget &&
        !unlockedAchievements.contains('challenge_master')) {
      toUnlock.add('challenge_master');
    }
    if (totalGames >= 50 && !unlockedAchievements.contains('total_50')) {
      toUnlock.add('total_50');
    }
    if (currentMode == GameMode.classic &&
        lives > 0 &&
        score > 0 &&
        !unlockedAchievements.contains('perfect_game')) {
      toUnlock.add('perfect_game');
    }
    for (var a in toUnlock) {
      unlockedAchievements.add(a);
      onAchievementUnlocked?.call();
    }
  }

  int _timerDelayMs() => (1000 - (score ~/ 500) * 100).clamp(300, 1000);

  void _startTimer() {
    _scheduleTick();
  }

  void _scheduleTick() {
    if (_disposed || gameOver || !isPlaying) return;
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: _timerDelayMs()), () {
      if (_disposed || gameOver || !isPlaying) return;
      if (!isPaused) {
        timeLeft--;
        if (timeLeft <= 5 && timeLeft > 0) timerWarning = true;
        notifyListeners();
        if (timeLeft <= 0) { endGame(); return; }
      }
      _scheduleTick();
    });
  }

  void setPaused(bool value) {
    isPaused = value;
    notifyListeners();
  }

  void cancelTimer() => _timer?.cancel();

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}

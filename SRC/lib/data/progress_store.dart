import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressStore extends ChangeNotifier {
  ProgressStore._(this._preferences) {
    _hasEntered = _preferences.getBool('hasEntered') ?? false;
    _displayName = _preferences.getString('displayName') ?? 'Learner';
    _completedQuizIds =
        _preferences.getStringList('completedQuizIds')?.toSet() ?? <String>{};
    _savedScenarioIds =
        _preferences.getStringList('savedScenarioIds')?.toSet() ?? <String>{};
    _assessmentCount = _preferences.getInt('assessmentCount') ?? 0;
    _latestQuizScore = _preferences.getInt('latestQuizScore') ?? 0;
    _notificationsEnabled =
        _preferences.getBool('notificationsEnabled') ?? true;
    _latestAssessment = _decodeAssessment(
      _preferences.getString('latestAssessment'),
    );
  }

  final SharedPreferences _preferences;

  late bool _hasEntered;
  late String _displayName;
  late Set<String> _completedQuizIds;
  late Set<String> _savedScenarioIds;
  late int _assessmentCount;
  late int _latestQuizScore;
  late bool _notificationsEnabled;
  late Map<String, int> _latestAssessment;

  static Future<ProgressStore> load() async =>
      ProgressStore._(await SharedPreferences.getInstance());

  bool get hasEntered => _hasEntered;
  String get displayName => _displayName;
  Set<String> get completedQuizIds => Set.unmodifiable(_completedQuizIds);
  Set<String> get savedScenarioIds => Set.unmodifiable(_savedScenarioIds);
  int get completedQuizCount => _completedQuizIds.length;
  int get assessmentCount => _assessmentCount;
  int get latestQuizScore => _latestQuizScore;
  bool get notificationsEnabled => _notificationsEnabled;
  Map<String, int> get latestAssessment => Map.unmodifiable(_latestAssessment);

  Future<void> markEntered() async {
    await _write(
      _preferences.setBool('hasEntered', true),
      'save welcome status',
    );
    _hasEntered = true;
    notifyListeners();
  }

  Future<void> updateDisplayName(String value) async {
    final name = value.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(value, 'value', 'Name cannot be empty.');
    }
    await _write(
      _preferences.setString('displayName', name),
      'save profile name',
    );
    _displayName = name;
    notifyListeners();
  }

  Future<void> toggleSavedScenario(String scenarioId) async {
    final updated = Set<String>.of(_savedScenarioIds);
    if (!updated.add(scenarioId)) updated.remove(scenarioId);
    await _write(
      _preferences.setStringList('savedScenarioIds', updated.toList()),
      'save bookmarked scenarios',
    );
    _savedScenarioIds = updated;
    notifyListeners();
  }

  Future<void> completeQuiz({
    required String quizId,
    required int score,
  }) async {
    final updatedIds = Set<String>.of(_completedQuizIds)..add(quizId);
    await _write(
      _preferences.setStringList('completedQuizIds', updatedIds.toList()),
      'save quiz progress',
    );
    await _write(
      _preferences.setInt('latestQuizScore', score),
      'save latest quiz score',
    );
    _completedQuizIds = updatedIds;
    _latestQuizScore = score;
    notifyListeners();
  }

  Future<void> completeAssessment(Map<String, int> answers) async {
    final encoded = jsonEncode(answers);
    await _write(
      _preferences.setString('latestAssessment', encoded),
      'save self-assessment',
    );
    await _write(
      _preferences.setInt('assessmentCount', _assessmentCount + 1),
      'save assessment progress',
    );
    _latestAssessment = Map.of(answers);
    _assessmentCount++;
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool value) async {
    await _write(
      _preferences.setBool('notificationsEnabled', value),
      'save notification preference',
    );
    _notificationsEnabled = value;
    notifyListeners();
  }

  static Map<String, int> _decodeAssessment(String? encoded) {
    if (encoded == null) return <String, int>{};
    final decoded = jsonDecode(encoded);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Saved assessment data is invalid.');
    }
    return decoded.map((key, value) {
      if (value is! int) {
        throw const FormatException('Saved assessment answer is invalid.');
      }
      return MapEntry(key, value);
    });
  }

  static Future<void> _write(Future<bool> write, String operation) async {
    if (!await write) {
      throw StateError('Unable to $operation.');
    }
  }
}

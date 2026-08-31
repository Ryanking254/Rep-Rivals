import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class UserService extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoggedIn = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;

  // Mock login for demo
  void login(String username) {
    _currentUser = UserModel(
      id: 'user_001',
      username: username.isEmpty ? 'VoidPusher' : username,
      elo: 1847,
      rank: 'Titan',
      wins: 128,
      losses: 63,
      bestStreak: 9,
      highestReps: 48,
      totalMatches: 191,
    );
    _isLoggedIn = true;
    notifyListeners();
  }

  void loginAsGuest() {
    login('GuestWarrior');
  }

  void logout() {
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateElo(int newElo) {
    if (_currentUser == null) return;
    final newRank = UserModel.getRankFromElo(newElo);
    _currentUser = _currentUser!.copyWith(
      elo: newElo,
      rank: newRank,
    );
    notifyListeners();
  }
}

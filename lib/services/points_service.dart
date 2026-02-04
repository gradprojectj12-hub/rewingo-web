import 'package:shared_preferences/shared_preferences.dart';

class PointsService {
  static const String _pointsKey = 'wingo_points';

  Future<int> getPoints() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_pointsKey) ?? 120; // Default 120 points
  }

  Future<bool> deductPoints(int amount) async {
    final currentPoints = await getPoints();
    if (currentPoints < amount) {
      return false;
    }
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_pointsKey, currentPoints - amount);
    return true;
  }

  Future<void> addPoints(int amount) async {
    final currentPoints = await getPoints();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_pointsKey, currentPoints + amount);
  }

  Future<void> setPoints(int amount) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_pointsKey, amount);
  }
}

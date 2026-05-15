import 'package:flutter/material.dart';
import '../services/todo_api.dart';

class UserStore {
  UserStore._();

  static final UserStore instance = UserStore._();

  final ValueNotifier<String?> name = ValueNotifier<String?>(null);
  final ValueNotifier<bool> loading = ValueNotifier<bool>(false);
  bool _requested = false;

  Future<void> refresh() async {
    if (loading.value) return;
    loading.value = true;
    _requested = true;
    try {
      final data = await TodoApi.instance.getUserData();
      final value =
          data['username'] ?? data['name'] ?? data['email'] ?? data['user'];
      if (value is String && value.trim().isNotEmpty) {
        name.value = value.trim();
      }
    } catch (_) {
      // keep existing name
    } finally {
      loading.value = false;
    }
  }

  void ensureLoaded() {
    if (_requested) return;
    refresh();
  }

  void clear() {
    name.value = null;
    _requested = false;
  }
}

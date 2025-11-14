import 'dart:async';

import 'package:provider_architectrue/core/models/user.dart';
import 'package:provider_architectrue/core/services/api.dart';
import 'package:provider_architectrue/locator.dart';

class AuthenticationService {
  final Api _api = locator<Api>();

  StreamController<User> userStreamController = StreamController<User>();
  Future<bool> login(int userId) async {
    var fetchedUser = await _api.getUserProfile(userId);
    var hasUser = fetchedUser != null;
    if (hasUser) {
      userStreamController.add(fetchedUser);
    }
    return hasUser;
  }
}

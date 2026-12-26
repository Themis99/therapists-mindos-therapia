import 'package:rxdart/rxdart.dart';

import 'custom_auth_manager.dart';

class TherapistsMindOsTherapiaAuthUser {
  TherapistsMindOsTherapiaAuthUser({required this.loggedIn, this.uid});

  bool loggedIn;
  String? uid;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<TherapistsMindOsTherapiaAuthUser>
    therapistsMindOsTherapiaAuthUserSubject =
    BehaviorSubject.seeded(TherapistsMindOsTherapiaAuthUser(loggedIn: false));
Stream<TherapistsMindOsTherapiaAuthUser>
    therapistsMindOsTherapiaAuthUserStream() =>
        therapistsMindOsTherapiaAuthUserSubject
            .asBroadcastStream()
            .map((user) => currentUser = user);

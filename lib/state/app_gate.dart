import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Start-up state the router waits for, apart from the account.
class AppGate {
  const AppGate({this.splashDone = false, this.pendingRoute});

  /// The splash animation has played once.
  final bool splashDone;

  /// A screen asked for before the app was ready (a notification tapped
  /// while the app was closed). Opened once the learner reaches the app.
  final String? pendingRoute;
}

class AppGateNotifier extends Notifier<AppGate> {
  @override
  AppGate build() => const AppGate();

  void splashFinished() =>
      state = AppGate(splashDone: true, pendingRoute: state.pendingRoute);

  void setPending(String route) =>
      state = AppGate(splashDone: state.splashDone, pendingRoute: route);

  String? takePending() {
    final route = state.pendingRoute;
    if (route != null) state = AppGate(splashDone: state.splashDone);
    return route;
  }
}

final appGateProvider = NotifierProvider<AppGateNotifier, AppGate>(
  AppGateNotifier.new,
);

/// Where the learner may be, given the start-up state. Returns the
/// location to go to instead, or null to stay.
///
/// splash → login (signed out) → welcome (first time) → the app.
String? appRedirect({
  required String location,
  required bool ready,
  required bool signedIn,
  required bool onboarded,
}) {
  String? to(String target) => location == target ? null : target;
  if (!ready) return to('/splash');
  if (!signedIn) return to('/login');
  if (!onboarded) return to('/welcome');
  const gates = {'/splash', '/login', '/welcome'};
  return gates.contains(location) ? '/' : null;
}

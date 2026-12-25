import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'program_providers.dart';

export 'program_providers.dart' show OnboardingStage;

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
/// splash → login (signed out) → welcome and diagnostic → goal → the app.
/// The diagnostic must be finished, and the goal confirmed, before any
/// other screen opens.
String? appRedirect({
  required String location,
  required bool ready,
  required bool signedIn,
  required OnboardingStage stage,
}) {
  String? to(String target) => location == target ? null : target;
  if (!ready) return to('/splash');
  if (!signedIn) return to('/login');
  switch (stage) {
    case OnboardingStage.diagnostic:
      const open = {'/welcome', '/diagnostic'};
      return open.contains(location) ? null : '/welcome';
    case OnboardingStage.goal:
      // The diagnostic screen stays open while its last step hands over to
      // the results.
      const open = {'/goal', '/diagnostic', '/diagnostic/results'};
      return open.contains(location) ? null : '/goal';
    case OnboardingStage.done:
      const gates = {'/splash', '/login', '/welcome'};
      return gates.contains(location) ? '/' : null;
  }
}

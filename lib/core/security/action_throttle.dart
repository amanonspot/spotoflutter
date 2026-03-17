enum ThrottleBlockType { none, cooldown, lockout }

class ThrottleDecision {
  const ThrottleDecision({
    required this.allowed,
    required this.blockType,
    this.retryAfter = Duration.zero,
  });

  final bool allowed;
  final ThrottleBlockType blockType;
  final Duration retryAfter;
}

class ActionThrottle {
  ActionThrottle({
    required this.cooldown,
    required this.maxAttempts,
    required this.attemptWindow,
    this.lockoutDuration = const Duration(minutes: 2),
  });

  final Duration cooldown;
  final int maxAttempts;
  final Duration attemptWindow;
  final Duration lockoutDuration;

  final Map<String, _ThrottleState> _states = <String, _ThrottleState>{};

  ThrottleDecision registerAction(String key, {DateTime? now}) {
    final currentTime = now ?? DateTime.now();
    final state = _states.putIfAbsent(key, _ThrottleState.new);

    if (state.lockedUntil != null && currentTime.isBefore(state.lockedUntil!)) {
      return ThrottleDecision(
        allowed: false,
        blockType: ThrottleBlockType.lockout,
        retryAfter: state.lockedUntil!.difference(currentTime),
      );
    }

    if (state.cooldownUntil != null &&
        currentTime.isBefore(state.cooldownUntil!)) {
      return ThrottleDecision(
        allowed: false,
        blockType: ThrottleBlockType.cooldown,
        retryAfter: state.cooldownUntil!.difference(currentTime),
      );
    }

    state.attempts.removeWhere(
      (attempt) => currentTime.difference(attempt) > attemptWindow,
    );
    state.attempts.add(currentTime);

    if (state.attempts.length > maxAttempts) {
      state.attempts.clear();
      state.lockedUntil = currentTime.add(lockoutDuration);
      return ThrottleDecision(
        allowed: false,
        blockType: ThrottleBlockType.lockout,
        retryAfter: lockoutDuration,
      );
    }

    state.cooldownUntil = currentTime.add(cooldown);
    return const ThrottleDecision(
      allowed: true,
      blockType: ThrottleBlockType.none,
    );
  }
}

class _ThrottleState {
  final List<DateTime> attempts = <DateTime>[];
  DateTime? cooldownUntil;
  DateTime? lockedUntil;
}

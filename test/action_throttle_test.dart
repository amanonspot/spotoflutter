import 'package:flutter_test/flutter_test.dart';
import 'package:spoto/core/security/action_throttle.dart';

void main() {
  test('allows first action then cools down', () {
    final throttle = ActionThrottle(
      cooldown: const Duration(seconds: 10),
      maxAttempts: 3,
      attemptWindow: const Duration(minutes: 1),
    );
    final now = DateTime(2026, 1, 1, 10, 0);

    final first = throttle.registerAction('otp', now: now);
    final second =
        throttle.registerAction('otp', now: now.add(const Duration(seconds: 2)));

    expect(first.allowed, isTrue);
    expect(second.allowed, isFalse);
    expect(second.blockType, ThrottleBlockType.cooldown);
  });

  test('locks after too many attempts inside window', () {
    final throttle = ActionThrottle(
      cooldown: Duration.zero,
      maxAttempts: 2,
      attemptWindow: const Duration(minutes: 1),
      lockoutDuration: const Duration(minutes: 2),
    );
    final now = DateTime(2026, 1, 1, 10, 0);

    expect(throttle.registerAction('unlock', now: now).allowed, isTrue);
    expect(
      throttle.registerAction('unlock', now: now.add(const Duration(seconds: 1))).allowed,
      isTrue,
    );
    final blocked =
        throttle.registerAction('unlock', now: now.add(const Duration(seconds: 2)));

    expect(blocked.allowed, isFalse);
    expect(blocked.blockType, ThrottleBlockType.lockout);
  });
}

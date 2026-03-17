import 'package:flutter_test/flutter_test.dart';
import 'package:spoto/property_owner/cubit/property_owner_cubit.dart';

void main() {
  test('OTP verify succeeds for any 4-digit code in review build', () {
    final cubit = PropertyOwnerCubit()
      ..startEditingListing()
      ..setStep(5)
      ..updateOwnerName('Aman')
      ..updatePhoneNumber('9876543210');

    final sent = cubit.requestOwnerOtp();
    expect(sent, isTrue);

    cubit.updateOwnerOtpInput('0000');
    expect(cubit.verifyOwnerOtp(), isTrue);

    cubit.updateOwnerOtpInput('9876');
    expect(cubit.verifyOwnerOtp(), isTrue);
  });

  test('OTP verify fails for less than 4 digits', () {
    final cubit = PropertyOwnerCubit()
      ..startEditingListing()
      ..setStep(5)
      ..updateOwnerName('Aman')
      ..updatePhoneNumber('9876543210');

    final sent = cubit.requestOwnerOtp();
    expect(sent, isTrue);

    cubit.updateOwnerOtpInput('12');
    expect(cubit.verifyOwnerOtp(), isFalse);
  });
}

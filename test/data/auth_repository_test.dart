import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:toefl_master/data/remote/auth_repository.dart';

GoogleSignInException _e(GoogleSignInExceptionCode code, [String? text]) =>
    GoogleSignInException(code: code, description: text);

void main() {
  test('leaving the Google sheet is a cancellation', () {
    expect(
      AuthRepository.isCancellation(
        _e(
          GoogleSignInExceptionCode.canceled,
          'activity is cancelled by the user.',
        ),
      ),
      isTrue,
    );
    expect(
      AuthRepository.isCancellation(_e(GoogleSignInExceptionCode.canceled)),
      isTrue,
    );
    expect(
      AuthRepository.isCancellation(_e(GoogleSignInExceptionCode.interrupted)),
      isTrue,
    );
  });

  test('a set-up error reported as a cancellation is a failure', () {
    expect(
      AuthRepository.isCancellation(
        _e(GoogleSignInExceptionCode.canceled, '[16] Account reauth failed.'),
      ),
      isFalse,
    );
  });

  test('other errors are failures', () {
    expect(
      AuthRepository.isCancellation(
        _e(GoogleSignInExceptionCode.clientConfigurationError, 'bad set-up'),
      ),
      isFalse,
    );
  });
}

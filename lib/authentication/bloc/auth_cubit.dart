import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/network/api_client.dart';
import '../../core/security/action_throttle.dart';
import '../../core/security/secure_token_store.dart';
import '../core/authservice.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    AuthService? authService,
    SecureTokenStore? tokenStore,
    ActionThrottle? otpSendThrottle,
    ActionThrottle? otpVerifyThrottle,
  })  : authService = authService ?? AuthService(),
        _tokenStore = tokenStore ?? SecureTokenStore(),
        _otpSendThrottle =
            otpSendThrottle ??
                ActionThrottle(
                  cooldown: const Duration(seconds: 20),
                  maxAttempts: 5,
                  attemptWindow: const Duration(minutes: 5),
                ),
        _otpVerifyThrottle =
            otpVerifyThrottle ??
                ActionThrottle(
                  cooldown: const Duration(seconds: 4),
                  maxAttempts: 8,
                  attemptWindow: const Duration(minutes: 5),
                ),
        super(AuthInitialState()) {
    _checkUserId();
  }

  final AuthService authService;
  final SecureTokenStore _tokenStore;
  final ActionThrottle _otpSendThrottle;
  final ActionThrottle _otpVerifyThrottle;
  String? localphone;

  void _checkUserId() {
    // if (userId != null && userId.isNotEmpty) {
    //   User? currentUser = _auth.currentUser;
    //   if (currentUser != null && currentUser.uid == userId) {
    //     emit(AuthLoggedInState(currentUser));
    //   } else {
    //     emit(AuthLoggedOutState());
    //   }
    // } else {
    emit(AuthLoggedOutState());
    // }
  }

  void sendOTP(String phone) async {
    final throttle = _otpSendThrottle.registerAction('otp_send');
    if (!throttle.allowed) {
      emit(
        AuthErrorState(
          throttle.blockType == ThrottleBlockType.lockout
              ? 'Too many OTP requests. Please wait a minute.'
              : 'Please wait ${throttle.retryAfter.inSeconds}s before requesting OTP again.',
        ),
      );
      return;
    }

    emit(AuthLoadingState());
    try {
      await authService.sendOtp(phone);
      emit(AuthCodeSentState());
    } on ApiException catch (e) {
      emit(AuthErrorState(e.message));
      emit(AuthCodeSentErrorState());
    } catch (_) {
      emit(AuthErrorState('Unable to send OTP.'));
      emit(AuthCodeSentErrorState());
    }
  }

  // void resendOTP(String phoneNumber) async {
  //   emit(AuthLoadingState());
  //   await _auth.verifyPhoneNumber(
  //     phoneNumber: phoneNumber,
  //     codeSent: (verificationId, forceResendingToken) {
  //       _verificationId = verificationId;
  //     },
  //     verificationCompleted: (phoneAuthCredential) {
  //       signInWithPhone(phoneAuthCredential);
  //     },
  //     verificationFailed: (error) {
  //       emit(AuthErrorState(error.message.toString()));
  //     },
  //     codeAutoRetrievalTimeout: (verificationId) {
  //       _verificationId = verificationId;
  //     },
  //     timeout: const Duration(seconds: 20),
  //   );
  // }

  void verifyOTP(String otp) async {
    final throttle = _otpVerifyThrottle.registerAction('otp_verify');
    if (!throttle.allowed) {
      emit(
        AuthErrorState(
          throttle.blockType == ThrottleBlockType.lockout
              ? 'Too many attempts. Try again later.'
              : 'Please wait ${throttle.retryAfter.inSeconds}s before trying again.',
        ),
      );
      return;
    }

    emit(AuthLoadingState());
    try {
      final token = await authService.verifyOtp(otp);
      await _tokenStore.writeToken(token);
      emit(AuthCodeVerifiedState());
    } on ApiException catch (e) {
      emit(AuthErrorState(e.message));
    } catch (_) {
      emit(AuthErrorState('Verification failed.'));
    }
  }

  // void signInWithPhone(String phone) async {
  //   try {
  //     SharedPreferences prefs = await SharedPreferences.getInstance();

  //     localUserCredential = userCredential;
  //     if (userCredential.user != null) {
  //       DocumentSnapshot userProfile = await FirebaseFirestore.instance
  //           .collection('users')
  //           .doc(userCredential.user?.uid ?? "")
  //           .get();

  //       if (userProfile.exists) {
  //         prefs.setString('userId', userCredential.user?.uid ?? "");
  //         emit(AuthLoggedInState(userCredential.user!));
  //       } else {
  //         emit(AuthNewUserState(localUserCredential!));
  //       }
  //     }
  //   } on FirebaseAuthException catch (ex) {
  //     emit(AuthErrorState(ex.message.toString()));
  //   } catch (e) {
  //     emit(AuthErrorState(e.toString()));
  //   }
  // }

  // void signUp(String username) async {
  //   try {
  //     // UserCredential userCredential = await _auth.signInWithCredential(credential);
  //     if (localUserCredential?.user != null) {
  //       String token = await authService.signup(localUserCredential?.user?.uid ?? "", username, localphone??"");
  //       storeToken(token);
  //       emit(AuthLoggedInState(localUserCredential!.user!));
  //     }
  //   } on FirebaseAuthException catch (ex) {
  //     emit(AuthErrorState(ex.message.toString()));
  //   } catch (e) {
  //     emit(AuthErrorState(e.toString()));
  //   }
  // }
  // void signUp(
  //   String username,
  //   String email,
  //   String company,
  //   String joiningDate,
  //   String role,
  //   String position,
  //   List<String> languages,
  //   String licenseNumber,
  //   XFile? profileImage,
  // ) async {
  //   try {
  //     emit(AuthLoadingState());
  //     User? user = _auth.currentUser;
  //     if (user != null) {
  //       String userId = user.uid;

  //       String? imageUrl;
  //       if (profileImage != null) {
  //         // Upload profile image to Firebase Storage
  //         final storageRef = FirebaseStorage.instance
  //             .ref()
  //             .child('profile_images')
  //             .child(userId)
  //             .child(profileImage.name);

  //         await storageRef.putFile(File(profileImage.path));
  //         imageUrl = await storageRef.getDownloadURL();
  //       }

  //       // Store user profile in Firestore
  //       await _firestore.collection('users').doc(userId).set({
  //         'username': username,
  //         'email': email,
  //         'company': company,
  //         'joiningDate': joiningDate,
  //         'role': role,
  //         'position': position,
  //         'languages': languages,
  //         'licenseNumber': licenseNumber,
  //         'phone': user.phoneNumber,
  //         'profileImageUrl': imageUrl, // Save image URL
  //         'pro': false,
  //       });

  //       // Store user ID in shared preferences
  //       SharedPreferences prefs = await SharedPreferences.getInstance();
  //       await prefs.setString('userId', userId);

  //       emit(AuthLoggedInState(user));
  //     }
  //   } on FirebaseAuthException catch (ex) {
  //     emit(AuthErrorState(ex.message.toString()));
  //   } catch (e) {
  //     emit(AuthErrorState(e.toString()));
  //   }
  // }

  // void updateUserProfile(
  //     String userId, Map<String, dynamic> updatedData) async {
  //   try {
  //     await _firestore.collection('users').doc(userId).update(updatedData);
  //     emit(UserProfileUpdatedState());
  //   } catch (e) {
  //     emit(AuthErrorState(e.toString()));
  //   }
  // }

  void logOut() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
    await _tokenStore.clearToken();
    // await _auth.signOut();
    emit(AuthLoggedOutState());
  }

  Future<void> storeToken(String token) async {
    await _tokenStore.writeToken(token);
  }

  Future<String?> getToken() async {
    return _tokenStore.readToken();
  }
}

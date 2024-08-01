import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/authservice.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthService authService = AuthService();
  String? localphone;

  AuthCubit() : super(AuthInitialState()) {
    _checkUserId();
  }
  Future<void> _checkUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userId');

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

  String? _verificationId;

  void sendOTP(String phone) async {
    emit(AuthLoadingState());
    try {
      String otp = await authService.sendOtp(phone);
      emit(AuthCodeSentState());
    } catch (e) {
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
    emit(AuthLoadingState());
    try {
      String token = await authService.verifyOtp(otp);
      emit(AuthCodeVerifiedState());
    } catch (e) {
      emit(AuthErrorState(''));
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
    // await _auth.signOut();
    emit(AuthLoggedOutState());
  }

  Future<void> storeToken(String token) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<String?> getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }
}

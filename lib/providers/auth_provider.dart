import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/prefs.dart';
import '../services/firestore_database.dart';

import '../helper/enums/auth_status_enum.dart';

import '../models/conversation.dart';
import '../models/user_account.dart';
class AuthProvider extends ChangeNotifier {

  FirebaseAuth _auth = FirebaseAuth.instance;
  Prefs _prefs = Prefs.instance;

  UserAccount? _currentUser;
  String? _verificationId;
  int? resendToken;
  AuthStatus? _status;
  bool signingInUser = false;

  AuthProvider() {
    _loadDefaults();
  }

  AuthStatus? get status => _status;
  UserAccount? get currentUser => _currentUser;
  String get userNumber => _currentUser!.number;

  void changeAuthStatus(AuthStatus status) {
    _status = status;
    notifyListeners();
  }

  void _loadDefaults() async {
    _currentUser = await _prefs.getAuthUserKey();
    _status = await _prefs.getAuthStatusKey();

    if (_currentUser != null) {
      FirestoreDatabase.init(uid: userNumber);
      Conversation.setMyContact(userNumber);
    }
  }

  Future<void> verifyPhoneForOTP(String phoneNo) async {
    _status = AuthStatus.AUTHENTICATING;
    notifyListeners();

    final PhoneCodeAutoRetrievalTimeout autoRetrieve =
        (String verificationId) {
      _verificationId = verificationId;
    };

    final PhoneCodeSent smsCodeSent =
        (String verificationId, int? forceResendingToken) {
      _verificationId = verificationId;
      resendToken = forceResendingToken;

      _currentUser = UserAccount(phoneNo);
      _status = AuthStatus.OTP_SENT;

      notifyListeners();
    };

    final PhoneVerificationFailed verifyFailed =
        (FirebaseAuthException exception) {
      _status = AuthStatus.UNAUTHENTICATED;
      notifyListeners();
    };

    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNo,
      timeout: const Duration(seconds: 30),
      verificationCompleted: _signInUser,
      verificationFailed: verifyFailed,
      codeSent: smsCodeSent,
      codeAutoRetrievalTimeout: autoRetrieve,
      forceResendingToken: resendToken,
    );
  }

  UserAccount? _userAccountFromFirebase(User user) {
    return UserAccount(user.phoneNumber!);
  }

  void verifyOTP(String otp) {
    final AuthCredential credential = PhoneAuthProvider.credential(
      verificationId: _verificationId!,
      smsCode: otp,
    );

    _signInUser(credential);
  }

  Future<void> _signInUser(AuthCredential credential) async {
    try {
      signingInUser = true;
      notifyListeners();
      final userCredential = await _auth.signInWithCredential(credential);
      _status = AuthStatus.LOGGED_IN;
      _currentUser = _userAccountFromFirebase(userCredential.user!);
      if (userCredential.additionalUserInfo!.isNewUser) {
        FirestoreDatabase.instance.createUser(userNumber, {
          'exists': true,
          'uid': userCredential.user!.uid,
        });
      }
      FirestoreDatabase.init(uid: userNumber);
      Conversation.setMyContact(userNumber);

      await _prefs.setAuthUserKey(userNumber);
      await _prefs.setAuthStatusKey(_status!);

    } catch (e) {
      print(e.toString());
      _status = AuthStatus.UNAUTHENTICATED;
    } finally{
      signingInUser = false;
      notifyListeners();
    }

  }

  Future<void> signOut() async {
    if (_auth.currentUser != null) {
      await _auth.signOut();
    }

    _status = AuthStatus.LOGGED_OUT;
    await _prefs.resetAuth();
    notifyListeners();
  }
}
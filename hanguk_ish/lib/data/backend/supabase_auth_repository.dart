import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/format/phone.dart';
import '../repositories/auth_repository.dart';
import '../repositories/shift_repository.dart';
import 'backend.dart';
import 'ish_names.dart';

/// [AuthRepository] on Supabase Auth: an SMS code to the phone, verified by
/// the server; the session is kept by `supabase_flutter` between launches.
class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client, {Future<void> Function()? beforeSignOut}) : _beforeSignOut = beforeSignOut;

  final SupabaseClient _client;

  /// Runs while the session is still valid (P56: the phone's push token is
  /// taken off the account).
  final Future<void> Function()? _beforeSignOut;

  @override
  String? get userId => _client.auth.currentUser?.id;

  @override
  Stream<String?> get changes => _client.auth.onAuthStateChange.map((state) => state.session?.user.id);

  String _e164(String phone) => SignInPhone.toE164(phone) ?? (throw const ShiftActionException('PHONE_INVALID'));

  @override
  Future<void> sendCode(String phone) async {
    // App Review's number gets no SMS: its code is checked in verifyCode.
    if (_e164(phone) == ishReviewPhone) return;
    await authCall(() => _client.auth.signInWithOtp(phone: _e164(phone), data: ishSignUpData));
  }

  @override
  Future<void> verifyCode(String phone, String code) => authCall(() async {
        final token = code.trim();
        if (!RegExp(r'^\d{6}$').hasMatch(token)) throw const ShiftActionException('CODE_INVALID');
        if (_e164(phone) == ishReviewPhone) return _reviewSignIn(token);
        await _client.auth.verifyOTP(phone: _e164(phone), token: token, type: OtpType.sms);
      });

  /// App Review: the function checks the code and answers a one-time token
  /// for the review account (as the Telegram sign-in does).
  Future<void> _reviewSignIn(String code) async {
    final Object? answer;
    try {
      answer = (await _client.functions.invoke(ishReviewLoginFunction,
              method: HttpMethod.post, body: {'phone': ishReviewPhone, 'code': code}))
          .data;
    } on FunctionException {
      throw const ShiftActionException('CODE_INVALID');
    }
    final tokenHash = answer is Map ? answer['token_hash'] : null;
    if (tokenHash is! String || tokenHash.isEmpty) throw const ShiftActionException('CODE_INVALID');
    await _client.auth.verifyOTP(tokenHash: tokenHash, type: OtpType.magiclink);
  }

  @override
  Future<void> signInAnonymously() => authCall(() => _client.auth.signInAnonymously(data: ishSignUpData));

  @override
  Future<void> signOut() async {
    final before = _beforeSignOut;
    if (before != null) await before();
    await authCall(() => _client.auth.signOut());
  }

  @override
  Future<void> deleteAccount() => backendCall(() async {
        if (_client.auth.currentUser == null) throw const ShiftActionException('NOT_AUTHENTICATED');
        try {
          await _client.functions.invoke(ishDeleteAccountFunction, method: HttpMethod.post);
        } on FunctionException catch (e) {
          final details = e.details;
          final code = details is Map ? details['error'] : null;
          throw ShiftActionException(code is String && code.isNotEmpty ? code : 'UNKNOWN');
        }
        // The account is gone on the server (its push tokens with it): only the
        // phone's own session is left to drop.
        try {
          await _client.auth.signOut(scope: SignOutScope.local);
        } on Object catch (_) {}
      });
}

/// Runs a Supabase Auth call and names its failures for the screens.
Future<T> authCall<T>(Future<T> Function() call) => backendCall(() async {
      try {
        return await call();
      } on AuthRetryableFetchException catch (e) {
        // No answer at all — or a server failure (5xx), whose body names it.
        if (e.statusCode == null) throw const OfflineException();
        final code = _bodyCode.firstMatch(e.message)?.group(1);
        final mapped = authErrorCode(code, e.statusCode, e.message);
        throw ShiftActionException(mapped == 'AUTH_FAILED' ? 'SERVER_ERROR' : mapped);
      } on AuthException catch (e) {
        throw ShiftActionException(authErrorCode(e.code, e.statusCode, e.message));
      }
    });

final _bodyCode = RegExp(r'"(?:error_)?code"\s*:\s*"([a-z_]+)"');

/// The app's code for a Supabase Auth error.
String authErrorCode(String? code, String? status, String message) {
  final text = message.toLowerCase();
  return switch (code) {
    'otp_expired' || 'otp_disabled' => 'CODE_INVALID',
    'over_sms_send_rate_limit' || 'over_request_rate_limit' => 'TOO_MANY_REQUESTS',
    'sms_send_failed' => 'SMS_FAILED',
    'validation_failed' || 'phone_not_confirmed' => 'PHONE_INVALID',
    'phone_provider_disabled' || 'signup_disabled' => 'SIGN_IN_UNAVAILABLE',
    _ when status == '429' => 'TOO_MANY_REQUESTS',
    _ when text.contains('expired') || (text.contains('invalid') && (text.contains('otp') || text.contains('token'))) =>
      'CODE_INVALID',
    _ => 'AUTH_FAILED',
  };
}

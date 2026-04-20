// ═══════════════════════════════════════════════════════════════════════════
// GMAIL SERVICE — PHASE 3
// ═══════════════════════════════════════════════════════════════════════════
//
// GOOGLE CLOUD CONSOLE SETUP (do this BEFORE running):
//
// 1. Go to https://console.cloud.google.com/ → create (or select) a project.
//
// 2. APIs & Services → Enable APIs:
//    Search "Gmail API" → Enable it.
//
// 3. APIs & Services → OAuth consent screen:
//    • User type: External → Create
//    • App name: "Prajna Sutra"  |  Support email: your email
//    • Scopes → Add: .../auth/gmail.readonly
//    • Test users → add your Gmail address
//    • Status: Keep as "Testing" until you publish.
//
// 4. APIs & Services → Credentials → Create Credentials → OAuth client ID:
//    • Application type: Android
//    • Package name: com.example.prajna_sutra
//    • SHA-1: run →  keytool -keystore ~/.android/debug.keystore
//                    -list -v -alias androiddebugkey -storepass android
//    → Copy the SHA-1 fingerprint.
//    • Click CREATE.  (No client secret needed for Android OAuth.)
//
// 5. Also create a Web client ID (needed for google_sign_in on Android):
//    • Application type: Web application  → Create
//    • Copy the Web Client ID.
//
// 6. In your google-services.json (android/app/google-services.json):
//    Download from Project settings → Your apps → download google-services.json.
//    Add it to android/app/
//
// 7. In android/app/build.gradle plugins block add:
//    id "com.google.gms.google-services"
//
//    In android/build.gradle buildscript.dependencies add:
//    classpath "com.google.gms:google-services:4.4.2"
//
// 8. In GmailService below, set _webClientId to your Web Client ID.
//    This allows google_sign_in to exchange tokens properly on Android.
//
// ═══════════════════════════════════════════════════════════════════════════

import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/gmail/v1.dart' as gmail;
import 'package:http/http.dart' as http;

// ── Replace with your Web Client ID from Google Cloud Console ─────────────
const _webClientId = 'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com';

class GmailService {
  static final _googleSignIn = GoogleSignIn(
    clientId: _webClientId,
    scopes: [gmail.GmailApi.gmailReadonlyScope],
  );

  static GoogleSignInAccount? _account;

  static bool get isSignedIn => _account != null;
  static String? get userEmail => _account?.email;
  static String? get userDisplayName => _account?.displayName;

  // ── AUTH ──────────────────────────────────────────────────────────────────

  /// Shows the Google sign-in picker. Returns true on success.
  static Future<bool> signIn() async {
    try {
      _account = await _googleSignIn.signIn();
      return _account != null;
    } catch (_) {
      return false;
    }
  }

  static Future<void> signOut() async {
    await _googleSignIn.signOut();
    _account = null;
  }

  /// Attempts silent restore of a previous session (call on app start).
  static Future<bool> tryRestoreSession() async {
    try {
      _account = await _googleSignIn.signInSilently();
      return _account != null;
    } catch (_) {
      return false;
    }
  }

  // ── FETCH NEWSLETTERS ─────────────────────────────────────────────────────

  /// Fetches up to [maxResults] emails from the Gmail label [labelName].
  /// Throws if not signed in.
  static Future<List<NewsletterEmail>> fetchNewsletters({
    String labelName = 'Newsletters',
    int maxResults = 20,
  }) async {
    if (_account == null) throw Exception('GmailService: not signed in');

    final authHeaders = await _account!.authHeaders;
    final client = _AuthClient(authHeaders);

    try {
      final gmailApi = gmail.GmailApi(client);

      // 1. Resolve label name → label ID
      final labelsResp = await gmailApi.users.labels.list('me');
      final match = labelsResp.labels?.cast<gmail.Label?>().firstWhere(
            (l) => l?.name?.toLowerCase() == labelName.toLowerCase(),
            orElse: () => null,
          );
      if (match?.id == null) return [];

      // 2. List message IDs under that label
      final msgList = await gmailApi.users.messages.list(
        'me',
        labelIds: [match!.id!],
        maxResults: maxResults,
      );
      if (msgList.messages == null || msgList.messages!.isEmpty) return [];

      // 3. Fetch metadata for each message
      final emails = <NewsletterEmail>[];
      for (final msg in msgList.messages!.take(maxResults)) {
        final detail = await gmailApi.users.messages.get(
          'me',
          msg.id!,
          format: 'metadata',
          metadataHeaders: ['Subject', 'From', 'Date'],
        );
        final headers = detail.payload?.headers ?? [];
        emails.add(NewsletterEmail(
          id: msg.id!,
          subject: _header(headers, 'Subject'),
          from: _header(headers, 'From'),
          date: _header(headers, 'Date'),
          snippet: detail.snippet ?? '',
        ));
      }

      return emails;
    } finally {
      client.close();
    }
  }

  static String _header(
      List<gmail.MessagePartHeader> headers, String name) {
    return headers
            .cast<gmail.MessagePartHeader?>()
            .firstWhere(
              (h) => h?.name?.toLowerCase() == name.toLowerCase(),
              orElse: () => null,
            )
            ?.value ??
        '';
  }
}

// ── Lightweight auth-injecting HTTP client ────────────────────────────────

class _AuthClient extends http.BaseClient {
  final Map<String, String> _headers;
  final _inner = http.Client();

  _AuthClient(this._headers);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers.addAll(_headers);
    return _inner.send(request);
  }

  @override
  void close() {
    _inner.close();
    super.close();
  }
}

// ── Data model ────────────────────────────────────────────────────────────

class NewsletterEmail {
  final String id;
  final String subject;
  final String from;
  final String date;
  final String snippet;

  const NewsletterEmail({
    required this.id,
    required this.subject,
    required this.from,
    required this.date,
    required this.snippet,
  });
}

import 'package:flutter/material.dart';
import '../services/gmail_service.dart';

class GmailScreen extends StatefulWidget {
  const GmailScreen({super.key});

  @override
  State<GmailScreen> createState() => _GmailScreenState();
}

class _GmailScreenState extends State<GmailScreen> {
  List<NewsletterEmail> _emails = [];
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    // If already signed in from a previous session, fetch immediately.
    if (GmailService.isSignedIn) _fetch();
  }

  Future<void> _signIn() async {
    setState(() { _loading = true; _error = null; });
    final ok = await GmailService.signIn();
    if (!mounted) return;
    if (ok) {
      await _fetch();
    } else {
      setState(() { _loading = false; _error = 'Sign-in cancelled or failed.'; });
    }
  }

  Future<void> _signOut() async {
    await GmailService.signOut();
    if (mounted) setState(() { _emails = []; _error = null; });
  }

  Future<void> _fetch() async {
    setState(() { _loading = true; _error = null; });
    try {
      final emails = await GmailService.fetchNewsletters(maxResults: 30);
      if (mounted) setState(() { _emails = emails; _loading = false; });
    } catch (e) {
      if (mounted) setState(() { _loading = false; _error = e.toString(); });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      appBar: AppBar(
        title: const Text('Gmail Newsletters',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0A0A0F),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (GmailService.isSignedIn) ...[
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh',
              onPressed: _loading ? null : _fetch,
            ),
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Sign out',
              onPressed: _signOut,
            ),
          ],
        ],
      ),
      body: GmailService.isSignedIn ? _body() : _signInPage(),
    );
  }

  Widget _signInPage() => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.mark_email_unread_outlined,
                  size: 72, color: Colors.white24),
              const SizedBox(height: 24),
              const Text('Connect your Gmail',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text(
                'Sign in to fetch newsletters from your "Newsletters" label automatically.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60, fontSize: 14),
              ),
              if (_error != null) ...[
                const SizedBox(height: 16),
                Text(_error!,
                    style: const TextStyle(color: Colors.redAccent, fontSize: 13),
                    textAlign: TextAlign.center),
              ],
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _loading ? null : _signIn,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.login),
                label: const Text('Sign in with Google'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7C6EF5),
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _body() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: Colors.redAccent, size: 48),
              const SizedBox(height: 12),
              Text(_error!,
                  style: const TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _fetch, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }
    if (_emails.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 64, color: Colors.white24),
            const SizedBox(height: 16),
            const Text('No newsletters found in label "Newsletters"',
                style: TextStyle(color: Colors.white54),
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            const Text(
              'Make sure your Gmail has a label called "Newsletters".',
              style: TextStyle(color: Colors.white38, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetch,
      child: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: _emails.length,
        separatorBuilder: (_, __) => const Divider(color: Colors.white10),
        itemBuilder: (_, i) => _emailTile(_emails[i]),
      ),
    );
  }

  Widget _emailTile(NewsletterEmail email) => ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF7C6EF5).withOpacity(0.2),
          child: const Icon(Icons.email_outlined,
              color: Color(0xFF7C6EF5), size: 20),
        ),
        title: Text(
          email.subject.isEmpty ? '(No subject)' : email.subject,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              email.from,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white60, fontSize: 12),
            ),
            if (email.snippet.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                email.snippet,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white38, fontSize: 11),
              ),
            ],
          ],
        ),
        trailing: Text(
          _shortDate(email.date),
          style: const TextStyle(color: Colors.white38, fontSize: 11),
        ),
      );

  String _shortDate(String rawDate) {
    if (rawDate.isEmpty) return '';
    // Raw date looks like "Wed, 20 Apr 2026 08:00:00 +0000"
    // Return just "20 Apr" style.
    try {
      final parts = rawDate.split(' ');
      if (parts.length >= 3) return '${parts[1]} ${parts[2]}';
    } catch (_) {}
    return rawDate;
  }
}

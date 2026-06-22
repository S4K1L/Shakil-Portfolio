// lib/views/base/contact_form.dart
// Validated contact form that posts directly to FormSubmit.co — the email
// is delivered straight to Shakil's inbox without leaving the page or
// opening any mail client.
//
// NOTE: FormSubmit.co requires a one-time activation. The very first
// submission will trigger an activation email to `toEmail`; once confirmed,
// every subsequent submission is delivered silently.

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ContactForm extends StatefulWidget {
  final String toEmail;
  const ContactForm({super.key, required this.toEmail});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _subject = TextEditingController();
  final _msg = TextEditingController();

  bool _sending = false;
  bool _sent = false;
  String? _errorMessage;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _subject.dispose();
    _msg.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _sending = true;
      _errorMessage = null;
    });

    final subjectText =
        _subject.text.trim().isEmpty ? "Portfolio Inquiry" : _subject.text.trim();

    try {
      final response = await http.post(
        Uri.parse("https://formsubmit.co/ajax/${widget.toEmail}"),
        headers: const {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "name": _name.text.trim(),
          "email": _email.text.trim(),
          "_subject": "Portfolio: $subjectText",
          "_template": "table",
          "_captcha": "false",
          "message": _msg.text.trim(),
        }),
      );

      if (!mounted) return;

      Map<String, dynamic>? data;
      try {
        data = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (_) {
        data = null;
      }

      final success = response.statusCode == 200 &&
          (data?["success"]?.toString().toLowerCase() == "true");

      if (success) {
        setState(() {
          _sending = false;
          _sent = true;
        });
        _name.clear();
        _email.clear();
        _subject.clear();
        _msg.clear();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.greenAccent.shade400,
              content: const Text(
                "Message sent! I'll get back to you soon.",
                style: TextStyle(
                    color: Colors.black, fontWeight: FontWeight.w700),
              ),
              duration: const Duration(seconds: 4),
            ),
          );
        }

        Future.delayed(const Duration(seconds: 6), () {
          if (mounted) setState(() => _sent = false);
        });
      } else {
        setState(() {
          _sending = false;
          _errorMessage = data?["message"]?.toString() ??
              "Could not send message. Please try again or email directly.";
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sending = false;
        _errorMessage =
            "Network error — please check your connection and try again.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withValues(alpha: 0.03),
        border: Border.all(color: accent.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.08),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.chat_rounded, color: accent, size: 20),
                const SizedBox(width: 8),
                Text(
                  "START A CONVERSATION",
                  style: TextStyle(
                    color: accent,
                    fontSize: 13,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: accent,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: accent.withValues(alpha: 0.8),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      "SECURE",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 9,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 18),
            LayoutBuilder(builder: (context, c) {
              final isNarrow = c.maxWidth < 520;
              return Wrap(
                runSpacing: 12,
                spacing: 12,
                children: [
                  SizedBox(
                    width: isNarrow ? c.maxWidth : (c.maxWidth - 12) / 2,
                    child: _field(
                      controller: _name,
                      label: "Your Name",
                      icon: Icons.person_outline,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? "Please enter your name"
                          : null,
                    ),
                  ),
                  SizedBox(
                    width: isNarrow ? c.maxWidth : (c.maxWidth - 12) / 2,
                    child: _field(
                      controller: _email,
                      label: "Your Email",
                      icon: Icons.alternate_email_rounded,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return "Email is required";
                        }
                        final emailRegex = RegExp(
                            r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
                        if (!emailRegex.hasMatch(v.trim())) {
                          return "Please enter a valid email";
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 12),
            _field(
              controller: _subject,
              label: "Subject",
              icon: Icons.subject_rounded,
            ),
            const SizedBox(height: 12),
            _field(
              controller: _msg,
              label: "Tell me about your project",
              icon: Icons.edit_note_rounded,
              maxLines: 5,
              validator: (v) => (v == null || v.trim().length < 10)
                  ? "Please write at least 10 characters"
                  : null,
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: Colors.redAccent.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline_rounded,
                        color: Colors.redAccent, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 18),
            Row(
              children: [
                Flexible(
                  child: Text(
                    _sent
                        ? "Thanks — your message was delivered successfully."
                        : "Your message lands directly in my inbox.",
                    style: TextStyle(
                      color: _sent ? accent : Colors.white54,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _SubmitButton(
                  loading: _sending,
                  sent: _sent,
                  onTap: _submit,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    final accent = Colors.greenAccent.shade400;
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      enabled: !_sending,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: accent, size: 18),
        labelStyle: const TextStyle(color: Colors.white70, fontSize: 13),
        filled: true,
        fillColor: Colors.black.withValues(alpha: 0.4),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: accent.withValues(alpha: 0.35)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: accent, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
        ),
      ),
    );
  }
}

class _SubmitButton extends StatelessWidget {
  final bool loading;
  final bool sent;
  final VoidCallback onTap;
  const _SubmitButton({
    required this.loading,
    required this.sent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    return MouseRegion(
      cursor: loading ? SystemMouseCursors.wait : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: loading ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [
                accent,
                accent.withValues(alpha: 0.6),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.6),
                blurRadius: 20,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (loading)
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Colors.black),
                  ),
                )
              else
                Icon(
                  sent ? Icons.check_rounded : Icons.send_rounded,
                  size: 18,
                  color: Colors.black,
                ),
              const SizedBox(width: 10),
              Text(
                loading
                    ? "Sending..."
                    : (sent ? "Sent!" : "Send Message"),
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

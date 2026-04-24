// lib/views/base/contact_form.dart
// A simple validated contact form that opens a pre-filled mailto link.

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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
    setState(() => _sending = true);
    final subject = Uri.encodeComponent(
        _subject.text.isEmpty ? "Project Inquiry" : _subject.text);
    final body = Uri.encodeComponent(
      "Name: ${_name.text}\nEmail: ${_email.text}\n\n${_msg.text}",
    );
    final uri = Uri.parse(
        "mailto:${widget.toEmail}?subject=$subject&body=$body");
    await launchUrl(uri);
    if (!mounted) return;
    setState(() {
      _sending = false;
      _sent = true;
    });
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
                      validator: (v) =>
                          (v == null || v.isEmpty) ? "Please enter your name" : null,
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
                        if (v == null || v.isEmpty) return "Email is required";
                        if (!v.contains("@") || !v.contains(".")) {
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
              validator: (v) => (v == null || v.length < 10)
                  ? "Please write at least 10 characters"
                  : null,
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                const Spacer(),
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
      cursor: SystemMouseCursors.click,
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
              Icon(
                sent ? Icons.check_rounded : Icons.send_rounded,
                size: 18,
                color: Colors.black,
              ),
              const SizedBox(width: 10),
              Text(
                loading
                    ? "Sending..."
                    : (sent ? "Message Ready" : "Send Message"),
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

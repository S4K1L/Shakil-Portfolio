import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import 'action_button.dart';
import 'hud_panel.dart';

/// Contact form posting to FormSubmit.co, so a message reaches the inbox
/// without the visitor leaving the page or opening a mail client.
///
/// FormSubmit requires a one-time activation: the first submission triggers a
/// confirmation email to [toEmail]; every submission after that is delivered
/// silently.
class ContactForm extends StatefulWidget {
  const ContactForm({super.key, required this.toEmail});

  final String toEmail;

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _subject = TextEditingController();
  final _message = TextEditingController();

  bool _sending = false;
  bool _sent = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _subject.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _sending = true;
      _error = null;
    });

    final subject = _subject.text.trim().isEmpty
        ? 'Portfolio Inquiry'
        : _subject.text.trim();

    try {
      final response = await http.post(
        Uri.parse('https://formsubmit.co/ajax/${widget.toEmail}'),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': _name.text.trim(),
          'email': _email.text.trim(),
          '_subject': 'Portfolio: $subject',
          '_template': 'table',
          '_captcha': 'false',
          'message': _message.text.trim(),
        }),
      );

      if (!mounted) return;

      Map<String, dynamic>? body;
      try {
        body = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (_) {
        body = null;
      }

      final ok = response.statusCode == 200 &&
          body?['success']?.toString().toLowerCase() == 'true';

      if (!ok) {
        setState(() {
          _sending = false;
          _error = body?['message']?.toString() ??
              'Could not send. Please try again, or email me directly.';
        });
        return;
      }

      setState(() {
        _sending = false;
        _sent = true;
      });
      for (final c in [_name, _email, _subject, _message]) {
        c.clear();
      }

      Future.delayed(const Duration(seconds: 8), () {
        if (mounted) setState(() => _sent = false);
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sending = false;
        _error = 'Network error — check your connection and try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return HudPanel(
      padding: const EdgeInsets.all(Space.xxl - 4),
      bracketLength: 16,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  'SEND A MESSAGE',
                  style: AppType.label(size: 9.5, color: AppColors.signal),
                ),
                const Spacer(),
                Text(
                  'REPLY WITHIN 24H',
                  style: AppType.label(size: 8.5, color: AppColors.textLo),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            LayoutBuilder(
              builder: (_, c) {
                final narrow = c.maxWidth < 520;
                final fieldWidth =
                    narrow ? c.maxWidth : (c.maxWidth - Space.md) / 2;
                return Wrap(
                  spacing: Space.md,
                  runSpacing: Space.md,
                  children: [
                    SizedBox(
                      width: fieldWidth,
                      child: _Field(
                        controller: _name,
                        label: 'Name',
                        hint: 'Jane Doe',
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Required'
                            : null,
                      ),
                    ),
                    SizedBox(
                      width: fieldWidth,
                      child: _Field(
                        controller: _email,
                        label: 'Email',
                        hint: 'jane@company.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          final value = v?.trim() ?? '';
                          if (value.isEmpty) return 'Required';
                          final valid = RegExp(
                            r'^[\w.+-]+@[\w-]+\.[\w.-]+$',
                          ).hasMatch(value);
                          return valid ? null : 'Enter a valid email';
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: Space.md),

            _Field(
              controller: _subject,
              label: 'Subject',
              hint: 'New app · MVP · Consulting',
            ),
            const SizedBox(height: Space.md),

            _Field(
              controller: _message,
              label: 'Message',
              hint: 'Tell me what you are building…',
              maxLines: 5,
              validator: (v) => (v == null || v.trim().length < 10)
                  ? 'A little more detail, please'
                  : null,
            ),
            const SizedBox(height: Space.xl),

            if (_error != null) ...[
              _Banner(
                icon: Icons.error_outline_rounded,
                text: _error!,
                color: const Color(0xFFFF7A7A),
              ),
              const SizedBox(height: Space.md),
            ],
            if (_sent) ...[
              _Banner(
                icon: Icons.check_circle_outline_rounded,
                text: "Message sent. I'll get back to you shortly.",
                color: AppColors.signal,
              ),
              const SizedBox(height: Space.md),
            ],

            Row(
              children: [
                if (_sending)
                  Row(
                    children: [
                      const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 1.6,
                          color: AppColors.signal,
                        ),
                      ),
                      const SizedBox(width: Space.md),
                      Text(
                        'SENDING…',
                        style:
                            AppType.label(size: 9.5, color: AppColors.textMid),
                      ),
                    ],
                  )
                else
                  ActionButton(
                    label: 'Send message',
                    icon: Icons.arrow_forward_rounded,
                    variant: ActionVariant.primary,
                    onTap: _submit,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    required this.hint,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: Radii.controlAll,
      borderSide: BorderSide(color: AppColors.line),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppType.label(size: 8.5, color: AppColors.textLo),
        ),
        const SizedBox(height: Space.sm),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          cursorColor: AppColors.signal,
          cursorWidth: 1.5,
          style: AppType.body(size: 13.5, color: AppColors.textHi,
              height: 1.5),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppType.body(size: 13.5, color: AppColors.textLo),
            filled: true,
            fillColor: AppColors.surface,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: Space.md + 2,
              vertical: Space.md + 2,
            ),
            border: border,
            enabledBorder: border,
            focusedBorder: const OutlineInputBorder(
              borderRadius: Radii.controlAll,
              borderSide: BorderSide(color: AppColors.signal),
            ),
            errorBorder: const OutlineInputBorder(
              borderRadius: Radii.controlAll,
              borderSide: BorderSide(color: Color(0xFFFF7A7A)),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderRadius: Radii.controlAll,
              borderSide: BorderSide(color: Color(0xFFFF7A7A)),
            ),
            errorStyle: AppType.mono(
              size: 10,
              color: const Color(0xFFFF7A7A),
              tracking: 0.4,
            ),
          ),
        ),
      ],
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md + 2,
        vertical: Space.md,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: Radii.controlAll,
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: Space.md),
          Expanded(
            child: Text(
              text,
              style: AppType.body(size: 12.5, color: color, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

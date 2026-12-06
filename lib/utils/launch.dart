import 'package:url_launcher/url_launcher.dart';

/// Opens [url] in a new tab / external app. Failures are ignored on purpose:
/// a dead link should never throw into the UI.
Future<void> openUrl(String url) async {
  try {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  } catch (_) {}
}

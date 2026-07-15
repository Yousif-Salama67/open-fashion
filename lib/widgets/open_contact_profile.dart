import 'package:url_launcher/url_launcher.dart';

Future<void> openContactProfile(String contactProfileURL) async {
  final Uri url = Uri.parse(contactProfileURL);

  if (await canLaunchUrl(url)) {
    await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );
  }
}
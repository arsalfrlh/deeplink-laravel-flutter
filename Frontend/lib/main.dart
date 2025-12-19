import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
// dokumentasi https://pub.dev/packages/app_links "android https://github.com/llfbandit/app_links/blob/master/doc/README_android.md" "ios https://github.com/llfbandit/app_links/blob/master/doc/README_ios.md"
// install library flutter pub add app_links
// install library flutter pub add url_launcher
// jika error gunakan kode ini
// flutter clean
// flutter pub get
//utk android ada konfigurasi di file "android/app/src/main/AndroidManifest.xml"
//utk ios ada konfigurasi di file "ios/Runner/Info.plist"

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "DeepLink",
      home: DeppLink(),
    );
  }
}

class DeppLink extends StatefulWidget {
  const DeppLink({super.key});

  @override
  State<DeppLink> createState() => _DeppLinkState();
}

class _DeppLinkState extends State<DeppLink> {
  final AppLinks appLinks = AppLinks();
  StreamSubscription<Uri>? subscription;
  String text = "-";

  @override
  void initState() {
    super.initState();

    subscription = appLinks.uriLinkStream.listen((uri) {
      if (uri != null && uri.scheme == 'myapp' && uri.host == 'deeplink') {
        setState(() {
          text = uri.queryParameters['text'] ?? "-";
        });
      }
    });
  }

  @override
  void dispose() {
    subscription?.cancel();
    super.dispose();
  }

  void _openLink()async{
    final url = Uri.parse("http://10.0.2.2:8000/index");
    await launchUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("DeepLink Test"),),
      body: Column(
        children: [
          Center(
            child: Text("Anda menginput: $text", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
          ),
          ElevatedButton(onPressed: _openLink, child: Icon(Icons.browser_updated_outlined))
        ],
      )
    );
  }
}

// ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response['pesan']), backgroundColor: Colors.green,));
// http://10.0.2.2:8000/api
// {'Content-Type': 'application/json'}
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

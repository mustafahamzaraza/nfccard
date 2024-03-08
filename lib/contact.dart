import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CommonWebViewtwo extends StatefulWidget {

  @override
  _CommonWebViewtwoState createState() => _CommonWebViewtwoState();
}

class _CommonWebViewtwoState extends State<CommonWebViewtwo> {
  WebViewController controller = WebViewController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(''),
        ),
        body: WebViewWidget(
          controller: controller..loadRequest(Uri.parse('https://www.alsharqiholding.qa')),
          // ..loadRequest(Uri.parse('https://google.com'))

        )
    );
  }
}
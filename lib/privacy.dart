import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CommonWebView extends StatefulWidget {

  @override
  _CommonWebViewState createState() => _CommonWebViewState();
}

class _CommonWebViewState extends State<CommonWebView> {
  WebViewController controller = WebViewController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(''),
        ),
        body: WebViewWidget(
          controller: controller..loadRequest(Uri.parse('https://www.alsharqiholding.qa/privacy-policy')),
         // ..loadRequest(Uri.parse('https://google.com'))

        )
    );
  }
}
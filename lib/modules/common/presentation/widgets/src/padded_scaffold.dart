import 'package:flutter/material.dart';

class PaddedScaffold extends StatelessWidget {
  const PaddedScaffold({
    PreferredSizeWidget? appBar,
    Widget? body,
    Widget? bottomNavigationBar,
    super.key,
  }) : _appBar = appBar,
       _body = body,
       _bottomNavigationBar = bottomNavigationBar;

  final PreferredSizeWidget? _appBar;
  final Widget? _body;
  final Widget? _bottomNavigationBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar ?? AppBar(toolbarHeight: 0),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: _body,
      ),
      bottomNavigationBar: _bottomNavigationBar,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';


class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientContainer(child: Center(child: Text('SearchPage'))),
    );
  }
}
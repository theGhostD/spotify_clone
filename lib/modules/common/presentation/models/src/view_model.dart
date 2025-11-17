import 'package:flutter/widgets.dart' show BuildContext, ModalRoute;

abstract class ViewModel {
  ViewModel(this.context);

  final BuildContext context;
  late final ModalRoute<Object?>? route = ModalRoute.of(context);

  void initialize() {}
  void dispose() {}
}

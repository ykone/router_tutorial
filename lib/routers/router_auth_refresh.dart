import 'dart:async';

import 'package:flutter/material.dart';

class GoRouterAuthRefresh extends ChangeNotifier {
  late final StreamSubscription _sub1;
  late final StreamSubscription _sub2;

  GoRouterAuthRefresh(
      Stream stream1,
      Stream stream2,
      ) {
    _sub1 = stream1.listen((_) => notifyListeners());
    _sub2 = stream2.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _sub1.cancel();
    _sub2.cancel();
    super.dispose();
  }
}

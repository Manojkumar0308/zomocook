import 'package:flutter/widgets.dart';

import '../../components/notification_container.dart';

class MyApplicationLoader extends StatelessWidget {
  const MyApplicationLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return NotificationContainer(
      child: Padding(padding: const EdgeInsets.all(12.0), child: Column()),
    );
  }
}

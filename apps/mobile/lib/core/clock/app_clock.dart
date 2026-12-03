import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class AppClock {
  DateTime nowUtc();
}

class SystemClock implements AppClock {
  const SystemClock();

  @override
  DateTime nowUtc() => DateTime.now().toUtc();
}

final clockProvider = Provider<AppClock>((ref) => const SystemClock());

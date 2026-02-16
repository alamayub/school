import 'package:hooks_riverpod/legacy.dart';

final loadingProvider = StateProvider<bool>((_) => true);
final messageProvider = StateProvider<String?>((_) => null);

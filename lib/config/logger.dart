import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'utils.dart';

final class Logger extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    Utils.debLog('''
{
  provider: ${context.provider.name ?? context.provider.runtimeType},

}''');
  }
}

//   oldValue: $previousValue,
//  newValue: $newValue

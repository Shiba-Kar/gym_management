import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../config/utils.dart';
import '../../../providers/providers.dart';
import '../../auth/models/profile.dart';
import '../services/tec_service.dart';
part 'tec_providers.g.dart';

@Riverpod(keepAlive: true)
class Ticket extends _$Ticket {
  late TicketSerive _ticketSerive;
  @override
  Future<Profile?> build() async {
    // Initialize auth state
    Utils.debLog("Auth provider initialized");
    _ticketSerive = TicketSerive(
      ref.read(appwriteFunctionProvider),
      ref.read(appwriteStorageProvider),
    );

    return null;
  }
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../config/utils.dart';
import '../../../providers/providers.dart';
import '../../auth/models/profile.dart';
import '../services/technicians_service.dart';
part 'technicians_provider.g.dart';

@Riverpod(keepAlive: false)
class Technicians extends _$Technicians {
  late TechniciansService _tecSerive;
  @override
  Future<List<Profile>> build() async {
    // Initialize auth state
    Utils.debLog("Auth provider initialized");
    _tecSerive = TechniciansService(
      ref.read(appwriteDatabaseProvider),
      ref.read(appwriteStorageProvider),
      ref.read(appwriteFunctionProvider),
    );
    _initRealTime();
    return await _tecSerive.getTechnicians();
  }

  Future registerTechnician(String email, String name) async {
    Utils.debLog("Registering technician");

    try {
      await _tecSerive.registerTechnician(email, name);
      ref.invalidateSelf();
    } catch (e) {
      Utils.debLog("Logout error: $e");
    }
  }

  Future<void> deactivateTechnician(String email) async {
    Utils.debLog("Deleting technician");

    try {
      await _tecSerive.deactivateTechnician(email);
      ref.invalidateSelf();
    } catch (e) {
      Utils.debLog("Delete technician error: $e");
    }
  }

  Future<void> _initRealTime() async {
    final rs = TechniciansService.subscribeProfiles(
      ref.read(appwriteRealtimeProvider),
    );

    final st = rs.stream.listen((event) async {
      Utils.debLog("Profile triggered ${event.timestamp}<-->${event.events}");
      final c = Profile.fromJson(event.payload);
      var temp = state.requireValue;
      List<Profile> di = List.from(temp);

      if (event.events.any((e) => e.contains('delete'))) {
        final x = di.where((t) => t.id != c.id).toSet().toList();
        state = AsyncData(x);
      }
    });
    ref.onDispose(() async {
      await st.cancel();
      Utils.debLog("--------- Profile disposed --------");
    });
  }
}

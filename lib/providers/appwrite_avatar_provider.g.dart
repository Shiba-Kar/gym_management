// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appwrite_avatar_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(AppwriteAvatar)
const appwriteAvatarProvider = AppwriteAvatarProvider._();

final class AppwriteAvatarProvider
    extends $NotifierProvider<AppwriteAvatar, Avatars> {
  const AppwriteAvatarProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appwriteAvatarProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appwriteAvatarHash();

  @$internal
  @override
  AppwriteAvatar create() => AppwriteAvatar();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Avatars value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Avatars>(value),
    );
  }
}

String _$appwriteAvatarHash() => r'2d2ec57525b3ed68343d1567a435639172300065';

abstract class _$AppwriteAvatar extends $Notifier<Avatars> {
  Avatars build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Avatars, Avatars>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Avatars, Avatars>,
              Avatars,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

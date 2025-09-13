// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appwrite_account_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(AppwriteAccount)
const appwriteAccountProvider = AppwriteAccountProvider._();

final class AppwriteAccountProvider
    extends $NotifierProvider<AppwriteAccount, Account> {
  const AppwriteAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appwriteAccountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appwriteAccountHash();

  @$internal
  @override
  AppwriteAccount create() => AppwriteAccount();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Account value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Account>(value),
    );
  }
}

String _$appwriteAccountHash() => r'aa995f1fbe10a45dbdbca75356a337448441e2a9';

abstract class _$AppwriteAccount extends $Notifier<Account> {
  Account build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Account, Account>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Account, Account>,
              Account,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

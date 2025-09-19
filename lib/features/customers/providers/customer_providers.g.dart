// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(CustomerServiceP)
const customerServicePProvider = CustomerServicePProvider._();

final class CustomerServicePProvider
    extends $AsyncNotifierProvider<CustomerServiceP, List<CustomerTicket>> {
  const CustomerServicePProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerServicePProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerServicePHash();

  @$internal
  @override
  CustomerServiceP create() => CustomerServiceP();
}

String _$customerServicePHash() => r'1857e244625e91648bc6341fa12176c707fa82c1';

abstract class _$CustomerServiceP extends $AsyncNotifier<List<CustomerTicket>> {
  FutureOr<List<CustomerTicket>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<List<CustomerTicket>>, List<CustomerTicket>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CustomerTicket>>,
                List<CustomerTicket>
              >,
              AsyncValue<List<CustomerTicket>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

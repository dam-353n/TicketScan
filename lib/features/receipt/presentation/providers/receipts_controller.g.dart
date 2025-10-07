// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receipts_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ---------- Inyección de dependencias (providers) ----------

@ProviderFor(localDs)
const localDsProvider = LocalDsProvider._();

/// ---------- Inyección de dependencias (providers) ----------

final class LocalDsProvider
    extends
        $FunctionalProvider<
          ReceiptLocalDataSource,
          ReceiptLocalDataSource,
          ReceiptLocalDataSource
        >
    with $Provider<ReceiptLocalDataSource> {
  /// ---------- Inyección de dependencias (providers) ----------
  const LocalDsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localDsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localDsHash();

  @$internal
  @override
  $ProviderElement<ReceiptLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReceiptLocalDataSource create(Ref ref) {
    return localDs(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceiptLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceiptLocalDataSource>(value),
    );
  }
}

String _$localDsHash() => r'1d4548bbad4cba24213e2f8e0ccbdc8e2420c9ab';

@ProviderFor(ocrService)
const ocrServiceProvider = OcrServiceProvider._();

final class OcrServiceProvider
    extends $FunctionalProvider<OcrService, OcrService, OcrService>
    with $Provider<OcrService> {
  const OcrServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ocrServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ocrServiceHash();

  @$internal
  @override
  $ProviderElement<OcrService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OcrService create(Ref ref) {
    return ocrService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OcrService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OcrService>(value),
    );
  }
}

String _$ocrServiceHash() => r'bcadf8cc9579074ebaa310d69ee4a2a8dcc9d972';

@ProviderFor(receiptParser)
const receiptParserProvider = ReceiptParserProvider._();

final class ReceiptParserProvider
    extends $FunctionalProvider<ReceiptParser, ReceiptParser, ReceiptParser>
    with $Provider<ReceiptParser> {
  const ReceiptParserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receiptParserProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receiptParserHash();

  @$internal
  @override
  $ProviderElement<ReceiptParser> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReceiptParser create(Ref ref) {
    return receiptParser(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceiptParser value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceiptParser>(value),
    );
  }
}

String _$receiptParserHash() => r'631332feb0684cd85281e246bc8b17630ff1ab1f';

@ProviderFor(receiptRepository)
const receiptRepositoryProvider = ReceiptRepositoryProvider._();

final class ReceiptRepositoryProvider
    extends
        $FunctionalProvider<
          ReceiptRepositoryImpl,
          ReceiptRepositoryImpl,
          ReceiptRepositoryImpl
        >
    with $Provider<ReceiptRepositoryImpl> {
  const ReceiptRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receiptRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receiptRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReceiptRepositoryImpl> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReceiptRepositoryImpl create(Ref ref) {
    return receiptRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceiptRepositoryImpl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceiptRepositoryImpl>(value),
    );
  }
}

String _$receiptRepositoryHash() => r'dfc0cf8e41280a9b180576ce0f83add7efda7290';

@ProviderFor(getReceipts)
const getReceiptsProvider = GetReceiptsProvider._();

final class GetReceiptsProvider
    extends $FunctionalProvider<GetReceipts, GetReceipts, GetReceipts>
    with $Provider<GetReceipts> {
  const GetReceiptsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getReceiptsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getReceiptsHash();

  @$internal
  @override
  $ProviderElement<GetReceipts> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetReceipts create(Ref ref) {
    return getReceipts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetReceipts value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetReceipts>(value),
    );
  }
}

String _$getReceiptsHash() => r'53c19a805dbb764ad2320fb2cf2b9b90787571e2';

@ProviderFor(getReceiptById)
const getReceiptByIdProvider = GetReceiptByIdProvider._();

final class GetReceiptByIdProvider
    extends $FunctionalProvider<GetReceiptById, GetReceiptById, GetReceiptById>
    with $Provider<GetReceiptById> {
  const GetReceiptByIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getReceiptByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getReceiptByIdHash();

  @$internal
  @override
  $ProviderElement<GetReceiptById> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetReceiptById create(Ref ref) {
    return getReceiptById(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetReceiptById value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetReceiptById>(value),
    );
  }
}

String _$getReceiptByIdHash() => r'1184167f384c38814596c957d5665f1b9ef3bcc6';

@ProviderFor(httpClient)
const httpClientProvider = HttpClientProvider._();

final class HttpClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  const HttpClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'httpClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$httpClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return httpClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$httpClientHash() => r'c3059b8a3c3b12b17f4e5e9e0db07e714fa9de98';

@ProviderFor(aiBaseUrl)
const aiBaseUrlProvider = AiBaseUrlProvider._();

final class AiBaseUrlProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  const AiBaseUrlProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aiBaseUrlProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aiBaseUrlHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return aiBaseUrl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$aiBaseUrlHash() => r'83803ae45599e13bee955bc348052d9599da4ec0';

@ProviderFor(receiptAiService)
const receiptAiServiceProvider = ReceiptAiServiceProvider._();

final class ReceiptAiServiceProvider
    extends
        $FunctionalProvider<
          ReceiptAiService,
          ReceiptAiService,
          ReceiptAiService
        >
    with $Provider<ReceiptAiService> {
  const ReceiptAiServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receiptAiServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receiptAiServiceHash();

  @$internal
  @override
  $ProviderElement<ReceiptAiService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReceiptAiService create(Ref ref) {
    return receiptAiService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceiptAiService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceiptAiService>(value),
    );
  }
}

String _$receiptAiServiceHash() => r'b601a690572c34ff62547a011f39bf6e4784b63d';

@ProviderFor(scanAndAddReceipt)
const scanAndAddReceiptProvider = ScanAndAddReceiptProvider._();

final class ScanAndAddReceiptProvider
    extends
        $FunctionalProvider<
          ScanAndAddReceipt,
          ScanAndAddReceipt,
          ScanAndAddReceipt
        >
    with $Provider<ScanAndAddReceipt> {
  const ScanAndAddReceiptProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scanAndAddReceiptProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scanAndAddReceiptHash();

  @$internal
  @override
  $ProviderElement<ScanAndAddReceipt> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ScanAndAddReceipt create(Ref ref) {
    return scanAndAddReceipt(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScanAndAddReceipt value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScanAndAddReceipt>(value),
    );
  }
}

String _$scanAndAddReceiptHash() => r'd0bf670177431e5a7170a82e62455fbf1c7962a2';

/// ---------- Controller (estado de UI) ----------
/// Usamos Notifier<List<Receipt>> para lista reactiva.
/// build() provee el estado inicial (lista en memoria).

@ProviderFor(ReceiptsController)
const receiptsControllerProvider = ReceiptsControllerProvider._();

/// ---------- Controller (estado de UI) ----------
/// Usamos Notifier<List<Receipt>> para lista reactiva.
/// build() provee el estado inicial (lista en memoria).
final class ReceiptsControllerProvider
    extends $NotifierProvider<ReceiptsController, List<Receipt>> {
  /// ---------- Controller (estado de UI) ----------
  /// Usamos Notifier<List<Receipt>> para lista reactiva.
  /// build() provee el estado inicial (lista en memoria).
  const ReceiptsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receiptsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receiptsControllerHash();

  @$internal
  @override
  ReceiptsController create() => ReceiptsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Receipt> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Receipt>>(value),
    );
  }
}

String _$receiptsControllerHash() =>
    r'292cb2e22eb907995dc86fb1c09632ed9a788421';

/// ---------- Controller (estado de UI) ----------
/// Usamos Notifier<List<Receipt>> para lista reactiva.
/// build() provee el estado inicial (lista en memoria).

abstract class _$ReceiptsController extends $Notifier<List<Receipt>> {
  List<Receipt> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Receipt>, List<Receipt>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Receipt>, List<Receipt>>,
              List<Receipt>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

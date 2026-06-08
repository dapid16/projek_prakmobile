import 'package:get/get.dart';

import 'package:jogjasplorasi/data/services/currency_remote_datasource.dart';

class ConverterController extends GetxController {
  ConverterController({CurrencyRemoteDataSource? currencyRemoteDataSource})
      : _currencyRemoteDataSource =
            currencyRemoteDataSource ?? Get.find<CurrencyRemoteDataSource>();

  final CurrencyRemoteDataSource _currencyRemoteDataSource;

  final selectedMode = 'currency'.obs;
  final sourceCurrency = 'USD'.obs;
  final targetCurrency = 'IDR'.obs;
  final amountValue = '1'.obs;
  final convertedResult = 0.0.obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();
  final exchangeRates = <String, double>{}.obs;
  final lastRefreshTime = Rxn<DateTime>();
  final fromFallback = false.obs;

  List<String> get currencies {
    final codes = exchangeRates.keys.where((code) => code.length == 3).toList()
      ..sort();
    return codes.isEmpty ? const ['USD', 'IDR'] : codes;
  }

  bool get hasRates => exchangeRates.isNotEmpty;

  String get formattedResult => formatValue(convertedResult.value);

  String get rateText {
    final from = sourceCurrency.value;
    final to = targetCurrency.value;
    final fromRate = _rateFor(from);
    final toRate = _rateFor(to);
    final ratio = fromRate == 0 ? 0.0 : toRate / fromRate;
    return '1 $from ≈ ${formatValue(ratio)} $to • ${currencies.length} mata uang tersedia';
  }

  String get updateLabel {
    final updatedAt = lastRefreshTime.value;
    final time = updatedAt == null
        ? 'belum diketahui'
        : '${updatedAt.hour.toString().padLeft(2, '0')}:${updatedAt.minute.toString().padLeft(2, '0')}';
    final source = fromFallback.value ? 'mode offline' : 'data terbaru';
    return '$rateText\nDiperbarui $time • $source';
  }

  @override
  void onInit() {
    super.onInit();
    loadRates();
  }

  Future<void> loadRates({bool forceRefresh = false}) async {
    if (isLoading.value) return;

    isLoading.value = true;
    errorMessage.value = null;

    try {
      final result = await _currencyRemoteDataSource.fetchRates(
          forceRefresh: forceRefresh);
      exchangeRates.assignAll(result.rates);
      lastRefreshTime.value = result.updatedAt;
      fromFallback.value = result.fromFallback;
      _normalizeCurrencies();
      convert();
    } catch (_) {
      errorMessage.value =
          'Currency data belum bisa dimuat. Coba cek koneksi internet.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshRates() => loadRates(forceRefresh: true);

  void setMode(String mode) {
    selectedMode.value = mode == 'time' ? 'time' : 'currency';
  }

  void setSourceCurrency(String code) {
    sourceCurrency.value = code;
    if (sourceCurrency.value == targetCurrency.value && currencies.length > 1) {
      targetCurrency.value =
          currencies.firstWhere((currency) => currency != sourceCurrency.value);
    }
    convert();
  }

  void setTargetCurrency(String code) {
    targetCurrency.value = code;
    if (targetCurrency.value == sourceCurrency.value && currencies.length > 1) {
      sourceCurrency.value =
          currencies.firstWhere((currency) => currency != targetCurrency.value);
    }
    convert();
  }

  void setAmount(String value) {
    amountValue.value = value;
    convert();
  }

  void convert() {
    final amount =
        double.tryParse(amountValue.value.replaceAll(',', '.')) ?? 0.0;
    final fromRate = _rateFor(sourceCurrency.value);
    final toRate = _rateFor(targetCurrency.value);
    convertedResult.value = fromRate == 0 ? 0.0 : amount / fromRate * toRate;
  }

  void swapCurrencies() {
    final previous = sourceCurrency.value;
    sourceCurrency.value = targetCurrency.value;
    targetCurrency.value = previous;
    convert();
  }

  String formatValue(double value) {
    if (value >= 1000000) return value.toStringAsFixed(0);
    if (value >= 1000) return value.toStringAsFixed(2);
    if (value >= 1) return value.toStringAsFixed(2);
    return value.toStringAsFixed(4);
  }

  double _rateFor(String code) => exchangeRates[code] ?? 1;

  void _normalizeCurrencies() {
    final codes = currencies;
    if (!codes.contains(sourceCurrency.value)) {
      sourceCurrency.value = codes.first;
    }
    if (!codes.contains(targetCurrency.value)) {
      targetCurrency.value = codes.contains('IDR') ? 'IDR' : codes.last;
    }
    if (sourceCurrency.value == targetCurrency.value && codes.length > 1) {
      targetCurrency.value =
          codes.firstWhere((code) => code != sourceCurrency.value);
    }
  }
}

/// Payment card metadata stored inside the encrypted vault.
///
/// Only the data the user enters is stored. Nothing is validated against a
/// network and the card number is never sent anywhere.
class CardData {
  CardData({
    this.holderName = '',
    this.number = '',
    this.expiryMonth = '',
    this.expiryYear = '',
    this.securityCode = '',
    this.pin = '',
    this.brand = '',
  });

  String holderName;
  String number;
  String expiryMonth;
  String expiryYear;
  String securityCode;
  String pin;

  /// Optional label such as Visa, Mastercard, Amex or a bank name.
  String brand;

  bool get isValid => number.trim().isNotEmpty || holderName.trim().isNotEmpty;

  /// A masked number suitable for list subtitles, never the full number.
  String get maskedNumber {
    final digits = number.replaceAll(RegExp(r'\s+'), '');
    if (digits.isEmpty) return '';
    if (digits.length <= 4) return digits;
    final tail = digits.substring(digits.length - 4);
    return '•••• $tail';
  }

  String get expiryLabel {
    final m = expiryMonth.trim();
    final y = expiryYear.trim();
    if (m.isEmpty && y.isEmpty) return '';
    final mm = m.padLeft(2, '0');
    if (y.isEmpty) return mm;
    final yy = y.length == 4 ? y.substring(2) : y;
    return '$mm/$yy';
  }

  String get network {
    final b = brand.trim();
    if (b.isNotEmpty) return b;
    final digits = number.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return 'Card';
    if (digits.startsWith('4')) return 'Visa';
    if (RegExp(r'^(5[1-5])').hasMatch(digits) ||
        RegExp(r'^(2[2-7])').hasMatch(digits)) {
      return 'Mastercard';
    }
    if (RegExp(r'^3[47]').hasMatch(digits)) return 'American Express';
    if (RegExp(r'^3(?:0[0-5]|[68])').hasMatch(digits)) return 'Diners Club';
    if (RegExp(r'^6(?:011|5)').hasMatch(digits)) return 'Discover';
    if (RegExp(r'^(?:2131|1800|35)').hasMatch(digits)) return 'JCB';
    return 'Card';
  }

  CardData copy() => CardData(
    holderName: holderName,
    number: number,
    expiryMonth: expiryMonth,
    expiryYear: expiryYear,
    securityCode: securityCode,
    pin: pin,
    brand: brand,
  );

  Map<String, dynamic> toJson() => {
    'holderName': holderName,
    'number': number,
    'expiryMonth': expiryMonth,
    'expiryYear': expiryYear,
    'securityCode': securityCode,
    'pin': pin,
    'brand': brand,
  };

  factory CardData.fromJson(Map<String, dynamic> json) {
    return CardData(
      holderName: json['holderName'] as String? ?? '',
      number: json['number'] as String? ?? '',
      expiryMonth: json['expiryMonth'] as String? ?? '',
      expiryYear: json['expiryYear'] as String? ?? '',
      securityCode: json['securityCode'] as String? ?? '',
      pin: json['pin'] as String? ?? '',
      brand: json['brand'] as String? ?? '',
    );
  }
}

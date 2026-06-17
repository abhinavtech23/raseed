/// App-wide constants for Raseed
class AppConstants {
  AppConstants._();

  static const String appName = 'Raseed';
  static const String appTagline = 'Professional Invoicing for Indian Business';
  static const String appVersion = '1.0.0';

  // Free tier limits
  static const int freeDocumentLimit = 2;
  static const int freeProfileLimit = 1;

  // Default values
  static const String defaultCurrency = '₹';
  static const String defaultCurrencyCode = 'INR';
  static const double defaultGstPercent = 18.0;
  static const String defaultInvoicePrefix = 'INV';
  static const String defaultQuotationPrefix = 'QT';
  static const String defaultProformaPrefix = 'PI';

  // Security
  static const int pinLength = 4;
  static const List<int> autoLockTimeouts = [1, 2, 5, 15, 0]; // 0 = never

  // Privacy notice
  static const String privacyNotice =
      'Your invoices, client details, and business data never leave your device. '
      'Raseed stores all financial data in an encrypted local database using '
      'AES-256 encryption. Firebase is used only for login and subscription '
      'management — your invoice content is never transmitted to any server.';
}

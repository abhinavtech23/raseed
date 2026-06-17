/// Hive box name constants for Raseed
/// Each box stores a specific category of local data.
/// Multi-profile support: prefix box names with profile ID.
class HiveBoxes {
  HiveBoxes._();

  static const String businessProfile = 'business_profile';
  static const String clients = 'clients';
  static const String savedItems = 'saved_items';
  static const String documents = 'documents';
  static const String counters = 'counters';
  static const String settings = 'settings';

  /// Returns the box name prefixed with the given profile ID.
  /// Used for multi-profile data isolation.
  static String forProfile(String boxName, String profileId) {
    return '${profileId}_$boxName';
  }

  /// Type adapter IDs — must be unique across all Hive types
  static const int businessProfileTypeId = 0;
  static const int clientTypeId = 1;
  static const int savedItemTypeId = 2;
  static const int documentModelTypeId = 3;
  static const int lineItemTypeId = 4;
  static const int documentTypeEnumId = 5;
  static const int documentStatusEnumId = 6;
  static const int appSettingsTypeId = 7;
  static const int paymentModeEnumId = 8;
}

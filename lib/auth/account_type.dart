/// The two account types a visitor can choose when registering.
enum AccountType {
  customer('customer', 'Customer'),
  provider('provider', 'Provider');

  const AccountType(this.value, this.label);

  /// Value stored in Supabase (`profiles.account_type`).
  final String value;

  /// Text shown in the UI.
  final String label;

  /// Returns the matching type, or null when [value] is unknown.
  static AccountType? fromValue(String? value) {
    for (final AccountType type in AccountType.values) {
      if (type.value == value) {
        return type;
      }
    }
    return null;
  }
}

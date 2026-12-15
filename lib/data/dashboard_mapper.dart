import '../models/models.dart';

Dashboard dashboardFromJson(Map<String, dynamic> json, DateTime now) {
  final customer = json['customer'] as Map<String, dynamic>;
  final balance = json['balance'] as Map<String, dynamic>;
  final card = json['card'] as Map<String, dynamic>;
  final activity = json['activity'] as List;

  return Dashboard(
    customer: Customer(
      firstName: customer['firstName'] as String,
      lastName: customer['lastName'] as String,
      phone: customer['phone'] as String,
    ),

    balance: Money(balance['minor'] as int, balance['currency'] as String),
    card: PaymentCard(
      brand: card['brand'] as String,
      network: card['network'] as String,
      last4: card['last4'] as String,
      holder: card['holder'] as String,
      expiry: card['expiry'] as String,
    ),
    activity: [
      for (final item in activity)
        _activityFromJson(item as Map<String, dynamic>, now),
    ],
    updatedAt: now,
    identity: IdentityStatus.values.byName(json['identity'] as String),
  );
}

ActivityItem _activityFromJson(Map<String, dynamic> json, DateTime now) {
  final [hour, minute] = (json['time'] as String).split(':');
  final daysAgo = json['daysAgo'] as int;
  return ActivityItem(
    name: json['name'] as String,
    amount: Money(json['amountMinor'] as int, json['currency'] as String),
    at: DateTime(
      now.year,
      now.month,
      now.day - daysAgo,
      int.parse(hour),
      int.parse(minute),
    ),
    status: ActivityStatus.values.byName(json['status'] as String),
  );
}

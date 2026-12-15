class Money {
  const Money(this.minor, this.currency);
  final int minor;
  final String currency;
}

class Customer {
  const Customer({
    required this.firstName,
    required this.lastName,
    required this.phone,
  });
  final String firstName;
  final String lastName;
  final String phone;

  String get initials => '${firstName[0]}${lastName[0]}';
}

class PaymentCard {
  const PaymentCard({
    required this.brand,
    required this.network,
    required this.last4,
    required this.holder,
    required this.expiry,
  });
  final String brand;
  final String network;
  final String last4;
  final String holder;
  final String expiry;

  String get name => '$brand $network';
}

enum ActivityStatus {
  paid('Paid'),
  pending('Pending'),
  failed('Failed'),
  cancelled('Cancelled');

  const ActivityStatus(this.label);
  final String label;
}

class ActivityItem {
  const ActivityItem({
    required this.name,
    required this.amount,
    required this.at,
    required this.status,
  });
  final String name;
  final Money amount;
  final DateTime at;
  final ActivityStatus status;
}

enum IdentityStatus { notStarted, inReview, verified }

class Dashboard {
  const Dashboard({
    required this.customer,
    required this.balance,
    required this.card,
    required this.activity,
    required this.updatedAt,
    required this.identity,
  });
  final Customer customer;
  final Money balance;
  final PaymentCard card;
  final List<ActivityItem> activity;
  final DateTime updatedAt;
  final IdentityStatus identity;
}

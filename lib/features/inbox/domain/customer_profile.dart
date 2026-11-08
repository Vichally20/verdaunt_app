class CustomerOrder {
  const CustomerOrder({
    required this.title,
    required this.whenLabel,
    required this.amount,
    required this.paymentTag,
  });

  final String title;
  final String whenLabel;
  final int amount;
  final String paymentTag;
}

class CustomerProfile {
  const CustomerProfile({
    required this.name,
    required this.phone,
    required this.address,
    required this.points,
    required this.tier,
    required this.orders,
    this.verified = false,
  });

  final String name;
  final String phone;
  final String address;
  final int points;
  final String tier;
  final List<CustomerOrder> orders;
  final bool verified;
}

import 'package:flutter_test/flutter_test.dart';
import 'package:wrapp/models/models.dart';
import 'package:wrapp/shared/formatters.dart';

void main() {
  test('money keeps two decimals, groups thousands and shows the sign', () {
    expect(formatMoney(const Money(5, 'USD')), 'USD 0.05');
    expect(formatMoney(const Money(123456789, 'USD')), 'USD 1,234,567.89');
    expect(formatMoney(const Money(123456789, 'USD')), 'USD 1,234,567.89');
  });
}

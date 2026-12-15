import 'package:wrapp/models/models.dart';

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String _two(int n) => n.toString().padLeft(2, '0');

String formatMoney(Money money) {
  final sign = money.minor < 0 ? '-' : '';
  final value = money.minor.abs();
  final whole = (value ~/ 100).toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '$sign${money.currency} $whole.${_two(value % 100)}';
}

String formatWhen(DateTime at, DateTime now) {
  final time = '${_two(at.hour)}:${_two(at.minute)}';
  final days = DateTime.utc(
    now.year,
    now.month,
    now.day,
  ).difference(DateTime.utc(at.year, at.month, at.day)).inDays;
  if (days == 0) return 'Today, $time';
  if (days == 1) return 'Yesterday, $time';
  final year = at.year == now.year ? '' : ' ${at.year}';
  return '${at.day} ${_months[at.month - 1]}$year, $time';
}

String formatCountdown(int seconds) => '${seconds ~/ 60}:${_two(seconds % 60)}';

String maskPhone(String e164) {
  if (e164.length < 10) return e164;
  return '${e164.substring(0, 4)} ${e164.substring(4, 6)} *** '
      '${e164.substring(e164.length - 4)}';
}

String initialsOf(String name) => name
    .split(' ')
    .where((part) => part.isNotEmpty)
    .take(2)
    .map((part) => part[0].toUpperCase())
    .join();

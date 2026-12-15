import 'dart:convert';
import 'dart:io';
import 'dart:math';

const _seed = 4417;
const _count = 1000;

const _firstNames = [
  'Tariro', 'Farai', 'Chipo', 'Tendai', 'Nyasha', 'Kudzai', //
  'Rumbidzai', 'Tatenda', 'Anesu', 'Munashe', 'Ropafadzo', 'Takudzwa',
  'Vimbai', 'Simba', 'Thandiwe', 'Sipho', 'Nomsa', 'Blessing',
];

const _lastNames = [
  'Moyo', 'Ncube', 'Dube', 'Sibanda', 'Mutasa', 'Chirwa', //
  'Banda', 'Ndlovu', 'Phiri', 'Mpofu', 'Gumbo', 'Marufu',
];

void main() {
  File('assets/data/dashboard.json')
    ..createSync(recursive: true)
    ..writeAsStringSync(jsonEncode(_dashboard()));
}

Map<String, Object> _dashboard() => {
  'identity': 'notStarted',
  'customer': {
    'firstName': 'Rudo',
    'lastName': 'Moyo',
    'phone': '+263771234567',
  },
  'balance': {'currency': 'USD', 'minor': 124050},
  'card': {
    'brand': 'Copay',
    'network': 'Visa',
    'last4': '4417',
    'holder': 'Rudo Moyo',
    'expiry': '08/29',
  },
  'activity': _activity(Random(_seed)),
};

List<Map<String, Object>> _activity(Random random) {
  String pick(List<String> list) => list[random.nextInt(list.length)];
  final rows = [_row(0, 'Tariro M.', 10000, 0, '08:12', 'pending')];
  var minutesBack = 24 * 60 + 20 * 60;
  for (var i = 1; i < _count; i++) {
    minutesBack += 20 + random.nextInt(480);
    final status = _status(random.nextInt(100));
    final minuteOfDay = 1439 - minutesBack % 1440;
    rows.add(
      _row(
        i,
        '${pick(_firstNames)} ${pick(_lastNames)[0]}.',
        (1 + random.nextInt(600)) * 250, // cents, in steps of 2.50
        minutesBack ~/ 1440,
        '${_two(minuteOfDay ~/ 60)}:${_two(minuteOfDay % 60)}',
        status,
      ),
    );
  }
  return rows;
}

String _status(int roll) => switch (roll) {
  < 82 => 'paid',
  < 88 => 'pending',
  < 95 => 'failed',
  _ => 'cancelled',
};

Map<String, Object> _row(
  int index,
  String name,
  int amountMinor,
  int daysAgo,
  String time,
  String status,
) => {
  'id': 'a$index',
  'name': name,
  'amountMinor': amountMinor,
  'currency': 'USD',
  'daysAgo': daysAgo,
  'time': time,
  'status': status,
};

String _two(int n) => n.toString().padLeft(2, '0');

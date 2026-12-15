import 'package:wrapp/data/dashboard_repository.dart';
import 'package:wrapp/models/models.dart';

class FailureSwitch {
  bool _armed = false;
  void failNext() => _armed = true;
  bool consume() {
    final armed = _armed;
    _armed = false;
    return armed;
  }
}

class SwitchableRepository implements DashboardRepository {
  SwitchableRepository(this.inner, this.failures);
  final DashboardRepository inner;
  final FailureSwitch failures;

  @override
  Future<Dashboard> fetch() async {
    final data = await inner.fetch();
    if (failures.consume()) throw Exception('Demo failure');
    return data;
  }
}

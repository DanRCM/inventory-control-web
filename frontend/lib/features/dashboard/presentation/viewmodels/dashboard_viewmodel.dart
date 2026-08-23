import 'package:dart_mappable/dart_mappable.dart';

part 'dashboard_viewmodel.mapper.dart';

@MappableClass()
class DashboardViewModel with DashboardViewModelMappable {
  const DashboardViewModel({
    this.isLoading = false,
  });

  final bool isLoading;
}

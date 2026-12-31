import 'package:equatable/equatable.dart';

class AppUpdateEntity extends Equatable {
  final bool updateRequired;
  final String latestVersion;
  final String updateUrl;

  const AppUpdateEntity({
    required this.updateRequired,
    this.latestVersion = '',
    this.updateUrl = '',
  });

  @override
  List<Object?> get props => [updateRequired, latestVersion, updateUrl];
}

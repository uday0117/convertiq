import 'package:convertiq/core/base/use_case.dart';
import 'package:convertiq/domain/entities/app_info.dart';
import 'package:convertiq/domain/repositories/app_repository.dart';

/// Retrieves application metadata.
///
/// Business logic will be added here as features are implemented.
class GetAppInfoUseCase implements UseCase<AppInfo, NoParams> {
  GetAppInfoUseCase(this._repository);

  final AppRepository _repository;

  @override
  Future<AppInfo> call(NoParams params) => _repository.getAppInfo();
}

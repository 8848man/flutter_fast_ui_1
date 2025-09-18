import 'package:flutter_fast_ui_1/async_loading_clean/data/repositories/external_server_impl.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/domain/entities/interact_entity.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/domain/usecases/interact_server_usecase.dart';

class InteractServerUsecaseImpl implements InteractServerUsecase {
  final repository = ExternalServerRepositoryImpl();
  @override
  Future<InteractEntity> exicute(InteractEntity data) async {
    return await repository.interactServer(data);
  }
}

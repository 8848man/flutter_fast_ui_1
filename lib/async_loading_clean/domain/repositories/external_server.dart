import 'package:flutter_fast_ui_1/async_loading_clean/domain/entities/interact_entity.dart';

abstract class ExternalServerRepository {
  Future<InteractEntity> interactServer(InteractEntity data);
}

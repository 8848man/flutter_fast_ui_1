import 'package:flutter_fast_ui_1/async_loading_clean/data/dto/server_dto.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/domain/entities/interact_entity.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/domain/repositories/external_server.dart';

class ExternalServerRepositoryImpl implements ExternalServerRepository {
  @override
  Future<InteractEntity> interactServer(InteractEntity data) async {
    final ServerDto dto = data.toDto();

    // data의 duration을 서버 딜레이로 가정하고 데이터 보내기
    return Future.delayed(
        Duration(seconds: dto.duration), () => dto.toEntity());
  }
}

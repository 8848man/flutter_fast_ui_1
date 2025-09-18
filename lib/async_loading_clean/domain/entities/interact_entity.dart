import 'package:flutter_fast_ui_1/async_loading_clean/data/dto/server_dto.dart';

class InteractEntity {
  final String dataString;
  final int duration;

  InteractEntity({
    required this.dataString,
    required this.duration,
  });

  /// Entity → DTO 변환
  ServerDto toDto() {
    return ServerDto(
      data: dataString,
      duration: duration,
    );
  }

  /// DTO → Entity 변환
  factory InteractEntity.fromDto(ServerDto dto) {
    return InteractEntity(
      dataString: dto.data,
      duration: dto.duration,
    );
  }
}

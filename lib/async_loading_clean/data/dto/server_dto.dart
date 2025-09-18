import 'package:flutter_fast_ui_1/async_loading_clean/domain/entities/interact_entity.dart';

class ServerDto {
  final String data;
  final int duration;

  ServerDto({
    required this.data,
    required this.duration,
  });

  /// DTO → Entity 변환
  InteractEntity toEntity() {
    return InteractEntity(
      dataString: data,
      duration: duration,
    );
  }

  /// Entity → DTO 변환
  factory ServerDto.fromEntity(InteractEntity entity) {
    return ServerDto(
      data: entity.dataString,
      duration: entity.duration,
    );
  }
}

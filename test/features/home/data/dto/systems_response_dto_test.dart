import 'package:flutter_test/flutter_test.dart';
import 'package:sadeema_task/features/home/data/dto/systems_response_dto.dart';

void main() {
  group('SystemsResponseDto', () {
    test('should create SystemsResponseDto from JSON correctly', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "نظام التعليم العام",
            "img": null,
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-05-06T09:37:43.000000Z",
            "stages": [
              {
                "id": 1,
                "name": "المرحلة الابتدائية",
                "img": null,
                "end_year": "2026-06-27",
                "system_id": 1,
                "created_at": "2024-05-03 11:57 PM",
                "updated_at": "2024-09-10T22:06:36.000000Z"
              },
              {
                "id": 2,
                "name": "المرحلة المتوسطة",
                "img": null,
                "end_year": "2026-06-27",
                "system_id": 1,
                "created_at": "2024-05-03 11:57 PM",
                "updated_at": "2024-09-10T22:06:17.000000Z"
              }
            ]
          },
          {
            "id": 2,
            "name": "نظام تحفيظ القرآن الكريم",
            "img": null,
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-05-06T09:37:24.000000Z",
            "stages": [
              {
                "id": 4,
                "name": "المرحلة الابتدائية",
                "img": null,
                "end_year": "2026-06-27",
                "system_id": 2,
                "created_at": "2024-05-03 11:57 PM",
                "updated_at": "2024-09-10T22:05:57.000000Z"
              }
            ]
          }
        ]
      };

      // Act
      final dto = SystemsResponseDto.fromJson(json);

      // Assert
      expect(dto.status, true);
      expect(dto.message, null);
      expect(dto.errors, null);
      expect(dto.data, isNotNull);
      expect(dto.data!.length, 2);
      
      // Check first system
      final firstSystem = dto.data![0];
      expect(firstSystem.id, 1);
      expect(firstSystem.name, "نظام التعليم العام");
      expect(firstSystem.stages, isNotNull);
      expect(firstSystem.stages!.length, 2);
      
      // Check first stage of first system
      final firstStage = firstSystem.stages![0];
      expect(firstStage.id, 1);
      expect(firstStage.name, "المرحلة الابتدائية");
      expect(firstStage.endYear, "2026-06-27");
      expect(firstStage.systemId, 1);
    });

    test('should convert to entities correctly', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "نظام التعليم العام",
            "img": null,
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-05-06T09:37:43.000000Z",
            "stages": [
              {
                "id": 1,
                "name": "المرحلة الابتدائية",
                "img": null,
                "end_year": "2026-06-27",
                "system_id": 1,
                "created_at": "2024-05-03 11:57 PM",
                "updated_at": "2024-09-10T22:06:36.000000Z"
              }
            ]
          }
        ]
      };

      // Act
      final dto = SystemsResponseDto.fromJson(json);
      final systems = dto.toEntities();

      // Assert
      expect(systems.length, 1);
      
      final system = systems[0];
      expect(system.id, 1);
      expect(system.name, "نظام التعليم العام");
      expect(system.stages.length, 1);
      
      final stage = system.stages[0];
      expect(stage.id, 1);
      expect(stage.name, "المرحلة الابتدائية");
      expect(stage.endYear, "2026-06-27");
      expect(stage.systemId, 1);
    });

    test('should handle failed response correctly', () {
      // Arrange
      final json = {
        "status": false,
        "message": "Failed to load systems",
        "errors": null,
        "data": null
      };

      // Act
      final dto = SystemsResponseDto.fromJson(json);

      // Assert
      expect(dto.status, false);
      expect(dto.message, "Failed to load systems");
      expect(dto.data, null);
    });

    test('should handle empty stages correctly', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "نظام التعليم العام",
            "img": null,
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-05-06T09:37:43.000000Z",
            "stages": []
          }
        ]
      };

      // Act
      final dto = SystemsResponseDto.fromJson(json);
      final systems = dto.toEntities();

      // Assert
      expect(systems.length, 1);
      expect(systems[0].stages.length, 0);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:sadeema_task/features/home/data/dto/paths_response_dto.dart';
import 'package:sadeema_task/features/home/domain/entities/hierarchy.dart';

void main() {
  group('PathsResponseDto', () {
    test('should parse JSON correctly with empty data', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": []
      };

      // Act
      final dto = PathsResponseDto.fromJson(json);

      // Assert
      expect(dto.status, true);
      expect(dto.message, null);
      expect(dto.errors, null);
      expect(dto.data, isNotNull);
      expect(dto.data!.length, 0);
    });

    test('should parse JSON correctly with paths data', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "Science Track"
          },
          {
            "id": 2,
            "name": "Arts Track"
          }
        ]
      };

      // Act
      final dto = PathsResponseDto.fromJson(json);

      // Assert
      expect(dto.status, true);
      expect(dto.message, null);
      expect(dto.errors, null);
      expect(dto.data, isNotNull);
      expect(dto.data!.length, 2);

      // Check first path
      final firstPath = dto.data![0];
      expect(firstPath.id, 1);
      expect(firstPath.name, "Science Track");

      // Check second path
      final secondPath = dto.data![1];
      expect(secondPath.id, 2);
      expect(secondPath.name, "Arts Track");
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
            "name": "Science Track"
          }
        ]
      };

      // Act
      final dto = PathsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(entities.length, 1);
      expect(entities[0], isA<PathTrack>());
      
      final path = entities[0];
      expect(path.id, 1);
      expect(path.name, "Science Track");
    });

    test('should handle empty data array', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": []
      };

      // Act
      final dto = PathsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(dto.status, true);
      expect(dto.data, isNotNull);
      expect(dto.data!.length, 0);
      expect(entities.length, 0);
    });

    test('should handle null data', () {
      // Arrange
      final json = {
        "status": false,
        "message": "No paths found",
        "errors": null,
        "data": null
      };

      // Act
      final dto = PathsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(dto.status, false);
      expect(dto.message, "No paths found");
      expect(dto.data, null);
      expect(entities.length, 0);
    });

    test('should handle multiple paths', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "Science Track"
          },
          {
            "id": 2,
            "name": "Arts Track"
          },
          {
            "id": 3,
            "name": "Commerce Track"
          }
        ]
      };

      // Act
      final dto = PathsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(entities.length, 3);
      expect(entities[0].name, "Science Track");
      expect(entities[1].name, "Arts Track");
      expect(entities[2].name, "Commerce Track");
    });
  });
}

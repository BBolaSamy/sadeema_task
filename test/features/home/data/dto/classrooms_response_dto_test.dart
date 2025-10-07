import 'package:flutter_test/flutter_test.dart';
import 'package:sadeema_task/features/home/data/dto/classrooms_response_dto.dart';
import 'package:sadeema_task/features/home/domain/entities/hierarchy.dart';

void main() {
  group('ClassroomsResponseDto', () {
    test('should parse JSON correctly', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "الصف الأول الابتدائي",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 1,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:33:32.000000Z"
          },
          {
            "id": 2,
            "name": "الصف الثاني الابتدائي",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 1,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:33:30.000000Z"
          }
        ]
      };

      // Act
      final dto = ClassroomsResponseDto.fromJson(json);

      // Assert
      expect(dto.status, true);
      expect(dto.message, null);
      expect(dto.errors, null);
      expect(dto.data, isNotNull);
      expect(dto.data!.length, 2);

      // Check first classroom
      final firstClassroom = dto.data![0];
      expect(firstClassroom.id, 1);
      expect(firstClassroom.name, "الصف الأول الابتدائي");
      expect(firstClassroom.img, null);
      expect(firstClassroom.discount, null);
      expect(firstClassroom.systemId, 1);
      expect(firstClassroom.stageId, 1);
      expect(firstClassroom.paths, []);
      expect(firstClassroom.createdAt, "2024-05-03T20:57:37.000000Z");
      expect(firstClassroom.updatedAt, "2024-12-27T18:33:32.000000Z");

      // Check second classroom
      final secondClassroom = dto.data![1];
      expect(secondClassroom.id, 2);
      expect(secondClassroom.name, "الصف الثاني الابتدائي");
      expect(secondClassroom.systemId, 1);
      expect(secondClassroom.stageId, 1);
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
            "name": "الصف الأول الابتدائي",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 1,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:33:32.000000Z"
          }
        ]
      };

      // Act
      final dto = ClassroomsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(entities.length, 1);
      expect(entities[0], isA<Classroom>());
      
      final classroom = entities[0];
      expect(classroom.id, 1);
      expect(classroom.name, "الصف الأول الابتدائي");
      expect(classroom.img, null);
      expect(classroom.discount, null);
      expect(classroom.systemId, 1);
      expect(classroom.stageId, 1);
      expect(classroom.paths, []);
      expect(classroom.createdAt, "2024-05-03T20:57:37.000000Z");
      expect(classroom.updatedAt, "2024-12-27T18:33:32.000000Z");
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
      final dto = ClassroomsResponseDto.fromJson(json);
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
        "message": "No classrooms found",
        "errors": null,
        "data": null
      };

      // Act
      final dto = ClassroomsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(dto.status, false);
      expect(dto.message, "No classrooms found");
      expect(dto.data, null);
      expect(entities.length, 0);
    });

    test('should handle classroom with discount', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "الصف الأول الابتدائي",
            "img": "classroom_image.jpg",
            "discount": 10.5,
            "system_id": 1,
            "stage_id": 1,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:33:32.000000Z"
          }
        ]
      };

      // Act
      final dto = ClassroomsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(entities.length, 1);
      final classroom = entities[0];
      expect(classroom.img, "classroom_image.jpg");
      expect(classroom.discount, 10.5);
    });

    test('should handle classroom with paths', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "الصف الأول الابتدائي",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 1,
            "paths": [
              {"id": 1, "name": "Science Track"},
              {"id": 2, "name": "Arts Track"}
            ],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:33:32.000000Z"
          }
        ]
      };

      // Act
      final dto = ClassroomsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(entities.length, 1);
      final classroom = entities[0];
      expect(classroom.paths.length, 2);
      expect(classroom.paths[0], {"id": 1, "name": "Science Track"});
      expect(classroom.paths[1], {"id": 2, "name": "Arts Track"});
    });
  });
}

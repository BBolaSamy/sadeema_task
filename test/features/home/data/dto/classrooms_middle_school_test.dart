import 'package:flutter_test/flutter_test.dart';
import 'package:sadeema_task/features/home/data/dto/classrooms_response_dto.dart';
import 'package:sadeema_task/features/home/domain/entities/hierarchy.dart';

void main() {
  group('ClassroomsResponseDto - Middle School Test', () {
    test('should parse middle school classrooms JSON correctly', () {
      // Arrange - Exact JSON structure from user
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 7,
            "name": "الصف الأول المتوسط",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 2,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:32:00.000000Z"
          },
          {
            "id": 8,
            "name": "الصف الثاني المتوسط",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 2,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:31:57.000000Z"
          },
          {
            "id": 9,
            "name": "الصف الثالث المتوسط",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 2,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:31:53.000000Z"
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
      expect(dto.data!.length, 3);

      // Check first classroom (الصف الأول المتوسط)
      final firstClassroom = dto.data![0];
      expect(firstClassroom.id, 7);
      expect(firstClassroom.name, "الصف الأول المتوسط");
      expect(firstClassroom.img, null);
      expect(firstClassroom.discount, null);
      expect(firstClassroom.systemId, 1);
      expect(firstClassroom.stageId, 2);
      expect(firstClassroom.paths, []);
      expect(firstClassroom.createdAt, "2024-05-03T20:57:37.000000Z");
      expect(firstClassroom.updatedAt, "2024-12-27T18:32:00.000000Z");

      // Check second classroom (الصف الثاني المتوسط)
      final secondClassroom = dto.data![1];
      expect(secondClassroom.id, 8);
      expect(secondClassroom.name, "الصف الثاني المتوسط");
      expect(secondClassroom.systemId, 1);
      expect(secondClassroom.stageId, 2);
      expect(secondClassroom.updatedAt, "2024-12-27T18:31:57.000000Z");

      // Check third classroom (الصف الثالث المتوسط)
      final thirdClassroom = dto.data![2];
      expect(thirdClassroom.id, 9);
      expect(thirdClassroom.name, "الصف الثالث المتوسط");
      expect(thirdClassroom.systemId, 1);
      expect(thirdClassroom.stageId, 2);
      expect(thirdClassroom.updatedAt, "2024-12-27T18:31:53.000000Z");
    });

    test('should convert middle school classrooms to entities correctly', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 7,
            "name": "الصف الأول المتوسط",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 2,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:32:00.000000Z"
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
      expect(classroom.id, 7);
      expect(classroom.name, "الصف الأول المتوسط");
      expect(classroom.img, null);
      expect(classroom.discount, null);
      expect(classroom.systemId, 1);
      expect(classroom.stageId, 2);
      expect(classroom.paths, []);
      expect(classroom.createdAt, "2024-05-03T20:57:37.000000Z");
      expect(classroom.updatedAt, "2024-12-27T18:32:00.000000Z");
    });

    test('should handle all three middle school grades', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 7,
            "name": "الصف الأول المتوسط",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 2,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:32:00.000000Z"
          },
          {
            "id": 8,
            "name": "الصف الثاني المتوسط",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 2,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:31:57.000000Z"
          },
          {
            "id": 9,
            "name": "الصف الثالث المتوسط",
            "img": null,
            "discount": null,
            "system_id": 1,
            "stage_id": 2,
            "paths": [],
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2024-12-27T18:31:53.000000Z"
          }
        ]
      };

      // Act
      final dto = ClassroomsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(entities.length, 3);
      
      // Verify all three grades are present
      final gradeNames = entities.map((e) => e.name).toList();
      expect(gradeNames, contains("الصف الأول المتوسط"));
      expect(gradeNames, contains("الصف الثاني المتوسط"));
      expect(gradeNames, contains("الصف الثالث المتوسط"));
      
      // Verify all are middle school (stage_id: 2)
      for (final classroom in entities) {
        expect(classroom.stageId, 2);
        expect(classroom.systemId, 1);
        expect(classroom.paths, []);
      }
    });
  });
}

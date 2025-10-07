import 'package:flutter_test/flutter_test.dart';
import 'package:sadeema_task/features/home/data/dto/terms_response_dto.dart';
import 'package:sadeema_task/features/home/domain/entities/hierarchy.dart';

void main() {
  group('TermsResponseDto', () {
    test('should parse JSON correctly', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "الفصل الأول",
            "price": 354,
            "img": null,
            "term_num": 1,
            "system_id": 1,
            "stage_id": 1,
            "classroom_id": 1,
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2025-09-18T11:56:20.000000Z",
            "paths_count": 0
          },
          {
            "id": 3,
            "name": "الفصل الثاني",
            "price": 354,
            "img": null,
            "term_num": 2,
            "system_id": 1,
            "stage_id": 1,
            "classroom_id": 1,
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2025-09-18T11:56:20.000000Z",
            "paths_count": 0
          }
        ]
      };

      // Act
      final dto = TermsResponseDto.fromJson(json);

      // Assert
      expect(dto.status, true);
      expect(dto.message, null);
      expect(dto.errors, null);
      expect(dto.data, isNotNull);
      expect(dto.data!.length, 2);

      // Check first term
      final firstTerm = dto.data![0];
      expect(firstTerm.id, 1);
      expect(firstTerm.name, "الفصل الأول");
      expect(firstTerm.price, 354);
      expect(firstTerm.img, null);
      expect(firstTerm.termNum, 1);
      expect(firstTerm.systemId, 1);
      expect(firstTerm.stageId, 1);
      expect(firstTerm.classroomId, 1);
      expect(firstTerm.createdAt, "2024-05-03T20:57:37.000000Z");
      expect(firstTerm.updatedAt, "2025-09-18T11:56:20.000000Z");
      expect(firstTerm.pathsCount, 0);

      // Check second term
      final secondTerm = dto.data![1];
      expect(secondTerm.id, 3);
      expect(secondTerm.name, "الفصل الثاني");
      expect(secondTerm.termNum, 2);
      expect(secondTerm.price, 354);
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
            "name": "الفصل الأول",
            "price": 354,
            "img": null,
            "term_num": 1,
            "system_id": 1,
            "stage_id": 1,
            "classroom_id": 1,
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2025-09-18T11:56:20.000000Z",
            "paths_count": 0
          }
        ]
      };

      // Act
      final dto = TermsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(entities.length, 1);
      expect(entities[0], isA<Term>());
      
      final term = entities[0];
      expect(term.id, 1);
      expect(term.name, "الفصل الأول");
      expect(term.price, 354);
      expect(term.img, null);
      expect(term.termNum, 1);
      expect(term.systemId, 1);
      expect(term.stageId, 1);
      expect(term.classroomId, 1);
      expect(term.createdAt, "2024-05-03T20:57:37.000000Z");
      expect(term.updatedAt, "2025-09-18T11:56:20.000000Z");
      expect(term.pathsCount, 0);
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
      final dto = TermsResponseDto.fromJson(json);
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
        "message": "No terms found",
        "errors": null,
        "data": null
      };

      // Act
      final dto = TermsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(dto.status, false);
      expect(dto.message, "No terms found");
      expect(dto.data, null);
      expect(entities.length, 0);
    });

    test('should handle term with image', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": [
          {
            "id": 1,
            "name": "الفصل الأول",
            "price": 500,
            "img": "term_image.jpg",
            "term_num": 1,
            "system_id": 1,
            "stage_id": 1,
            "classroom_id": 1,
            "created_at": "2024-05-03T20:57:37.000000Z",
            "updated_at": "2025-09-18T11:56:20.000000Z",
            "paths_count": 2
          }
        ]
      };

      // Act
      final dto = TermsResponseDto.fromJson(json);
      final entities = dto.toEntities();

      // Assert
      expect(entities.length, 1);
      final term = entities[0];
      expect(term.price, 500);
      expect(term.img, "term_image.jpg");
      expect(term.pathsCount, 2);
    });
  });
}

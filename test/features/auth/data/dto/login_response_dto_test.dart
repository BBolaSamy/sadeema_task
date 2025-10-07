import 'package:flutter_test/flutter_test.dart';
import 'package:sadeema_task/features/auth/data/dto/login_response_dto.dart';

void main() {
  group('LoginResponseDto', () {
    test('should create LoginResponseDto from JSON correctly', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": {
          "token": "28093|53IH4DQaOP65gTDwVN2fiY6aGEXcfM8IYcMDRjbW1cd1dbf7",
          "login_data": {
            "id": 9929,
            "name": "Task test",
            "email": null,
            "is_vip": false,
            "references": 0,
            "points": 0,
            "attendance_weeks": 0,
            "phone": "01029535630",
            "phone_verified": 1,
            "country_code": null,
            "fake_number": 0,
            "type": "child",
            "gendar": "male",
            "mobile_id": "AP3A.240905.015.A2",
            "mobile_type": "apk",
            "img": null,
            "social_id": null,
            "username": "1340048358",
            "lock": "no",
            "lock_message": null,
            "system_id": 1,
            "stage_id": 1,
            "classroom_id": 1,
            "term_id": 1,
            "path_id": null,
            "institution_id": null,
            "created_at": "2025-09-19 12:14 AM",
            "updated_at": "2025-10-06T20:27:48.000000Z",
            "system": {
              "id": 1,
              "name": "نظام التعليم العام"
            },
            "stage": {
              "id": 1,
              "name": "المرحلة الابتدائية"
            },
            "classroom": {
              "id": 1,
              "name": "الصف الأول الابتدائي"
            },
            "term": {
              "id": 1,
              "name": "الفصل الأول"
            }
          }
        }
      };

      // Act
      final result = LoginResponseDto.fromJson(json);

      // Assert
      expect(result.status, true);
      expect(result.message, null);
      expect(result.errors, null);
      expect(result.data, isNotNull);
      expect(result.data!.token, "28093|53IH4DQaOP65gTDwVN2fiY6aGEXcfM8IYcMDRjbW1cd1dbf7");
      expect(result.data!.loginData.id, 9929);
      expect(result.data!.loginData.name, "Task test");
      expect(result.data!.loginData.phone, "01029535630");
      expect(result.data!.loginData.type, "child");
      expect(result.data!.loginData.systemId, 1);
      expect(result.data!.loginData.stageId, 1);
      expect(result.data!.loginData.classroomId, 1);
      expect(result.data!.loginData.termId, 1);
      expect(result.data!.loginData.pathId, null);
    });

    test('should convert to User entity correctly', () {
      // Arrange
      final json = {
        "status": true,
        "message": null,
        "errors": null,
        "data": {
          "token": "28093|53IH4DQaOP65gTDwVN2fiY6aGEXcfM8IYcMDRjbW1cd1dbf7",
          "login_data": {
            "id": 9929,
            "name": "Task test",
            "email": null,
            "is_vip": false,
            "references": 0,
            "points": 0,
            "attendance_weeks": 0,
            "phone": "01029535630",
            "phone_verified": 1,
            "country_code": null,
            "fake_number": 0,
            "type": "child",
            "gendar": "male",
            "mobile_id": "AP3A.240905.015.A2",
            "mobile_type": "apk",
            "img": null,
            "social_id": null,
            "username": "1340048358",
            "lock": "no",
            "lock_message": null,
            "system_id": 1,
            "stage_id": 1,
            "classroom_id": 1,
            "term_id": 1,
            "path_id": null,
            "institution_id": null,
            "created_at": "2025-09-19 12:14 AM",
            "updated_at": "2025-10-06T20:27:48.000000Z",
            "system": {
              "id": 1,
              "name": "نظام التعليم العام"
            },
            "stage": {
              "id": 1,
              "name": "المرحلة الابتدائية"
            },
            "classroom": {
              "id": 1,
              "name": "الصف الأول الابتدائي"
            },
            "term": {
              "id": 1,
              "name": "الفصل الأول"
            }
          }
        }
      };

      // Act
      final responseDto = LoginResponseDto.fromJson(json);
      final user = responseDto.toEntity();

      // Assert
      expect(user.id, 9929);
      expect(user.name, "Task test");
      expect(user.token, "28093|53IH4DQaOP65gTDwVN2fiY6aGEXcfM8IYcMDRjbW1cd1dbf7");
      expect(user.email, null);
      expect(user.phone, "01029535630");
      expect(user.type, "child");
      expect(user.systemId, 1);
      expect(user.stageId, 1);
      expect(user.classroomId, 1);
      expect(user.termId, 1);
      expect(user.pathId, null);
    });

    test('should handle failed login response', () {
      // Arrange
      final json = {
        "status": false,
        "message": "Invalid credentials",
        "errors": null,
        "data": null
      };

      // Act
      final result = LoginResponseDto.fromJson(json);

      // Assert
      expect(result.status, false);
      expect(result.message, "Invalid credentials");
      expect(result.data, null);
    });
  });
}

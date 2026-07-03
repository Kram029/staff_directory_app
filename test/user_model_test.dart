// test/user_model_test.dart
//
// Unit test for UserModel.fromJson (Part F: Unit Testing Activity)

import 'package:flutter_test/flutter_test.dart';
import 'package:staff_directory_app/models/user_model.dart';

void main() {
  test('UserModel.fromJson converts JSON into UserModel object', () {
    final json = {
      'id': 1,
      'name': 'Leanne Graham',
      'email': 'Sincere@april.biz',
      'phone': '1-770-736-8031 x56442',
      'website': 'hildegard.org',
    };

    final user = UserModel.fromJson(json);

    expect(user.id, 1);
    expect(user.name, 'Leanne Graham');
    expect(user.email, 'Sincere@april.biz');
    expect(user.phone, '1-770-736-8031 x56442');
    expect(user.website, 'hildegard.org');
  });

  test('UserModel.fromJson handles missing optional fields gracefully', () {
    final json = {
      'id': 2,
      'name': 'Ervin Howell',
      'email': 'Shanna@melissa.tv',
    };

    final user = UserModel.fromJson(json);

    expect(user.id, 2);
    expect(user.name, 'Ervin Howell');
    expect(user.phone, '');
    expect(user.website, '');
  });
}

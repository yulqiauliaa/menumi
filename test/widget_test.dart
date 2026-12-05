import 'package:flutter_test/flutter_test.dart';

import 'package:menumi/models/pantry_item.dart';
import 'package:menumi/screens/auth/auth_validators.dart';

void main() {
  group('AuthValidators', () {
    test('email kosong dan format salah ditolak', () {
      expect(AuthValidators.email(''), isNotNull);
      expect(AuthValidators.email('bukan-email'), isNotNull);
      expect(AuthValidators.email('user@mail.com'), isNull);
    });

    test('password minimal 6 karakter', () {
      expect(AuthValidators.password('12345'), isNotNull);
      expect(AuthValidators.password('123456'), isNull);
    });

    test('nama wajib diisi', () {
      expect(AuthValidators.name('  '), isNotNull);
      expect(AuthValidators.name('Yulqia'), isNull);
    });
  });

  group('PantryItem', () {
    test('nama bahan dinormalisasi ke lowercase', () {
      expect(PantryItem.normalizeName('  Bawang   Merah '), 'bawang merah');
    });

    test('label jumlah tanpa desimal yang tidak perlu', () {
      const item = PantryItem(
        id: '1',
        userId: 'u',
        name: 'telur',
        quantity: 5,
        unit: 'butir',
      );
      expect(item.quantityLabel, '5 butir');
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:shoplite/core/validators.dart';

void main() {
  test('validatePhone: 6-9-өөр эхэлсэн 8 оронтой дугаарыг зөвшөөрнө', () {
    expect(validatePhone('99112233'), isNull);
    expect(validatePhone('9911 2233'), isNull); // завсар зайг арилгана
  });

  test(
    'validatePhone: хоосон, богино, урт, буруу эхлэлтэй дугаарыг татгалзана',
    () {
      expect(validatePhone(null), isNotNull);
      expect(validatePhone(''), isNotNull);
      expect(validatePhone('9911223'), isNotNull); // 7 орон
      expect(validatePhone('991122334'), isNotNull); // 9 орон
      expect(validatePhone('12345678'), isNotNull); // 1-ээр эхэлсэн
    },
  );
}

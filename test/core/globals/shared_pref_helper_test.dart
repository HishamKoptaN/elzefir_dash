import 'package:alzefr_dash/core/globals/database/shared_pref_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('setData و getString يدوران القيمة النصية', () async {
    await SharedPrefHelper.setData(key: 'name', value: 'زفر');
    expect(await SharedPrefHelper.getString(key: 'name'), 'زفر');
  });

  test('getBool و getDouble و getInt يعيدون الافتراضي عند الغياب', () async {
    expect(await SharedPrefHelper.getBool(key: 'flag'), isFalse);
    expect(await SharedPrefHelper.getDouble(key: 'ratio'), 0.0);
    expect(await SharedPrefHelper.getInt(key: 'count'), isNull);
  });

  test('setData يتجاهل النوع غير المدعوم', () async {
    await SharedPrefHelper.setData(key: 'list', value: <String>['a']);
    expect(await SharedPrefHelper.getString(key: 'list'), isNull);
  });

  test('updateList يضيف ويزيل دون تكرار', () async {
    await SharedPrefHelper.updateList(key: 'ids', value: 1, add: true);
    await SharedPrefHelper.updateList(key: 'ids', value: 1, add: true);
    await SharedPrefHelper.updateList(key: 'ids', value: 2, add: true);
    expect(await SharedPrefHelper.getIntList(key: 'ids'), [1, 2]);

    await SharedPrefHelper.updateList(key: 'ids', value: 1, add: false);
    expect(await SharedPrefHelper.getIntList(key: 'ids'), [2]);
  });

  test('removeData و clearAllData يمسحان المفاتيح', () async {
    await SharedPrefHelper.setData(key: 'a', value: 'x');
    await SharedPrefHelper.setData(key: 'b', value: 'y');

    await SharedPrefHelper.removeData(key: 'a');
    expect(await SharedPrefHelper.getString(key: 'a'), isNull);
    expect(await SharedPrefHelper.getString(key: 'b'), 'y');

    await SharedPrefHelper.clearAllData();
    expect(await SharedPrefHelper.getString(key: 'b'), isNull);
  });
}

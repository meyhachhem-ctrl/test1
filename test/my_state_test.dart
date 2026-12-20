import 'package:flutter_test/flutter_test.dart';
import 'package:test1/myState.dart';

void main() {
  test('starts with an empty task list', () {
    final state = MyState();

    expect(state.list, isEmpty);
  });
}

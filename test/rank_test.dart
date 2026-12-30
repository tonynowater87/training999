import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:training999/provider/rank/model/rank.dart';

void main() {
  final common = {
    'id': 1,
    'survivedTimeInMilliseconds': 4317,
    'brilliantlyDodgedTheBullets': 0,
    'createdAt': Timestamp(0, 0),
    'platform': 'iOS',
  };

  test('reads both the released and the name/uuid schema', () {
    final released =
        Rank.fromMap({...common, 'playerNameSnapshot': 'a', 'playerUuid': 'u'});
    final other = Rank.fromMap({...common, 'name': 'a', 'uuid': 'u'});
    expect(released, other);
    expect(released.name, 'a');
    expect(released.uuid, 'u');
  });

  test('writes the fields released app versions require', () {
    final map = Rank.fromMap({...common, 'name': 'a'}).toFirestore();
    expect(map['playerNameSnapshot'], 'a');
    expect(map['playerUuid'], isA<String>());
  });
}

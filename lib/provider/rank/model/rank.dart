import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rank.freezed.dart';

@freezed
class Rank with _$Rank {
  const factory Rank({
    required int id,
    required String name,
    // Device id of the player. Null for records created before it existed.
    String? uuid,
    required int survivedTimeInMilliseconds,
    required int brilliantlyDodgedTheBullets,
    required Timestamp createdAt,
    required String platform,
  }) = _Rank;

  factory Rank.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot,
          SnapshotOptions? options) =>
      Rank.fromMap(snapshot.data());

  /// Reads the released schema (playerNameSnapshot / playerUuid) and falls
  /// back to name / uuid, which a few records use.
  factory Rank.fromMap(Map<String, dynamic>? data) {
    return Rank(
      id: data?['id'],
      name: data?['playerNameSnapshot'] ?? data?['name'],
      uuid: data?['playerUuid'] ?? data?['uuid'],
      survivedTimeInMilliseconds: data?['survivedTimeInMilliseconds'],
      brilliantlyDodgedTheBullets: data?['brilliantlyDodgedTheBullets'],
      createdAt: data?['createdAt'],
      platform: data?['platform'],
    );
  }
}

extension RankX on Rank {
  Map<String, dynamic> toFirestore() {
    return {
      "id": id,
      // Released app versions fail to load the ranking if these are missing.
      "playerNameSnapshot": name,
      "playerUuid": uuid ?? '',
      "survivedTimeInMilliseconds": survivedTimeInMilliseconds,
      "brilliantlyDodgedTheBullets": brilliantlyDodgedTheBullets,
      "createdAt": createdAt,
      "platform": platform,
    };
  }
}

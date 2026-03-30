import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SalonsRecord extends FirestoreRecord {
  SalonsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "salon_name" field.
  String? _salonName;
  String get salonName => _salonName ?? '';
  bool hasSalonName() => _salonName != null;

  // "salon_images" field.
  List<String>? _salonImages;
  List<String> get salonImages => _salonImages ?? const [];
  bool hasSalonImages() => _salonImages != null;

  // "salon_description" field.
  String? _salonDescription;
  String get salonDescription => _salonDescription ?? '';
  bool hasSalonDescription() => _salonDescription != null;

  // "salon_location" field.
  String? _salonLocation;
  String get salonLocation => _salonLocation ?? '';
  bool hasSalonLocation() => _salonLocation != null;

  // "salon_workHours" field.
  List<WorkHoursStruct>? _salonWorkHours;
  List<WorkHoursStruct> get salonWorkHours => _salonWorkHours ?? const [];
  bool hasSalonWorkHours() => _salonWorkHours != null;

  // "salon_Type" field.
  String? _salonType;
  String get salonType => _salonType ?? '';
  bool hasSalonType() => _salonType != null;

  // "salon_Owner_Ref" field.
  DocumentReference? _salonOwnerRef;
  DocumentReference? get salonOwnerRef => _salonOwnerRef;
  bool hasSalonOwnerRef() => _salonOwnerRef != null;

  // "min_Price" field.
  double? _minPrice;
  double get minPrice => _minPrice ?? 0.0;
  bool hasMinPrice() => _minPrice != null;

  // "salon_Ratings" field.
  List<int>? _salonRatings;
  List<int> get salonRatings => _salonRatings ?? const [];
  bool hasSalonRatings() => _salonRatings != null;

  void _initializeFields() {
    _salonName = snapshotData['salon_name'] as String?;
    _salonImages = getDataList(snapshotData['salon_images']);
    _salonDescription = snapshotData['salon_description'] as String?;
    _salonLocation = snapshotData['salon_location'] as String?;
    _salonWorkHours = getStructList(
      snapshotData['salon_workHours'],
      WorkHoursStruct.fromMap,
    );
    _salonType = snapshotData['salon_Type'] as String?;
    _salonOwnerRef = snapshotData['salon_Owner_Ref'] as DocumentReference?;
    _minPrice = castToType<double>(snapshotData['min_Price']);
    _salonRatings = getDataList(snapshotData['salon_Ratings']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Salons');

  static Stream<SalonsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SalonsRecord.fromSnapshot(s));

  static Future<SalonsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SalonsRecord.fromSnapshot(s));

  static SalonsRecord fromSnapshot(DocumentSnapshot snapshot) => SalonsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SalonsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SalonsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SalonsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SalonsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSalonsRecordData({
  String? salonName,
  String? salonDescription,
  String? salonLocation,
  String? salonType,
  DocumentReference? salonOwnerRef,
  double? minPrice,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'salon_name': salonName,
      'salon_description': salonDescription,
      'salon_location': salonLocation,
      'salon_Type': salonType,
      'salon_Owner_Ref': salonOwnerRef,
      'min_Price': minPrice,
    }.withoutNulls,
  );

  return firestoreData;
}

class SalonsRecordDocumentEquality implements Equality<SalonsRecord> {
  const SalonsRecordDocumentEquality();

  @override
  bool equals(SalonsRecord? e1, SalonsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.salonName == e2?.salonName &&
        listEquality.equals(e1?.salonImages, e2?.salonImages) &&
        e1?.salonDescription == e2?.salonDescription &&
        e1?.salonLocation == e2?.salonLocation &&
        listEquality.equals(e1?.salonWorkHours, e2?.salonWorkHours) &&
        e1?.salonType == e2?.salonType &&
        e1?.salonOwnerRef == e2?.salonOwnerRef &&
        e1?.minPrice == e2?.minPrice &&
        listEquality.equals(e1?.salonRatings, e2?.salonRatings);
  }

  @override
  int hash(SalonsRecord? e) => const ListEquality().hash([
        e?.salonName,
        e?.salonImages,
        e?.salonDescription,
        e?.salonLocation,
        e?.salonWorkHours,
        e?.salonType,
        e?.salonOwnerRef,
        e?.minPrice,
        e?.salonRatings
      ]);

  @override
  bool isValidKey(Object? o) => o is SalonsRecord;
}

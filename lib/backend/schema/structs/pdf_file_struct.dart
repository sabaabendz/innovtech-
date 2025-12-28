// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PdfFileStruct extends FFFirebaseStruct {
  PdfFileStruct({
    String? id,
    String? link,
    String? name,
    String? sharedLink,
    int? sharedUntil,
    String? password,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _link = link,
        _name = name,
        _sharedLink = sharedLink,
        _sharedUntil = sharedUntil,
        _password = password,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "link" field.
  String? _link;
  String get link => _link ?? '';
  set link(String? val) => _link = val;

  bool hasLink() => _link != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "sharedLink" field.
  String? _sharedLink;
  String get sharedLink => _sharedLink ?? '';
  set sharedLink(String? val) => _sharedLink = val;

  bool hasSharedLink() => _sharedLink != null;

  // "sharedUntil" field.
  int? _sharedUntil;
  int get sharedUntil => _sharedUntil ?? 0;
  set sharedUntil(int? val) => _sharedUntil = val;

  void incrementSharedUntil(int amount) => sharedUntil = sharedUntil + amount;

  bool hasSharedUntil() => _sharedUntil != null;

  // "password" field.
  String? _password;
  String get password => _password ?? '';
  set password(String? val) => _password = val;

  bool hasPassword() => _password != null;

  static PdfFileStruct fromMap(Map<String, dynamic> data) => PdfFileStruct(
        id: data['id'] as String?,
        link: data['link'] as String?,
        name: data['name'] as String?,
        sharedLink: data['sharedLink'] as String?,
        sharedUntil: castToType<int>(data['sharedUntil']),
        password: data['password'] as String?,
      );

  static PdfFileStruct? maybeFromMap(dynamic data) =>
      data is Map ? PdfFileStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'link': _link,
        'name': _name,
        'sharedLink': _sharedLink,
        'sharedUntil': _sharedUntil,
        'password': _password,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'link': serializeParam(
          _link,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'sharedLink': serializeParam(
          _sharedLink,
          ParamType.String,
        ),
        'sharedUntil': serializeParam(
          _sharedUntil,
          ParamType.int,
        ),
        'password': serializeParam(
          _password,
          ParamType.String,
        ),
      }.withoutNulls;

  static PdfFileStruct fromSerializableMap(Map<String, dynamic> data) =>
      PdfFileStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        link: deserializeParam(
          data['link'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        sharedLink: deserializeParam(
          data['sharedLink'],
          ParamType.String,
          false,
        ),
        sharedUntil: deserializeParam(
          data['sharedUntil'],
          ParamType.int,
          false,
        ),
        password: deserializeParam(
          data['password'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PdfFileStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PdfFileStruct &&
        id == other.id &&
        link == other.link &&
        name == other.name &&
        sharedLink == other.sharedLink &&
        sharedUntil == other.sharedUntil &&
        password == other.password;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, link, name, sharedLink, sharedUntil, password]);
}

PdfFileStruct createPdfFileStruct({
  String? id,
  String? link,
  String? name,
  String? sharedLink,
  int? sharedUntil,
  String? password,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PdfFileStruct(
      id: id,
      link: link,
      name: name,
      sharedLink: sharedLink,
      sharedUntil: sharedUntil,
      password: password,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PdfFileStruct? updatePdfFileStruct(
  PdfFileStruct? pdfFile, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    pdfFile
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPdfFileStructData(
  Map<String, dynamic> firestoreData,
  PdfFileStruct? pdfFile,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (pdfFile == null) {
    return;
  }
  if (pdfFile.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && pdfFile.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final pdfFileData = getPdfFileFirestoreData(pdfFile, forFieldValue);
  final nestedData = pdfFileData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = pdfFile.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPdfFileFirestoreData(
  PdfFileStruct? pdfFile, [
  bool forFieldValue = false,
]) {
  if (pdfFile == null) {
    return {};
  }
  final firestoreData = mapToFirestore(pdfFile.toMap());

  // Add any Firestore field values
  pdfFile.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPdfFileListFirestoreData(
  List<PdfFileStruct>? pdfFiles,
) =>
    pdfFiles?.map((e) => getPdfFileFirestoreData(e, true)).toList() ?? [];

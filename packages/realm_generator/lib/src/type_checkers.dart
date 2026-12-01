// Copyright 2021 MongoDB, Inc.
// SPDX-License-Identifier: Apache-2.0

import 'package:realm_common/realm_common.dart';
import 'package:source_gen/source_gen.dart';

const ignoredChecker = TypeChecker.typeNamed(Ignored, inPackage: 'realm_common');

const indexedChecker = TypeChecker.typeNamed(Indexed, inPackage: 'realm_common');

const mapToChecker = TypeChecker.typeNamed(MapTo, inPackage: 'realm_common');

const primaryKeyChecker = TypeChecker.typeNamed(PrimaryKey, inPackage: 'realm_common');

const backlinkChecker = TypeChecker.typeNamed(Backlink, inPackage: 'realm_common');

const realmAnnotationChecker = TypeChecker.any([
  ignoredChecker,
  indexedChecker,
  mapToChecker,
  primaryKeyChecker,
]);

const realmModelChecker = TypeChecker.typeNamed(RealmModel, inPackage: 'realm_common');

const realmValueChecker = TypeChecker.typeNamed(RealmValue, inPackage: 'realm_common');

const decimal128Checker = TypeChecker.typeNamed(Decimal128, inPackage: 'realm_common');

// ObjectId and Uuid are re-exported by realm_common from their own packages.
const objectIdChecker = TypeChecker.typeNamed(ObjectId, inPackage: 'objectid');

const uuidChecker = TypeChecker.typeNamed(Uuid, inPackage: 'sane_uuid');

const dateTimeChecker = TypeChecker.typeNamed(DateTime, inPackage: 'core', inSdk: true);

const uint8ListChecker = TypeChecker.typeNamedLiterally('Uint8List', inPackage: 'typed_data', inSdk: true);

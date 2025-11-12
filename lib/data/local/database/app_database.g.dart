// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ConversationTableTable extends ConversationTable
    with TableInfo<$ConversationTableTable, ConversationTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConversationTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _contactIdMeta = const VerificationMeta(
    'contactId',
  );
  @override
  late final GeneratedColumn<String> contactId = GeneratedColumn<String>(
    'contact_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peerUidMeta = const VerificationMeta(
    'peerUid',
  );
  @override
  late final GeneratedColumn<int> peerUid = GeneratedColumn<int>(
    'peer_uid',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _peerNameMeta = const VerificationMeta(
    'peerName',
  );
  @override
  late final GeneratedColumn<String> peerName = GeneratedColumn<String>(
    'peer_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _peerAvatarMeta = const VerificationMeta(
    'peerAvatar',
  );
  @override
  late final GeneratedColumn<String> peerAvatar = GeneratedColumn<String>(
    'peer_avatar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactTypeMeta = const VerificationMeta(
    'contactType',
  );
  @override
  late final GeneratedColumn<int> contactType = GeneratedColumn<int>(
    'contact_type',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactBusTypeMeta = const VerificationMeta(
    'contactBusType',
  );
  @override
  late final GeneratedColumn<int> contactBusType = GeneratedColumn<int>(
    'contact_bus_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _remoteContactIdMeta = const VerificationMeta(
    'remoteContactId',
  );
  @override
  late final GeneratedColumn<int> remoteContactId = GeneratedColumn<int>(
    'remote_contact_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMsgLocalIdMeta = const VerificationMeta(
    'lastMsgLocalId',
  );
  @override
  late final GeneratedColumn<String> lastMsgLocalId = GeneratedColumn<String>(
    'last_msg_local_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMsgRemoteIdMeta = const VerificationMeta(
    'lastMsgRemoteId',
  );
  @override
  late final GeneratedColumn<int> lastMsgRemoteId = GeneratedColumn<int>(
    'last_msg_remote_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMsgTypeMeta = const VerificationMeta(
    'lastMsgType',
  );
  @override
  late final GeneratedColumn<int> lastMsgType = GeneratedColumn<int>(
    'last_msg_type',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMsgPreviewMeta = const VerificationMeta(
    'lastMsgPreview',
  );
  @override
  late final GeneratedColumn<String> lastMsgPreview = GeneratedColumn<String>(
    'last_msg_preview',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMsgTimeMsMeta = const VerificationMeta(
    'lastMsgTimeMs',
  );
  @override
  late final GeneratedColumn<int> lastMsgTimeMs = GeneratedColumn<int>(
    'last_msg_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMsgSenderUidMeta = const VerificationMeta(
    'lastMsgSenderUid',
  );
  @override
  late final GeneratedColumn<int> lastMsgSenderUid = GeneratedColumn<int>(
    'last_msg_sender_uid',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unreadCountMeta = const VerificationMeta(
    'unreadCount',
  );
  @override
  late final GeneratedColumn<int> unreadCount = GeneratedColumn<int>(
    'unread_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _unreadGiftCountMeta = const VerificationMeta(
    'unreadGiftCount',
  );
  @override
  late final GeneratedColumn<int> unreadGiftCount = GeneratedColumn<int>(
    'unread_gift_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isOfficialMeta = const VerificationMeta(
    'isOfficial',
  );
  @override
  late final GeneratedColumn<bool> isOfficial = GeneratedColumn<bool>(
    'is_official',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_official" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionIdMeta = const VerificationMeta(
    'versionId',
  );
  @override
  late final GeneratedColumn<int> versionId = GeneratedColumn<int>(
    'version_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteSyncAtMeta = const VerificationMeta(
    'remoteSyncAt',
  );
  @override
  late final GeneratedColumn<int> remoteSyncAt = GeneratedColumn<int>(
    'remote_sync_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> localUpdatedAt = GeneratedColumn<int>(
    'local_updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _draftTextMeta = const VerificationMeta(
    'draftText',
  );
  @override
  late final GeneratedColumn<String> draftText = GeneratedColumn<String>(
    'draft_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extraJsonMeta = const VerificationMeta(
    'extraJson',
  );
  @override
  late final GeneratedColumn<String> extraJson = GeneratedColumn<String>(
    'extra_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _muteFlagMeta = const VerificationMeta(
    'muteFlag',
  );
  @override
  late final GeneratedColumn<bool> muteFlag = GeneratedColumn<bool>(
    'mute_flag',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mute_flag" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    contactId,
    peerUid,
    peerName,
    peerAvatar,
    contactType,
    contactBusType,
    remoteContactId,
    lastMsgLocalId,
    lastMsgRemoteId,
    lastMsgType,
    lastMsgPreview,
    lastMsgTimeMs,
    lastMsgSenderUid,
    unreadCount,
    unreadGiftCount,
    isOfficial,
    versionId,
    remoteSyncAt,
    localUpdatedAt,
    draftText,
    extraJson,
    muteFlag,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conversation_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConversationTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('contact_id')) {
      context.handle(
        _contactIdMeta,
        contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta),
      );
    } else if (isInserting) {
      context.missing(_contactIdMeta);
    }
    if (data.containsKey('peer_uid')) {
      context.handle(
        _peerUidMeta,
        peerUid.isAcceptableOrUnknown(data['peer_uid']!, _peerUidMeta),
      );
    }
    if (data.containsKey('peer_name')) {
      context.handle(
        _peerNameMeta,
        peerName.isAcceptableOrUnknown(data['peer_name']!, _peerNameMeta),
      );
    }
    if (data.containsKey('peer_avatar')) {
      context.handle(
        _peerAvatarMeta,
        peerAvatar.isAcceptableOrUnknown(data['peer_avatar']!, _peerAvatarMeta),
      );
    }
    if (data.containsKey('contact_type')) {
      context.handle(
        _contactTypeMeta,
        contactType.isAcceptableOrUnknown(
          data['contact_type']!,
          _contactTypeMeta,
        ),
      );
    }
    if (data.containsKey('contact_bus_type')) {
      context.handle(
        _contactBusTypeMeta,
        contactBusType.isAcceptableOrUnknown(
          data['contact_bus_type']!,
          _contactBusTypeMeta,
        ),
      );
    }
    if (data.containsKey('remote_contact_id')) {
      context.handle(
        _remoteContactIdMeta,
        remoteContactId.isAcceptableOrUnknown(
          data['remote_contact_id']!,
          _remoteContactIdMeta,
        ),
      );
    }
    if (data.containsKey('last_msg_local_id')) {
      context.handle(
        _lastMsgLocalIdMeta,
        lastMsgLocalId.isAcceptableOrUnknown(
          data['last_msg_local_id']!,
          _lastMsgLocalIdMeta,
        ),
      );
    }
    if (data.containsKey('last_msg_remote_id')) {
      context.handle(
        _lastMsgRemoteIdMeta,
        lastMsgRemoteId.isAcceptableOrUnknown(
          data['last_msg_remote_id']!,
          _lastMsgRemoteIdMeta,
        ),
      );
    }
    if (data.containsKey('last_msg_type')) {
      context.handle(
        _lastMsgTypeMeta,
        lastMsgType.isAcceptableOrUnknown(
          data['last_msg_type']!,
          _lastMsgTypeMeta,
        ),
      );
    }
    if (data.containsKey('last_msg_preview')) {
      context.handle(
        _lastMsgPreviewMeta,
        lastMsgPreview.isAcceptableOrUnknown(
          data['last_msg_preview']!,
          _lastMsgPreviewMeta,
        ),
      );
    }
    if (data.containsKey('last_msg_time_ms')) {
      context.handle(
        _lastMsgTimeMsMeta,
        lastMsgTimeMs.isAcceptableOrUnknown(
          data['last_msg_time_ms']!,
          _lastMsgTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('last_msg_sender_uid')) {
      context.handle(
        _lastMsgSenderUidMeta,
        lastMsgSenderUid.isAcceptableOrUnknown(
          data['last_msg_sender_uid']!,
          _lastMsgSenderUidMeta,
        ),
      );
    }
    if (data.containsKey('unread_count')) {
      context.handle(
        _unreadCountMeta,
        unreadCount.isAcceptableOrUnknown(
          data['unread_count']!,
          _unreadCountMeta,
        ),
      );
    }
    if (data.containsKey('unread_gift_count')) {
      context.handle(
        _unreadGiftCountMeta,
        unreadGiftCount.isAcceptableOrUnknown(
          data['unread_gift_count']!,
          _unreadGiftCountMeta,
        ),
      );
    }
    if (data.containsKey('is_official')) {
      context.handle(
        _isOfficialMeta,
        isOfficial.isAcceptableOrUnknown(data['is_official']!, _isOfficialMeta),
      );
    }
    if (data.containsKey('version_id')) {
      context.handle(
        _versionIdMeta,
        versionId.isAcceptableOrUnknown(data['version_id']!, _versionIdMeta),
      );
    }
    if (data.containsKey('remote_sync_at')) {
      context.handle(
        _remoteSyncAtMeta,
        remoteSyncAt.isAcceptableOrUnknown(
          data['remote_sync_at']!,
          _remoteSyncAtMeta,
        ),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('draft_text')) {
      context.handle(
        _draftTextMeta,
        draftText.isAcceptableOrUnknown(data['draft_text']!, _draftTextMeta),
      );
    }
    if (data.containsKey('extra_json')) {
      context.handle(
        _extraJsonMeta,
        extraJson.isAcceptableOrUnknown(data['extra_json']!, _extraJsonMeta),
      );
    }
    if (data.containsKey('mute_flag')) {
      context.handle(
        _muteFlagMeta,
        muteFlag.isAcceptableOrUnknown(data['mute_flag']!, _muteFlagMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {contactId};
  @override
  ConversationTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConversationTableData(
      contactId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_id'],
      )!,
      peerUid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}peer_uid'],
      ),
      peerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_name'],
      ),
      peerAvatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_avatar'],
      ),
      contactType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contact_type'],
      ),
      contactBusType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contact_bus_type'],
      )!,
      remoteContactId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remote_contact_id'],
      ),
      lastMsgLocalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_msg_local_id'],
      ),
      lastMsgRemoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_msg_remote_id'],
      ),
      lastMsgType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_msg_type'],
      ),
      lastMsgPreview: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_msg_preview'],
      ),
      lastMsgTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_msg_time_ms'],
      ),
      lastMsgSenderUid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_msg_sender_uid'],
      ),
      unreadCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unread_count'],
      )!,
      unreadGiftCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unread_gift_count'],
      )!,
      isOfficial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_official'],
      )!,
      versionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version_id'],
      ),
      remoteSyncAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remote_sync_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_updated_at'],
      )!,
      draftText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}draft_text'],
      ),
      extraJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra_json'],
      ),
      muteFlag: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mute_flag'],
      )!,
    );
  }

  @override
  $ConversationTableTable createAlias(String alias) {
    return $ConversationTableTable(attachedDatabase, alias);
  }
}

class ConversationTableData extends DataClass
    implements Insertable<ConversationTableData> {
  final String contactId;
  final int? peerUid;
  final String? peerName;
  final String? peerAvatar;
  final int? contactType;
  final int contactBusType;
  final int? remoteContactId;
  final String? lastMsgLocalId;
  final int? lastMsgRemoteId;
  final int? lastMsgType;
  final String? lastMsgPreview;
  final int? lastMsgTimeMs;
  final int? lastMsgSenderUid;
  final int unreadCount;
  final int unreadGiftCount;
  final bool isOfficial;
  final int? versionId;
  final int? remoteSyncAt;
  final int localUpdatedAt;
  final String? draftText;
  final String? extraJson;
  final bool muteFlag;
  const ConversationTableData({
    required this.contactId,
    this.peerUid,
    this.peerName,
    this.peerAvatar,
    this.contactType,
    required this.contactBusType,
    this.remoteContactId,
    this.lastMsgLocalId,
    this.lastMsgRemoteId,
    this.lastMsgType,
    this.lastMsgPreview,
    this.lastMsgTimeMs,
    this.lastMsgSenderUid,
    required this.unreadCount,
    required this.unreadGiftCount,
    required this.isOfficial,
    this.versionId,
    this.remoteSyncAt,
    required this.localUpdatedAt,
    this.draftText,
    this.extraJson,
    required this.muteFlag,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['contact_id'] = Variable<String>(contactId);
    if (!nullToAbsent || peerUid != null) {
      map['peer_uid'] = Variable<int>(peerUid);
    }
    if (!nullToAbsent || peerName != null) {
      map['peer_name'] = Variable<String>(peerName);
    }
    if (!nullToAbsent || peerAvatar != null) {
      map['peer_avatar'] = Variable<String>(peerAvatar);
    }
    if (!nullToAbsent || contactType != null) {
      map['contact_type'] = Variable<int>(contactType);
    }
    map['contact_bus_type'] = Variable<int>(contactBusType);
    if (!nullToAbsent || remoteContactId != null) {
      map['remote_contact_id'] = Variable<int>(remoteContactId);
    }
    if (!nullToAbsent || lastMsgLocalId != null) {
      map['last_msg_local_id'] = Variable<String>(lastMsgLocalId);
    }
    if (!nullToAbsent || lastMsgRemoteId != null) {
      map['last_msg_remote_id'] = Variable<int>(lastMsgRemoteId);
    }
    if (!nullToAbsent || lastMsgType != null) {
      map['last_msg_type'] = Variable<int>(lastMsgType);
    }
    if (!nullToAbsent || lastMsgPreview != null) {
      map['last_msg_preview'] = Variable<String>(lastMsgPreview);
    }
    if (!nullToAbsent || lastMsgTimeMs != null) {
      map['last_msg_time_ms'] = Variable<int>(lastMsgTimeMs);
    }
    if (!nullToAbsent || lastMsgSenderUid != null) {
      map['last_msg_sender_uid'] = Variable<int>(lastMsgSenderUid);
    }
    map['unread_count'] = Variable<int>(unreadCount);
    map['unread_gift_count'] = Variable<int>(unreadGiftCount);
    map['is_official'] = Variable<bool>(isOfficial);
    if (!nullToAbsent || versionId != null) {
      map['version_id'] = Variable<int>(versionId);
    }
    if (!nullToAbsent || remoteSyncAt != null) {
      map['remote_sync_at'] = Variable<int>(remoteSyncAt);
    }
    map['local_updated_at'] = Variable<int>(localUpdatedAt);
    if (!nullToAbsent || draftText != null) {
      map['draft_text'] = Variable<String>(draftText);
    }
    if (!nullToAbsent || extraJson != null) {
      map['extra_json'] = Variable<String>(extraJson);
    }
    map['mute_flag'] = Variable<bool>(muteFlag);
    return map;
  }

  ConversationTableCompanion toCompanion(bool nullToAbsent) {
    return ConversationTableCompanion(
      contactId: Value(contactId),
      peerUid: peerUid == null && nullToAbsent
          ? const Value.absent()
          : Value(peerUid),
      peerName: peerName == null && nullToAbsent
          ? const Value.absent()
          : Value(peerName),
      peerAvatar: peerAvatar == null && nullToAbsent
          ? const Value.absent()
          : Value(peerAvatar),
      contactType: contactType == null && nullToAbsent
          ? const Value.absent()
          : Value(contactType),
      contactBusType: Value(contactBusType),
      remoteContactId: remoteContactId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteContactId),
      lastMsgLocalId: lastMsgLocalId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMsgLocalId),
      lastMsgRemoteId: lastMsgRemoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMsgRemoteId),
      lastMsgType: lastMsgType == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMsgType),
      lastMsgPreview: lastMsgPreview == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMsgPreview),
      lastMsgTimeMs: lastMsgTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMsgTimeMs),
      lastMsgSenderUid: lastMsgSenderUid == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMsgSenderUid),
      unreadCount: Value(unreadCount),
      unreadGiftCount: Value(unreadGiftCount),
      isOfficial: Value(isOfficial),
      versionId: versionId == null && nullToAbsent
          ? const Value.absent()
          : Value(versionId),
      remoteSyncAt: remoteSyncAt == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteSyncAt),
      localUpdatedAt: Value(localUpdatedAt),
      draftText: draftText == null && nullToAbsent
          ? const Value.absent()
          : Value(draftText),
      extraJson: extraJson == null && nullToAbsent
          ? const Value.absent()
          : Value(extraJson),
      muteFlag: Value(muteFlag),
    );
  }

  factory ConversationTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConversationTableData(
      contactId: serializer.fromJson<String>(json['contactId']),
      peerUid: serializer.fromJson<int?>(json['peerUid']),
      peerName: serializer.fromJson<String?>(json['peerName']),
      peerAvatar: serializer.fromJson<String?>(json['peerAvatar']),
      contactType: serializer.fromJson<int?>(json['contactType']),
      contactBusType: serializer.fromJson<int>(json['contactBusType']),
      remoteContactId: serializer.fromJson<int?>(json['remoteContactId']),
      lastMsgLocalId: serializer.fromJson<String?>(json['lastMsgLocalId']),
      lastMsgRemoteId: serializer.fromJson<int?>(json['lastMsgRemoteId']),
      lastMsgType: serializer.fromJson<int?>(json['lastMsgType']),
      lastMsgPreview: serializer.fromJson<String?>(json['lastMsgPreview']),
      lastMsgTimeMs: serializer.fromJson<int?>(json['lastMsgTimeMs']),
      lastMsgSenderUid: serializer.fromJson<int?>(json['lastMsgSenderUid']),
      unreadCount: serializer.fromJson<int>(json['unreadCount']),
      unreadGiftCount: serializer.fromJson<int>(json['unreadGiftCount']),
      isOfficial: serializer.fromJson<bool>(json['isOfficial']),
      versionId: serializer.fromJson<int?>(json['versionId']),
      remoteSyncAt: serializer.fromJson<int?>(json['remoteSyncAt']),
      localUpdatedAt: serializer.fromJson<int>(json['localUpdatedAt']),
      draftText: serializer.fromJson<String?>(json['draftText']),
      extraJson: serializer.fromJson<String?>(json['extraJson']),
      muteFlag: serializer.fromJson<bool>(json['muteFlag']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'contactId': serializer.toJson<String>(contactId),
      'peerUid': serializer.toJson<int?>(peerUid),
      'peerName': serializer.toJson<String?>(peerName),
      'peerAvatar': serializer.toJson<String?>(peerAvatar),
      'contactType': serializer.toJson<int?>(contactType),
      'contactBusType': serializer.toJson<int>(contactBusType),
      'remoteContactId': serializer.toJson<int?>(remoteContactId),
      'lastMsgLocalId': serializer.toJson<String?>(lastMsgLocalId),
      'lastMsgRemoteId': serializer.toJson<int?>(lastMsgRemoteId),
      'lastMsgType': serializer.toJson<int?>(lastMsgType),
      'lastMsgPreview': serializer.toJson<String?>(lastMsgPreview),
      'lastMsgTimeMs': serializer.toJson<int?>(lastMsgTimeMs),
      'lastMsgSenderUid': serializer.toJson<int?>(lastMsgSenderUid),
      'unreadCount': serializer.toJson<int>(unreadCount),
      'unreadGiftCount': serializer.toJson<int>(unreadGiftCount),
      'isOfficial': serializer.toJson<bool>(isOfficial),
      'versionId': serializer.toJson<int?>(versionId),
      'remoteSyncAt': serializer.toJson<int?>(remoteSyncAt),
      'localUpdatedAt': serializer.toJson<int>(localUpdatedAt),
      'draftText': serializer.toJson<String?>(draftText),
      'extraJson': serializer.toJson<String?>(extraJson),
      'muteFlag': serializer.toJson<bool>(muteFlag),
    };
  }

  ConversationTableData copyWith({
    String? contactId,
    Value<int?> peerUid = const Value.absent(),
    Value<String?> peerName = const Value.absent(),
    Value<String?> peerAvatar = const Value.absent(),
    Value<int?> contactType = const Value.absent(),
    int? contactBusType,
    Value<int?> remoteContactId = const Value.absent(),
    Value<String?> lastMsgLocalId = const Value.absent(),
    Value<int?> lastMsgRemoteId = const Value.absent(),
    Value<int?> lastMsgType = const Value.absent(),
    Value<String?> lastMsgPreview = const Value.absent(),
    Value<int?> lastMsgTimeMs = const Value.absent(),
    Value<int?> lastMsgSenderUid = const Value.absent(),
    int? unreadCount,
    int? unreadGiftCount,
    bool? isOfficial,
    Value<int?> versionId = const Value.absent(),
    Value<int?> remoteSyncAt = const Value.absent(),
    int? localUpdatedAt,
    Value<String?> draftText = const Value.absent(),
    Value<String?> extraJson = const Value.absent(),
    bool? muteFlag,
  }) => ConversationTableData(
    contactId: contactId ?? this.contactId,
    peerUid: peerUid.present ? peerUid.value : this.peerUid,
    peerName: peerName.present ? peerName.value : this.peerName,
    peerAvatar: peerAvatar.present ? peerAvatar.value : this.peerAvatar,
    contactType: contactType.present ? contactType.value : this.contactType,
    contactBusType: contactBusType ?? this.contactBusType,
    remoteContactId: remoteContactId.present
        ? remoteContactId.value
        : this.remoteContactId,
    lastMsgLocalId: lastMsgLocalId.present
        ? lastMsgLocalId.value
        : this.lastMsgLocalId,
    lastMsgRemoteId: lastMsgRemoteId.present
        ? lastMsgRemoteId.value
        : this.lastMsgRemoteId,
    lastMsgType: lastMsgType.present ? lastMsgType.value : this.lastMsgType,
    lastMsgPreview: lastMsgPreview.present
        ? lastMsgPreview.value
        : this.lastMsgPreview,
    lastMsgTimeMs: lastMsgTimeMs.present
        ? lastMsgTimeMs.value
        : this.lastMsgTimeMs,
    lastMsgSenderUid: lastMsgSenderUid.present
        ? lastMsgSenderUid.value
        : this.lastMsgSenderUid,
    unreadCount: unreadCount ?? this.unreadCount,
    unreadGiftCount: unreadGiftCount ?? this.unreadGiftCount,
    isOfficial: isOfficial ?? this.isOfficial,
    versionId: versionId.present ? versionId.value : this.versionId,
    remoteSyncAt: remoteSyncAt.present ? remoteSyncAt.value : this.remoteSyncAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    draftText: draftText.present ? draftText.value : this.draftText,
    extraJson: extraJson.present ? extraJson.value : this.extraJson,
    muteFlag: muteFlag ?? this.muteFlag,
  );
  ConversationTableData copyWithCompanion(ConversationTableCompanion data) {
    return ConversationTableData(
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      peerUid: data.peerUid.present ? data.peerUid.value : this.peerUid,
      peerName: data.peerName.present ? data.peerName.value : this.peerName,
      peerAvatar: data.peerAvatar.present
          ? data.peerAvatar.value
          : this.peerAvatar,
      contactType: data.contactType.present
          ? data.contactType.value
          : this.contactType,
      contactBusType: data.contactBusType.present
          ? data.contactBusType.value
          : this.contactBusType,
      remoteContactId: data.remoteContactId.present
          ? data.remoteContactId.value
          : this.remoteContactId,
      lastMsgLocalId: data.lastMsgLocalId.present
          ? data.lastMsgLocalId.value
          : this.lastMsgLocalId,
      lastMsgRemoteId: data.lastMsgRemoteId.present
          ? data.lastMsgRemoteId.value
          : this.lastMsgRemoteId,
      lastMsgType: data.lastMsgType.present
          ? data.lastMsgType.value
          : this.lastMsgType,
      lastMsgPreview: data.lastMsgPreview.present
          ? data.lastMsgPreview.value
          : this.lastMsgPreview,
      lastMsgTimeMs: data.lastMsgTimeMs.present
          ? data.lastMsgTimeMs.value
          : this.lastMsgTimeMs,
      lastMsgSenderUid: data.lastMsgSenderUid.present
          ? data.lastMsgSenderUid.value
          : this.lastMsgSenderUid,
      unreadCount: data.unreadCount.present
          ? data.unreadCount.value
          : this.unreadCount,
      unreadGiftCount: data.unreadGiftCount.present
          ? data.unreadGiftCount.value
          : this.unreadGiftCount,
      isOfficial: data.isOfficial.present
          ? data.isOfficial.value
          : this.isOfficial,
      versionId: data.versionId.present ? data.versionId.value : this.versionId,
      remoteSyncAt: data.remoteSyncAt.present
          ? data.remoteSyncAt.value
          : this.remoteSyncAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      draftText: data.draftText.present ? data.draftText.value : this.draftText,
      extraJson: data.extraJson.present ? data.extraJson.value : this.extraJson,
      muteFlag: data.muteFlag.present ? data.muteFlag.value : this.muteFlag,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConversationTableData(')
          ..write('contactId: $contactId, ')
          ..write('peerUid: $peerUid, ')
          ..write('peerName: $peerName, ')
          ..write('peerAvatar: $peerAvatar, ')
          ..write('contactType: $contactType, ')
          ..write('contactBusType: $contactBusType, ')
          ..write('remoteContactId: $remoteContactId, ')
          ..write('lastMsgLocalId: $lastMsgLocalId, ')
          ..write('lastMsgRemoteId: $lastMsgRemoteId, ')
          ..write('lastMsgType: $lastMsgType, ')
          ..write('lastMsgPreview: $lastMsgPreview, ')
          ..write('lastMsgTimeMs: $lastMsgTimeMs, ')
          ..write('lastMsgSenderUid: $lastMsgSenderUid, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('unreadGiftCount: $unreadGiftCount, ')
          ..write('isOfficial: $isOfficial, ')
          ..write('versionId: $versionId, ')
          ..write('remoteSyncAt: $remoteSyncAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('draftText: $draftText, ')
          ..write('extraJson: $extraJson, ')
          ..write('muteFlag: $muteFlag')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    contactId,
    peerUid,
    peerName,
    peerAvatar,
    contactType,
    contactBusType,
    remoteContactId,
    lastMsgLocalId,
    lastMsgRemoteId,
    lastMsgType,
    lastMsgPreview,
    lastMsgTimeMs,
    lastMsgSenderUid,
    unreadCount,
    unreadGiftCount,
    isOfficial,
    versionId,
    remoteSyncAt,
    localUpdatedAt,
    draftText,
    extraJson,
    muteFlag,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConversationTableData &&
          other.contactId == this.contactId &&
          other.peerUid == this.peerUid &&
          other.peerName == this.peerName &&
          other.peerAvatar == this.peerAvatar &&
          other.contactType == this.contactType &&
          other.contactBusType == this.contactBusType &&
          other.remoteContactId == this.remoteContactId &&
          other.lastMsgLocalId == this.lastMsgLocalId &&
          other.lastMsgRemoteId == this.lastMsgRemoteId &&
          other.lastMsgType == this.lastMsgType &&
          other.lastMsgPreview == this.lastMsgPreview &&
          other.lastMsgTimeMs == this.lastMsgTimeMs &&
          other.lastMsgSenderUid == this.lastMsgSenderUid &&
          other.unreadCount == this.unreadCount &&
          other.unreadGiftCount == this.unreadGiftCount &&
          other.isOfficial == this.isOfficial &&
          other.versionId == this.versionId &&
          other.remoteSyncAt == this.remoteSyncAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.draftText == this.draftText &&
          other.extraJson == this.extraJson &&
          other.muteFlag == this.muteFlag);
}

class ConversationTableCompanion
    extends UpdateCompanion<ConversationTableData> {
  final Value<String> contactId;
  final Value<int?> peerUid;
  final Value<String?> peerName;
  final Value<String?> peerAvatar;
  final Value<int?> contactType;
  final Value<int> contactBusType;
  final Value<int?> remoteContactId;
  final Value<String?> lastMsgLocalId;
  final Value<int?> lastMsgRemoteId;
  final Value<int?> lastMsgType;
  final Value<String?> lastMsgPreview;
  final Value<int?> lastMsgTimeMs;
  final Value<int?> lastMsgSenderUid;
  final Value<int> unreadCount;
  final Value<int> unreadGiftCount;
  final Value<bool> isOfficial;
  final Value<int?> versionId;
  final Value<int?> remoteSyncAt;
  final Value<int> localUpdatedAt;
  final Value<String?> draftText;
  final Value<String?> extraJson;
  final Value<bool> muteFlag;
  final Value<int> rowid;
  const ConversationTableCompanion({
    this.contactId = const Value.absent(),
    this.peerUid = const Value.absent(),
    this.peerName = const Value.absent(),
    this.peerAvatar = const Value.absent(),
    this.contactType = const Value.absent(),
    this.contactBusType = const Value.absent(),
    this.remoteContactId = const Value.absent(),
    this.lastMsgLocalId = const Value.absent(),
    this.lastMsgRemoteId = const Value.absent(),
    this.lastMsgType = const Value.absent(),
    this.lastMsgPreview = const Value.absent(),
    this.lastMsgTimeMs = const Value.absent(),
    this.lastMsgSenderUid = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.unreadGiftCount = const Value.absent(),
    this.isOfficial = const Value.absent(),
    this.versionId = const Value.absent(),
    this.remoteSyncAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.draftText = const Value.absent(),
    this.extraJson = const Value.absent(),
    this.muteFlag = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConversationTableCompanion.insert({
    required String contactId,
    this.peerUid = const Value.absent(),
    this.peerName = const Value.absent(),
    this.peerAvatar = const Value.absent(),
    this.contactType = const Value.absent(),
    this.contactBusType = const Value.absent(),
    this.remoteContactId = const Value.absent(),
    this.lastMsgLocalId = const Value.absent(),
    this.lastMsgRemoteId = const Value.absent(),
    this.lastMsgType = const Value.absent(),
    this.lastMsgPreview = const Value.absent(),
    this.lastMsgTimeMs = const Value.absent(),
    this.lastMsgSenderUid = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.unreadGiftCount = const Value.absent(),
    this.isOfficial = const Value.absent(),
    this.versionId = const Value.absent(),
    this.remoteSyncAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.draftText = const Value.absent(),
    this.extraJson = const Value.absent(),
    this.muteFlag = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : contactId = Value(contactId);
  static Insertable<ConversationTableData> custom({
    Expression<String>? contactId,
    Expression<int>? peerUid,
    Expression<String>? peerName,
    Expression<String>? peerAvatar,
    Expression<int>? contactType,
    Expression<int>? contactBusType,
    Expression<int>? remoteContactId,
    Expression<String>? lastMsgLocalId,
    Expression<int>? lastMsgRemoteId,
    Expression<int>? lastMsgType,
    Expression<String>? lastMsgPreview,
    Expression<int>? lastMsgTimeMs,
    Expression<int>? lastMsgSenderUid,
    Expression<int>? unreadCount,
    Expression<int>? unreadGiftCount,
    Expression<bool>? isOfficial,
    Expression<int>? versionId,
    Expression<int>? remoteSyncAt,
    Expression<int>? localUpdatedAt,
    Expression<String>? draftText,
    Expression<String>? extraJson,
    Expression<bool>? muteFlag,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (contactId != null) 'contact_id': contactId,
      if (peerUid != null) 'peer_uid': peerUid,
      if (peerName != null) 'peer_name': peerName,
      if (peerAvatar != null) 'peer_avatar': peerAvatar,
      if (contactType != null) 'contact_type': contactType,
      if (contactBusType != null) 'contact_bus_type': contactBusType,
      if (remoteContactId != null) 'remote_contact_id': remoteContactId,
      if (lastMsgLocalId != null) 'last_msg_local_id': lastMsgLocalId,
      if (lastMsgRemoteId != null) 'last_msg_remote_id': lastMsgRemoteId,
      if (lastMsgType != null) 'last_msg_type': lastMsgType,
      if (lastMsgPreview != null) 'last_msg_preview': lastMsgPreview,
      if (lastMsgTimeMs != null) 'last_msg_time_ms': lastMsgTimeMs,
      if (lastMsgSenderUid != null) 'last_msg_sender_uid': lastMsgSenderUid,
      if (unreadCount != null) 'unread_count': unreadCount,
      if (unreadGiftCount != null) 'unread_gift_count': unreadGiftCount,
      if (isOfficial != null) 'is_official': isOfficial,
      if (versionId != null) 'version_id': versionId,
      if (remoteSyncAt != null) 'remote_sync_at': remoteSyncAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (draftText != null) 'draft_text': draftText,
      if (extraJson != null) 'extra_json': extraJson,
      if (muteFlag != null) 'mute_flag': muteFlag,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConversationTableCompanion copyWith({
    Value<String>? contactId,
    Value<int?>? peerUid,
    Value<String?>? peerName,
    Value<String?>? peerAvatar,
    Value<int?>? contactType,
    Value<int>? contactBusType,
    Value<int?>? remoteContactId,
    Value<String?>? lastMsgLocalId,
    Value<int?>? lastMsgRemoteId,
    Value<int?>? lastMsgType,
    Value<String?>? lastMsgPreview,
    Value<int?>? lastMsgTimeMs,
    Value<int?>? lastMsgSenderUid,
    Value<int>? unreadCount,
    Value<int>? unreadGiftCount,
    Value<bool>? isOfficial,
    Value<int?>? versionId,
    Value<int?>? remoteSyncAt,
    Value<int>? localUpdatedAt,
    Value<String?>? draftText,
    Value<String?>? extraJson,
    Value<bool>? muteFlag,
    Value<int>? rowid,
  }) {
    return ConversationTableCompanion(
      contactId: contactId ?? this.contactId,
      peerUid: peerUid ?? this.peerUid,
      peerName: peerName ?? this.peerName,
      peerAvatar: peerAvatar ?? this.peerAvatar,
      contactType: contactType ?? this.contactType,
      contactBusType: contactBusType ?? this.contactBusType,
      remoteContactId: remoteContactId ?? this.remoteContactId,
      lastMsgLocalId: lastMsgLocalId ?? this.lastMsgLocalId,
      lastMsgRemoteId: lastMsgRemoteId ?? this.lastMsgRemoteId,
      lastMsgType: lastMsgType ?? this.lastMsgType,
      lastMsgPreview: lastMsgPreview ?? this.lastMsgPreview,
      lastMsgTimeMs: lastMsgTimeMs ?? this.lastMsgTimeMs,
      lastMsgSenderUid: lastMsgSenderUid ?? this.lastMsgSenderUid,
      unreadCount: unreadCount ?? this.unreadCount,
      unreadGiftCount: unreadGiftCount ?? this.unreadGiftCount,
      isOfficial: isOfficial ?? this.isOfficial,
      versionId: versionId ?? this.versionId,
      remoteSyncAt: remoteSyncAt ?? this.remoteSyncAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      draftText: draftText ?? this.draftText,
      extraJson: extraJson ?? this.extraJson,
      muteFlag: muteFlag ?? this.muteFlag,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (contactId.present) {
      map['contact_id'] = Variable<String>(contactId.value);
    }
    if (peerUid.present) {
      map['peer_uid'] = Variable<int>(peerUid.value);
    }
    if (peerName.present) {
      map['peer_name'] = Variable<String>(peerName.value);
    }
    if (peerAvatar.present) {
      map['peer_avatar'] = Variable<String>(peerAvatar.value);
    }
    if (contactType.present) {
      map['contact_type'] = Variable<int>(contactType.value);
    }
    if (contactBusType.present) {
      map['contact_bus_type'] = Variable<int>(contactBusType.value);
    }
    if (remoteContactId.present) {
      map['remote_contact_id'] = Variable<int>(remoteContactId.value);
    }
    if (lastMsgLocalId.present) {
      map['last_msg_local_id'] = Variable<String>(lastMsgLocalId.value);
    }
    if (lastMsgRemoteId.present) {
      map['last_msg_remote_id'] = Variable<int>(lastMsgRemoteId.value);
    }
    if (lastMsgType.present) {
      map['last_msg_type'] = Variable<int>(lastMsgType.value);
    }
    if (lastMsgPreview.present) {
      map['last_msg_preview'] = Variable<String>(lastMsgPreview.value);
    }
    if (lastMsgTimeMs.present) {
      map['last_msg_time_ms'] = Variable<int>(lastMsgTimeMs.value);
    }
    if (lastMsgSenderUid.present) {
      map['last_msg_sender_uid'] = Variable<int>(lastMsgSenderUid.value);
    }
    if (unreadCount.present) {
      map['unread_count'] = Variable<int>(unreadCount.value);
    }
    if (unreadGiftCount.present) {
      map['unread_gift_count'] = Variable<int>(unreadGiftCount.value);
    }
    if (isOfficial.present) {
      map['is_official'] = Variable<bool>(isOfficial.value);
    }
    if (versionId.present) {
      map['version_id'] = Variable<int>(versionId.value);
    }
    if (remoteSyncAt.present) {
      map['remote_sync_at'] = Variable<int>(remoteSyncAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<int>(localUpdatedAt.value);
    }
    if (draftText.present) {
      map['draft_text'] = Variable<String>(draftText.value);
    }
    if (extraJson.present) {
      map['extra_json'] = Variable<String>(extraJson.value);
    }
    if (muteFlag.present) {
      map['mute_flag'] = Variable<bool>(muteFlag.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConversationTableCompanion(')
          ..write('contactId: $contactId, ')
          ..write('peerUid: $peerUid, ')
          ..write('peerName: $peerName, ')
          ..write('peerAvatar: $peerAvatar, ')
          ..write('contactType: $contactType, ')
          ..write('contactBusType: $contactBusType, ')
          ..write('remoteContactId: $remoteContactId, ')
          ..write('lastMsgLocalId: $lastMsgLocalId, ')
          ..write('lastMsgRemoteId: $lastMsgRemoteId, ')
          ..write('lastMsgType: $lastMsgType, ')
          ..write('lastMsgPreview: $lastMsgPreview, ')
          ..write('lastMsgTimeMs: $lastMsgTimeMs, ')
          ..write('lastMsgSenderUid: $lastMsgSenderUid, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('unreadGiftCount: $unreadGiftCount, ')
          ..write('isOfficial: $isOfficial, ')
          ..write('versionId: $versionId, ')
          ..write('remoteSyncAt: $remoteSyncAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('draftText: $draftText, ')
          ..write('extraJson: $extraJson, ')
          ..write('muteFlag: $muteFlag, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MessageTableTable extends MessageTable
    with TableInfo<$MessageTableTable, MessageTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessageTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _contactIdMeta = const VerificationMeta(
    'contactId',
  );
  @override
  late final GeneratedColumn<String> contactId = GeneratedColumn<String>(
    'contact_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localIdMeta = const VerificationMeta(
    'localId',
  );
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
    'local_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _msgIdMeta = const VerificationMeta('msgId');
  @override
  late final GeneratedColumn<int> msgId = GeneratedColumn<int>(
    'msg_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _senderUidMeta = const VerificationMeta(
    'senderUid',
  );
  @override
  late final GeneratedColumn<int> senderUid = GeneratedColumn<int>(
    'sender_uid',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receiverUidMeta = const VerificationMeta(
    'receiverUid',
  );
  @override
  late final GeneratedColumn<int> receiverUid = GeneratedColumn<int>(
    'receiver_uid',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _msgTypeMeta = const VerificationMeta(
    'msgType',
  );
  @override
  late final GeneratedColumn<int> msgType = GeneratedColumn<int>(
    'msg_type',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createTimeMsMeta = const VerificationMeta(
    'createTimeMs',
  );
  @override
  late final GeneratedColumn<int> createTimeMs = GeneratedColumn<int>(
    'create_time_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updateTimeMsMeta = const VerificationMeta(
    'updateTimeMs',
  );
  @override
  late final GeneratedColumn<int> updateTimeMs = GeneratedColumn<int>(
    'update_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
    'is_read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_read" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _richContentJsonMeta = const VerificationMeta(
    'richContentJson',
  );
  @override
  late final GeneratedColumn<String> richContentJson = GeneratedColumn<String>(
    'rich_content_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _translationsJsonMeta = const VerificationMeta(
    'translationsJson',
  );
  @override
  late final GeneratedColumn<String> translationsJson = GeneratedColumn<String>(
    'translations_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _attachmentLocalPathMeta =
      const VerificationMeta('attachmentLocalPath');
  @override
  late final GeneratedColumn<String> attachmentLocalPath =
      GeneratedColumn<String>(
        'attachment_local_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _thumbLocalPathMeta = const VerificationMeta(
    'thumbLocalPath',
  );
  @override
  late final GeneratedColumn<String> thumbLocalPath = GeneratedColumn<String>(
    'thumb_local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extraJsonMeta = const VerificationMeta(
    'extraJson',
  );
  @override
  late final GeneratedColumn<String> extraJson = GeneratedColumn<String>(
    'extra_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contactId,
    localId,
    msgId,
    senderUid,
    receiverUid,
    msgType,
    status,
    sequence,
    createTimeMs,
    updateTimeMs,
    isRead,
    richContentJson,
    translationsJson,
    attachmentLocalPath,
    thumbLocalPath,
    extraJson,
    isDeleted,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'message_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contact_id')) {
      context.handle(
        _contactIdMeta,
        contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta),
      );
    } else if (isInserting) {
      context.missing(_contactIdMeta);
    }
    if (data.containsKey('local_id')) {
      context.handle(
        _localIdMeta,
        localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta),
      );
    }
    if (data.containsKey('msg_id')) {
      context.handle(
        _msgIdMeta,
        msgId.isAcceptableOrUnknown(data['msg_id']!, _msgIdMeta),
      );
    }
    if (data.containsKey('sender_uid')) {
      context.handle(
        _senderUidMeta,
        senderUid.isAcceptableOrUnknown(data['sender_uid']!, _senderUidMeta),
      );
    }
    if (data.containsKey('receiver_uid')) {
      context.handle(
        _receiverUidMeta,
        receiverUid.isAcceptableOrUnknown(
          data['receiver_uid']!,
          _receiverUidMeta,
        ),
      );
    }
    if (data.containsKey('msg_type')) {
      context.handle(
        _msgTypeMeta,
        msgType.isAcceptableOrUnknown(data['msg_type']!, _msgTypeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    }
    if (data.containsKey('create_time_ms')) {
      context.handle(
        _createTimeMsMeta,
        createTimeMs.isAcceptableOrUnknown(
          data['create_time_ms']!,
          _createTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('update_time_ms')) {
      context.handle(
        _updateTimeMsMeta,
        updateTimeMs.isAcceptableOrUnknown(
          data['update_time_ms']!,
          _updateTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('is_read')) {
      context.handle(
        _isReadMeta,
        isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta),
      );
    }
    if (data.containsKey('rich_content_json')) {
      context.handle(
        _richContentJsonMeta,
        richContentJson.isAcceptableOrUnknown(
          data['rich_content_json']!,
          _richContentJsonMeta,
        ),
      );
    }
    if (data.containsKey('translations_json')) {
      context.handle(
        _translationsJsonMeta,
        translationsJson.isAcceptableOrUnknown(
          data['translations_json']!,
          _translationsJsonMeta,
        ),
      );
    }
    if (data.containsKey('attachment_local_path')) {
      context.handle(
        _attachmentLocalPathMeta,
        attachmentLocalPath.isAcceptableOrUnknown(
          data['attachment_local_path']!,
          _attachmentLocalPathMeta,
        ),
      );
    }
    if (data.containsKey('thumb_local_path')) {
      context.handle(
        _thumbLocalPathMeta,
        thumbLocalPath.isAcceptableOrUnknown(
          data['thumb_local_path']!,
          _thumbLocalPathMeta,
        ),
      );
    }
    if (data.containsKey('extra_json')) {
      context.handle(
        _extraJsonMeta,
        extraJson.isAcceptableOrUnknown(data['extra_json']!, _extraJsonMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {contactId, msgId},
    {contactId, localId},
  ];
  @override
  MessageTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contactId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_id'],
      )!,
      localId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_id'],
      ),
      msgId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}msg_id'],
      ),
      senderUid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sender_uid'],
      ),
      receiverUid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}receiver_uid'],
      ),
      msgType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}msg_type'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      ),
      createTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}create_time_ms'],
      )!,
      updateTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}update_time_ms'],
      ),
      isRead: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_read'],
      )!,
      richContentJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rich_content_json'],
      )!,
      translationsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translations_json'],
      )!,
      attachmentLocalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachment_local_path'],
      ),
      thumbLocalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumb_local_path'],
      ),
      extraJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra_json'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $MessageTableTable createAlias(String alias) {
    return $MessageTableTable(attachedDatabase, alias);
  }
}

class MessageTableData extends DataClass
    implements Insertable<MessageTableData> {
  final int id;
  final String contactId;
  final String? localId;
  final int? msgId;
  final int? senderUid;
  final int? receiverUid;
  final int? msgType;
  final int status;
  final int? sequence;
  final int createTimeMs;
  final int? updateTimeMs;
  final bool isRead;
  final String richContentJson;

  /// 缓存文本消息翻译结果，JSON Map：语言 -> 翻译文本。
  final String translationsJson;
  final String? attachmentLocalPath;
  final String? thumbLocalPath;
  final String? extraJson;
  final bool isDeleted;
  final bool isSynced;
  const MessageTableData({
    required this.id,
    required this.contactId,
    this.localId,
    this.msgId,
    this.senderUid,
    this.receiverUid,
    this.msgType,
    required this.status,
    this.sequence,
    required this.createTimeMs,
    this.updateTimeMs,
    required this.isRead,
    required this.richContentJson,
    required this.translationsJson,
    this.attachmentLocalPath,
    this.thumbLocalPath,
    this.extraJson,
    required this.isDeleted,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['contact_id'] = Variable<String>(contactId);
    if (!nullToAbsent || localId != null) {
      map['local_id'] = Variable<String>(localId);
    }
    if (!nullToAbsent || msgId != null) {
      map['msg_id'] = Variable<int>(msgId);
    }
    if (!nullToAbsent || senderUid != null) {
      map['sender_uid'] = Variable<int>(senderUid);
    }
    if (!nullToAbsent || receiverUid != null) {
      map['receiver_uid'] = Variable<int>(receiverUid);
    }
    if (!nullToAbsent || msgType != null) {
      map['msg_type'] = Variable<int>(msgType);
    }
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || sequence != null) {
      map['sequence'] = Variable<int>(sequence);
    }
    map['create_time_ms'] = Variable<int>(createTimeMs);
    if (!nullToAbsent || updateTimeMs != null) {
      map['update_time_ms'] = Variable<int>(updateTimeMs);
    }
    map['is_read'] = Variable<bool>(isRead);
    map['rich_content_json'] = Variable<String>(richContentJson);
    map['translations_json'] = Variable<String>(translationsJson);
    if (!nullToAbsent || attachmentLocalPath != null) {
      map['attachment_local_path'] = Variable<String>(attachmentLocalPath);
    }
    if (!nullToAbsent || thumbLocalPath != null) {
      map['thumb_local_path'] = Variable<String>(thumbLocalPath);
    }
    if (!nullToAbsent || extraJson != null) {
      map['extra_json'] = Variable<String>(extraJson);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  MessageTableCompanion toCompanion(bool nullToAbsent) {
    return MessageTableCompanion(
      id: Value(id),
      contactId: Value(contactId),
      localId: localId == null && nullToAbsent
          ? const Value.absent()
          : Value(localId),
      msgId: msgId == null && nullToAbsent
          ? const Value.absent()
          : Value(msgId),
      senderUid: senderUid == null && nullToAbsent
          ? const Value.absent()
          : Value(senderUid),
      receiverUid: receiverUid == null && nullToAbsent
          ? const Value.absent()
          : Value(receiverUid),
      msgType: msgType == null && nullToAbsent
          ? const Value.absent()
          : Value(msgType),
      status: Value(status),
      sequence: sequence == null && nullToAbsent
          ? const Value.absent()
          : Value(sequence),
      createTimeMs: Value(createTimeMs),
      updateTimeMs: updateTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(updateTimeMs),
      isRead: Value(isRead),
      richContentJson: Value(richContentJson),
      translationsJson: Value(translationsJson),
      attachmentLocalPath: attachmentLocalPath == null && nullToAbsent
          ? const Value.absent()
          : Value(attachmentLocalPath),
      thumbLocalPath: thumbLocalPath == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbLocalPath),
      extraJson: extraJson == null && nullToAbsent
          ? const Value.absent()
          : Value(extraJson),
      isDeleted: Value(isDeleted),
      isSynced: Value(isSynced),
    );
  }

  factory MessageTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageTableData(
      id: serializer.fromJson<int>(json['id']),
      contactId: serializer.fromJson<String>(json['contactId']),
      localId: serializer.fromJson<String?>(json['localId']),
      msgId: serializer.fromJson<int?>(json['msgId']),
      senderUid: serializer.fromJson<int?>(json['senderUid']),
      receiverUid: serializer.fromJson<int?>(json['receiverUid']),
      msgType: serializer.fromJson<int?>(json['msgType']),
      status: serializer.fromJson<int>(json['status']),
      sequence: serializer.fromJson<int?>(json['sequence']),
      createTimeMs: serializer.fromJson<int>(json['createTimeMs']),
      updateTimeMs: serializer.fromJson<int?>(json['updateTimeMs']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      richContentJson: serializer.fromJson<String>(json['richContentJson']),
      translationsJson: serializer.fromJson<String>(json['translationsJson']),
      attachmentLocalPath: serializer.fromJson<String?>(
        json['attachmentLocalPath'],
      ),
      thumbLocalPath: serializer.fromJson<String?>(json['thumbLocalPath']),
      extraJson: serializer.fromJson<String?>(json['extraJson']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contactId': serializer.toJson<String>(contactId),
      'localId': serializer.toJson<String?>(localId),
      'msgId': serializer.toJson<int?>(msgId),
      'senderUid': serializer.toJson<int?>(senderUid),
      'receiverUid': serializer.toJson<int?>(receiverUid),
      'msgType': serializer.toJson<int?>(msgType),
      'status': serializer.toJson<int>(status),
      'sequence': serializer.toJson<int?>(sequence),
      'createTimeMs': serializer.toJson<int>(createTimeMs),
      'updateTimeMs': serializer.toJson<int?>(updateTimeMs),
      'isRead': serializer.toJson<bool>(isRead),
      'richContentJson': serializer.toJson<String>(richContentJson),
      'translationsJson': serializer.toJson<String>(translationsJson),
      'attachmentLocalPath': serializer.toJson<String?>(attachmentLocalPath),
      'thumbLocalPath': serializer.toJson<String?>(thumbLocalPath),
      'extraJson': serializer.toJson<String?>(extraJson),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  MessageTableData copyWith({
    int? id,
    String? contactId,
    Value<String?> localId = const Value.absent(),
    Value<int?> msgId = const Value.absent(),
    Value<int?> senderUid = const Value.absent(),
    Value<int?> receiverUid = const Value.absent(),
    Value<int?> msgType = const Value.absent(),
    int? status,
    Value<int?> sequence = const Value.absent(),
    int? createTimeMs,
    Value<int?> updateTimeMs = const Value.absent(),
    bool? isRead,
    String? richContentJson,
    String? translationsJson,
    Value<String?> attachmentLocalPath = const Value.absent(),
    Value<String?> thumbLocalPath = const Value.absent(),
    Value<String?> extraJson = const Value.absent(),
    bool? isDeleted,
    bool? isSynced,
  }) => MessageTableData(
    id: id ?? this.id,
    contactId: contactId ?? this.contactId,
    localId: localId.present ? localId.value : this.localId,
    msgId: msgId.present ? msgId.value : this.msgId,
    senderUid: senderUid.present ? senderUid.value : this.senderUid,
    receiverUid: receiverUid.present ? receiverUid.value : this.receiverUid,
    msgType: msgType.present ? msgType.value : this.msgType,
    status: status ?? this.status,
    sequence: sequence.present ? sequence.value : this.sequence,
    createTimeMs: createTimeMs ?? this.createTimeMs,
    updateTimeMs: updateTimeMs.present ? updateTimeMs.value : this.updateTimeMs,
    isRead: isRead ?? this.isRead,
    richContentJson: richContentJson ?? this.richContentJson,
    translationsJson: translationsJson ?? this.translationsJson,
    attachmentLocalPath: attachmentLocalPath.present
        ? attachmentLocalPath.value
        : this.attachmentLocalPath,
    thumbLocalPath: thumbLocalPath.present
        ? thumbLocalPath.value
        : this.thumbLocalPath,
    extraJson: extraJson.present ? extraJson.value : this.extraJson,
    isDeleted: isDeleted ?? this.isDeleted,
    isSynced: isSynced ?? this.isSynced,
  );
  MessageTableData copyWithCompanion(MessageTableCompanion data) {
    return MessageTableData(
      id: data.id.present ? data.id.value : this.id,
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      localId: data.localId.present ? data.localId.value : this.localId,
      msgId: data.msgId.present ? data.msgId.value : this.msgId,
      senderUid: data.senderUid.present ? data.senderUid.value : this.senderUid,
      receiverUid: data.receiverUid.present
          ? data.receiverUid.value
          : this.receiverUid,
      msgType: data.msgType.present ? data.msgType.value : this.msgType,
      status: data.status.present ? data.status.value : this.status,
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      createTimeMs: data.createTimeMs.present
          ? data.createTimeMs.value
          : this.createTimeMs,
      updateTimeMs: data.updateTimeMs.present
          ? data.updateTimeMs.value
          : this.updateTimeMs,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      richContentJson: data.richContentJson.present
          ? data.richContentJson.value
          : this.richContentJson,
      translationsJson: data.translationsJson.present
          ? data.translationsJson.value
          : this.translationsJson,
      attachmentLocalPath: data.attachmentLocalPath.present
          ? data.attachmentLocalPath.value
          : this.attachmentLocalPath,
      thumbLocalPath: data.thumbLocalPath.present
          ? data.thumbLocalPath.value
          : this.thumbLocalPath,
      extraJson: data.extraJson.present ? data.extraJson.value : this.extraJson,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageTableData(')
          ..write('id: $id, ')
          ..write('contactId: $contactId, ')
          ..write('localId: $localId, ')
          ..write('msgId: $msgId, ')
          ..write('senderUid: $senderUid, ')
          ..write('receiverUid: $receiverUid, ')
          ..write('msgType: $msgType, ')
          ..write('status: $status, ')
          ..write('sequence: $sequence, ')
          ..write('createTimeMs: $createTimeMs, ')
          ..write('updateTimeMs: $updateTimeMs, ')
          ..write('isRead: $isRead, ')
          ..write('richContentJson: $richContentJson, ')
          ..write('translationsJson: $translationsJson, ')
          ..write('attachmentLocalPath: $attachmentLocalPath, ')
          ..write('thumbLocalPath: $thumbLocalPath, ')
          ..write('extraJson: $extraJson, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    contactId,
    localId,
    msgId,
    senderUid,
    receiverUid,
    msgType,
    status,
    sequence,
    createTimeMs,
    updateTimeMs,
    isRead,
    richContentJson,
    translationsJson,
    attachmentLocalPath,
    thumbLocalPath,
    extraJson,
    isDeleted,
    isSynced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageTableData &&
          other.id == this.id &&
          other.contactId == this.contactId &&
          other.localId == this.localId &&
          other.msgId == this.msgId &&
          other.senderUid == this.senderUid &&
          other.receiverUid == this.receiverUid &&
          other.msgType == this.msgType &&
          other.status == this.status &&
          other.sequence == this.sequence &&
          other.createTimeMs == this.createTimeMs &&
          other.updateTimeMs == this.updateTimeMs &&
          other.isRead == this.isRead &&
          other.richContentJson == this.richContentJson &&
          other.translationsJson == this.translationsJson &&
          other.attachmentLocalPath == this.attachmentLocalPath &&
          other.thumbLocalPath == this.thumbLocalPath &&
          other.extraJson == this.extraJson &&
          other.isDeleted == this.isDeleted &&
          other.isSynced == this.isSynced);
}

class MessageTableCompanion extends UpdateCompanion<MessageTableData> {
  final Value<int> id;
  final Value<String> contactId;
  final Value<String?> localId;
  final Value<int?> msgId;
  final Value<int?> senderUid;
  final Value<int?> receiverUid;
  final Value<int?> msgType;
  final Value<int> status;
  final Value<int?> sequence;
  final Value<int> createTimeMs;
  final Value<int?> updateTimeMs;
  final Value<bool> isRead;
  final Value<String> richContentJson;
  final Value<String> translationsJson;
  final Value<String?> attachmentLocalPath;
  final Value<String?> thumbLocalPath;
  final Value<String?> extraJson;
  final Value<bool> isDeleted;
  final Value<bool> isSynced;
  const MessageTableCompanion({
    this.id = const Value.absent(),
    this.contactId = const Value.absent(),
    this.localId = const Value.absent(),
    this.msgId = const Value.absent(),
    this.senderUid = const Value.absent(),
    this.receiverUid = const Value.absent(),
    this.msgType = const Value.absent(),
    this.status = const Value.absent(),
    this.sequence = const Value.absent(),
    this.createTimeMs = const Value.absent(),
    this.updateTimeMs = const Value.absent(),
    this.isRead = const Value.absent(),
    this.richContentJson = const Value.absent(),
    this.translationsJson = const Value.absent(),
    this.attachmentLocalPath = const Value.absent(),
    this.thumbLocalPath = const Value.absent(),
    this.extraJson = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  MessageTableCompanion.insert({
    this.id = const Value.absent(),
    required String contactId,
    this.localId = const Value.absent(),
    this.msgId = const Value.absent(),
    this.senderUid = const Value.absent(),
    this.receiverUid = const Value.absent(),
    this.msgType = const Value.absent(),
    this.status = const Value.absent(),
    this.sequence = const Value.absent(),
    this.createTimeMs = const Value.absent(),
    this.updateTimeMs = const Value.absent(),
    this.isRead = const Value.absent(),
    this.richContentJson = const Value.absent(),
    this.translationsJson = const Value.absent(),
    this.attachmentLocalPath = const Value.absent(),
    this.thumbLocalPath = const Value.absent(),
    this.extraJson = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : contactId = Value(contactId);
  static Insertable<MessageTableData> custom({
    Expression<int>? id,
    Expression<String>? contactId,
    Expression<String>? localId,
    Expression<int>? msgId,
    Expression<int>? senderUid,
    Expression<int>? receiverUid,
    Expression<int>? msgType,
    Expression<int>? status,
    Expression<int>? sequence,
    Expression<int>? createTimeMs,
    Expression<int>? updateTimeMs,
    Expression<bool>? isRead,
    Expression<String>? richContentJson,
    Expression<String>? translationsJson,
    Expression<String>? attachmentLocalPath,
    Expression<String>? thumbLocalPath,
    Expression<String>? extraJson,
    Expression<bool>? isDeleted,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contactId != null) 'contact_id': contactId,
      if (localId != null) 'local_id': localId,
      if (msgId != null) 'msg_id': msgId,
      if (senderUid != null) 'sender_uid': senderUid,
      if (receiverUid != null) 'receiver_uid': receiverUid,
      if (msgType != null) 'msg_type': msgType,
      if (status != null) 'status': status,
      if (sequence != null) 'sequence': sequence,
      if (createTimeMs != null) 'create_time_ms': createTimeMs,
      if (updateTimeMs != null) 'update_time_ms': updateTimeMs,
      if (isRead != null) 'is_read': isRead,
      if (richContentJson != null) 'rich_content_json': richContentJson,
      if (translationsJson != null) 'translations_json': translationsJson,
      if (attachmentLocalPath != null)
        'attachment_local_path': attachmentLocalPath,
      if (thumbLocalPath != null) 'thumb_local_path': thumbLocalPath,
      if (extraJson != null) 'extra_json': extraJson,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  MessageTableCompanion copyWith({
    Value<int>? id,
    Value<String>? contactId,
    Value<String?>? localId,
    Value<int?>? msgId,
    Value<int?>? senderUid,
    Value<int?>? receiverUid,
    Value<int?>? msgType,
    Value<int>? status,
    Value<int?>? sequence,
    Value<int>? createTimeMs,
    Value<int?>? updateTimeMs,
    Value<bool>? isRead,
    Value<String>? richContentJson,
    Value<String>? translationsJson,
    Value<String?>? attachmentLocalPath,
    Value<String?>? thumbLocalPath,
    Value<String?>? extraJson,
    Value<bool>? isDeleted,
    Value<bool>? isSynced,
  }) {
    return MessageTableCompanion(
      id: id ?? this.id,
      contactId: contactId ?? this.contactId,
      localId: localId ?? this.localId,
      msgId: msgId ?? this.msgId,
      senderUid: senderUid ?? this.senderUid,
      receiverUid: receiverUid ?? this.receiverUid,
      msgType: msgType ?? this.msgType,
      status: status ?? this.status,
      sequence: sequence ?? this.sequence,
      createTimeMs: createTimeMs ?? this.createTimeMs,
      updateTimeMs: updateTimeMs ?? this.updateTimeMs,
      isRead: isRead ?? this.isRead,
      richContentJson: richContentJson ?? this.richContentJson,
      translationsJson: translationsJson ?? this.translationsJson,
      attachmentLocalPath: attachmentLocalPath ?? this.attachmentLocalPath,
      thumbLocalPath: thumbLocalPath ?? this.thumbLocalPath,
      extraJson: extraJson ?? this.extraJson,
      isDeleted: isDeleted ?? this.isDeleted,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contactId.present) {
      map['contact_id'] = Variable<String>(contactId.value);
    }
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (msgId.present) {
      map['msg_id'] = Variable<int>(msgId.value);
    }
    if (senderUid.present) {
      map['sender_uid'] = Variable<int>(senderUid.value);
    }
    if (receiverUid.present) {
      map['receiver_uid'] = Variable<int>(receiverUid.value);
    }
    if (msgType.present) {
      map['msg_type'] = Variable<int>(msgType.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (createTimeMs.present) {
      map['create_time_ms'] = Variable<int>(createTimeMs.value);
    }
    if (updateTimeMs.present) {
      map['update_time_ms'] = Variable<int>(updateTimeMs.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (richContentJson.present) {
      map['rich_content_json'] = Variable<String>(richContentJson.value);
    }
    if (translationsJson.present) {
      map['translations_json'] = Variable<String>(translationsJson.value);
    }
    if (attachmentLocalPath.present) {
      map['attachment_local_path'] = Variable<String>(
        attachmentLocalPath.value,
      );
    }
    if (thumbLocalPath.present) {
      map['thumb_local_path'] = Variable<String>(thumbLocalPath.value);
    }
    if (extraJson.present) {
      map['extra_json'] = Variable<String>(extraJson.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessageTableCompanion(')
          ..write('id: $id, ')
          ..write('contactId: $contactId, ')
          ..write('localId: $localId, ')
          ..write('msgId: $msgId, ')
          ..write('senderUid: $senderUid, ')
          ..write('receiverUid: $receiverUid, ')
          ..write('msgType: $msgType, ')
          ..write('status: $status, ')
          ..write('sequence: $sequence, ')
          ..write('createTimeMs: $createTimeMs, ')
          ..write('updateTimeMs: $updateTimeMs, ')
          ..write('isRead: $isRead, ')
          ..write('richContentJson: $richContentJson, ')
          ..write('translationsJson: $translationsJson, ')
          ..write('attachmentLocalPath: $attachmentLocalPath, ')
          ..write('thumbLocalPath: $thumbLocalPath, ')
          ..write('extraJson: $extraJson, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $SyncStateTableTable extends SyncStateTable
    with TableInfo<$SyncStateTableTable, SyncStateTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStateTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _contactIdMeta = const VerificationMeta(
    'contactId',
  );
  @override
  late final GeneratedColumn<String> contactId = GeneratedColumn<String>(
    'contact_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastPullMsgSeqMeta = const VerificationMeta(
    'lastPullMsgSeq',
  );
  @override
  late final GeneratedColumn<int> lastPullMsgSeq = GeneratedColumn<int>(
    'last_pull_msg_seq',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPullTimeMsMeta = const VerificationMeta(
    'lastPullTimeMs',
  );
  @override
  late final GeneratedColumn<int> lastPullTimeMs = GeneratedColumn<int>(
    'last_pull_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasMoreRemoteMeta = const VerificationMeta(
    'hasMoreRemote',
  );
  @override
  late final GeneratedColumn<bool> hasMoreRemote = GeneratedColumn<bool>(
    'has_more_remote',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_more_remote" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _syncVersionIdMeta = const VerificationMeta(
    'syncVersionId',
  );
  @override
  late final GeneratedColumn<int> syncVersionId = GeneratedColumn<int>(
    'sync_version_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastAckMsgIdMeta = const VerificationMeta(
    'lastAckMsgId',
  );
  @override
  late final GeneratedColumn<int> lastAckMsgId = GeneratedColumn<int>(
    'last_ack_msg_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastAckTimeMsMeta = const VerificationMeta(
    'lastAckTimeMs',
  );
  @override
  late final GeneratedColumn<int> lastAckTimeMs = GeneratedColumn<int>(
    'last_ack_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    contactId,
    lastPullMsgSeq,
    lastPullTimeMs,
    hasMoreRemote,
    syncVersionId,
    lastAckMsgId,
    lastAckTimeMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_state_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncStateTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('contact_id')) {
      context.handle(
        _contactIdMeta,
        contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta),
      );
    } else if (isInserting) {
      context.missing(_contactIdMeta);
    }
    if (data.containsKey('last_pull_msg_seq')) {
      context.handle(
        _lastPullMsgSeqMeta,
        lastPullMsgSeq.isAcceptableOrUnknown(
          data['last_pull_msg_seq']!,
          _lastPullMsgSeqMeta,
        ),
      );
    }
    if (data.containsKey('last_pull_time_ms')) {
      context.handle(
        _lastPullTimeMsMeta,
        lastPullTimeMs.isAcceptableOrUnknown(
          data['last_pull_time_ms']!,
          _lastPullTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('has_more_remote')) {
      context.handle(
        _hasMoreRemoteMeta,
        hasMoreRemote.isAcceptableOrUnknown(
          data['has_more_remote']!,
          _hasMoreRemoteMeta,
        ),
      );
    }
    if (data.containsKey('sync_version_id')) {
      context.handle(
        _syncVersionIdMeta,
        syncVersionId.isAcceptableOrUnknown(
          data['sync_version_id']!,
          _syncVersionIdMeta,
        ),
      );
    }
    if (data.containsKey('last_ack_msg_id')) {
      context.handle(
        _lastAckMsgIdMeta,
        lastAckMsgId.isAcceptableOrUnknown(
          data['last_ack_msg_id']!,
          _lastAckMsgIdMeta,
        ),
      );
    }
    if (data.containsKey('last_ack_time_ms')) {
      context.handle(
        _lastAckTimeMsMeta,
        lastAckTimeMs.isAcceptableOrUnknown(
          data['last_ack_time_ms']!,
          _lastAckTimeMsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {contactId};
  @override
  SyncStateTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStateTableData(
      contactId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_id'],
      )!,
      lastPullMsgSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_pull_msg_seq'],
      ),
      lastPullTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_pull_time_ms'],
      ),
      hasMoreRemote: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_more_remote'],
      )!,
      syncVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_version_id'],
      ),
      lastAckMsgId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_ack_msg_id'],
      ),
      lastAckTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_ack_time_ms'],
      ),
    );
  }

  @override
  $SyncStateTableTable createAlias(String alias) {
    return $SyncStateTableTable(attachedDatabase, alias);
  }
}

class SyncStateTableData extends DataClass
    implements Insertable<SyncStateTableData> {
  final String contactId;
  final int? lastPullMsgSeq;
  final int? lastPullTimeMs;
  final bool hasMoreRemote;
  final int? syncVersionId;
  final int? lastAckMsgId;
  final int? lastAckTimeMs;
  const SyncStateTableData({
    required this.contactId,
    this.lastPullMsgSeq,
    this.lastPullTimeMs,
    required this.hasMoreRemote,
    this.syncVersionId,
    this.lastAckMsgId,
    this.lastAckTimeMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['contact_id'] = Variable<String>(contactId);
    if (!nullToAbsent || lastPullMsgSeq != null) {
      map['last_pull_msg_seq'] = Variable<int>(lastPullMsgSeq);
    }
    if (!nullToAbsent || lastPullTimeMs != null) {
      map['last_pull_time_ms'] = Variable<int>(lastPullTimeMs);
    }
    map['has_more_remote'] = Variable<bool>(hasMoreRemote);
    if (!nullToAbsent || syncVersionId != null) {
      map['sync_version_id'] = Variable<int>(syncVersionId);
    }
    if (!nullToAbsent || lastAckMsgId != null) {
      map['last_ack_msg_id'] = Variable<int>(lastAckMsgId);
    }
    if (!nullToAbsent || lastAckTimeMs != null) {
      map['last_ack_time_ms'] = Variable<int>(lastAckTimeMs);
    }
    return map;
  }

  SyncStateTableCompanion toCompanion(bool nullToAbsent) {
    return SyncStateTableCompanion(
      contactId: Value(contactId),
      lastPullMsgSeq: lastPullMsgSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPullMsgSeq),
      lastPullTimeMs: lastPullTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPullTimeMs),
      hasMoreRemote: Value(hasMoreRemote),
      syncVersionId: syncVersionId == null && nullToAbsent
          ? const Value.absent()
          : Value(syncVersionId),
      lastAckMsgId: lastAckMsgId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAckMsgId),
      lastAckTimeMs: lastAckTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAckTimeMs),
    );
  }

  factory SyncStateTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStateTableData(
      contactId: serializer.fromJson<String>(json['contactId']),
      lastPullMsgSeq: serializer.fromJson<int?>(json['lastPullMsgSeq']),
      lastPullTimeMs: serializer.fromJson<int?>(json['lastPullTimeMs']),
      hasMoreRemote: serializer.fromJson<bool>(json['hasMoreRemote']),
      syncVersionId: serializer.fromJson<int?>(json['syncVersionId']),
      lastAckMsgId: serializer.fromJson<int?>(json['lastAckMsgId']),
      lastAckTimeMs: serializer.fromJson<int?>(json['lastAckTimeMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'contactId': serializer.toJson<String>(contactId),
      'lastPullMsgSeq': serializer.toJson<int?>(lastPullMsgSeq),
      'lastPullTimeMs': serializer.toJson<int?>(lastPullTimeMs),
      'hasMoreRemote': serializer.toJson<bool>(hasMoreRemote),
      'syncVersionId': serializer.toJson<int?>(syncVersionId),
      'lastAckMsgId': serializer.toJson<int?>(lastAckMsgId),
      'lastAckTimeMs': serializer.toJson<int?>(lastAckTimeMs),
    };
  }

  SyncStateTableData copyWith({
    String? contactId,
    Value<int?> lastPullMsgSeq = const Value.absent(),
    Value<int?> lastPullTimeMs = const Value.absent(),
    bool? hasMoreRemote,
    Value<int?> syncVersionId = const Value.absent(),
    Value<int?> lastAckMsgId = const Value.absent(),
    Value<int?> lastAckTimeMs = const Value.absent(),
  }) => SyncStateTableData(
    contactId: contactId ?? this.contactId,
    lastPullMsgSeq: lastPullMsgSeq.present
        ? lastPullMsgSeq.value
        : this.lastPullMsgSeq,
    lastPullTimeMs: lastPullTimeMs.present
        ? lastPullTimeMs.value
        : this.lastPullTimeMs,
    hasMoreRemote: hasMoreRemote ?? this.hasMoreRemote,
    syncVersionId: syncVersionId.present
        ? syncVersionId.value
        : this.syncVersionId,
    lastAckMsgId: lastAckMsgId.present ? lastAckMsgId.value : this.lastAckMsgId,
    lastAckTimeMs: lastAckTimeMs.present
        ? lastAckTimeMs.value
        : this.lastAckTimeMs,
  );
  SyncStateTableData copyWithCompanion(SyncStateTableCompanion data) {
    return SyncStateTableData(
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      lastPullMsgSeq: data.lastPullMsgSeq.present
          ? data.lastPullMsgSeq.value
          : this.lastPullMsgSeq,
      lastPullTimeMs: data.lastPullTimeMs.present
          ? data.lastPullTimeMs.value
          : this.lastPullTimeMs,
      hasMoreRemote: data.hasMoreRemote.present
          ? data.hasMoreRemote.value
          : this.hasMoreRemote,
      syncVersionId: data.syncVersionId.present
          ? data.syncVersionId.value
          : this.syncVersionId,
      lastAckMsgId: data.lastAckMsgId.present
          ? data.lastAckMsgId.value
          : this.lastAckMsgId,
      lastAckTimeMs: data.lastAckTimeMs.present
          ? data.lastAckTimeMs.value
          : this.lastAckTimeMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateTableData(')
          ..write('contactId: $contactId, ')
          ..write('lastPullMsgSeq: $lastPullMsgSeq, ')
          ..write('lastPullTimeMs: $lastPullTimeMs, ')
          ..write('hasMoreRemote: $hasMoreRemote, ')
          ..write('syncVersionId: $syncVersionId, ')
          ..write('lastAckMsgId: $lastAckMsgId, ')
          ..write('lastAckTimeMs: $lastAckTimeMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    contactId,
    lastPullMsgSeq,
    lastPullTimeMs,
    hasMoreRemote,
    syncVersionId,
    lastAckMsgId,
    lastAckTimeMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStateTableData &&
          other.contactId == this.contactId &&
          other.lastPullMsgSeq == this.lastPullMsgSeq &&
          other.lastPullTimeMs == this.lastPullTimeMs &&
          other.hasMoreRemote == this.hasMoreRemote &&
          other.syncVersionId == this.syncVersionId &&
          other.lastAckMsgId == this.lastAckMsgId &&
          other.lastAckTimeMs == this.lastAckTimeMs);
}

class SyncStateTableCompanion extends UpdateCompanion<SyncStateTableData> {
  final Value<String> contactId;
  final Value<int?> lastPullMsgSeq;
  final Value<int?> lastPullTimeMs;
  final Value<bool> hasMoreRemote;
  final Value<int?> syncVersionId;
  final Value<int?> lastAckMsgId;
  final Value<int?> lastAckTimeMs;
  final Value<int> rowid;
  const SyncStateTableCompanion({
    this.contactId = const Value.absent(),
    this.lastPullMsgSeq = const Value.absent(),
    this.lastPullTimeMs = const Value.absent(),
    this.hasMoreRemote = const Value.absent(),
    this.syncVersionId = const Value.absent(),
    this.lastAckMsgId = const Value.absent(),
    this.lastAckTimeMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStateTableCompanion.insert({
    required String contactId,
    this.lastPullMsgSeq = const Value.absent(),
    this.lastPullTimeMs = const Value.absent(),
    this.hasMoreRemote = const Value.absent(),
    this.syncVersionId = const Value.absent(),
    this.lastAckMsgId = const Value.absent(),
    this.lastAckTimeMs = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : contactId = Value(contactId);
  static Insertable<SyncStateTableData> custom({
    Expression<String>? contactId,
    Expression<int>? lastPullMsgSeq,
    Expression<int>? lastPullTimeMs,
    Expression<bool>? hasMoreRemote,
    Expression<int>? syncVersionId,
    Expression<int>? lastAckMsgId,
    Expression<int>? lastAckTimeMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (contactId != null) 'contact_id': contactId,
      if (lastPullMsgSeq != null) 'last_pull_msg_seq': lastPullMsgSeq,
      if (lastPullTimeMs != null) 'last_pull_time_ms': lastPullTimeMs,
      if (hasMoreRemote != null) 'has_more_remote': hasMoreRemote,
      if (syncVersionId != null) 'sync_version_id': syncVersionId,
      if (lastAckMsgId != null) 'last_ack_msg_id': lastAckMsgId,
      if (lastAckTimeMs != null) 'last_ack_time_ms': lastAckTimeMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStateTableCompanion copyWith({
    Value<String>? contactId,
    Value<int?>? lastPullMsgSeq,
    Value<int?>? lastPullTimeMs,
    Value<bool>? hasMoreRemote,
    Value<int?>? syncVersionId,
    Value<int?>? lastAckMsgId,
    Value<int?>? lastAckTimeMs,
    Value<int>? rowid,
  }) {
    return SyncStateTableCompanion(
      contactId: contactId ?? this.contactId,
      lastPullMsgSeq: lastPullMsgSeq ?? this.lastPullMsgSeq,
      lastPullTimeMs: lastPullTimeMs ?? this.lastPullTimeMs,
      hasMoreRemote: hasMoreRemote ?? this.hasMoreRemote,
      syncVersionId: syncVersionId ?? this.syncVersionId,
      lastAckMsgId: lastAckMsgId ?? this.lastAckMsgId,
      lastAckTimeMs: lastAckTimeMs ?? this.lastAckTimeMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (contactId.present) {
      map['contact_id'] = Variable<String>(contactId.value);
    }
    if (lastPullMsgSeq.present) {
      map['last_pull_msg_seq'] = Variable<int>(lastPullMsgSeq.value);
    }
    if (lastPullTimeMs.present) {
      map['last_pull_time_ms'] = Variable<int>(lastPullTimeMs.value);
    }
    if (hasMoreRemote.present) {
      map['has_more_remote'] = Variable<bool>(hasMoreRemote.value);
    }
    if (syncVersionId.present) {
      map['sync_version_id'] = Variable<int>(syncVersionId.value);
    }
    if (lastAckMsgId.present) {
      map['last_ack_msg_id'] = Variable<int>(lastAckMsgId.value);
    }
    if (lastAckTimeMs.present) {
      map['last_ack_time_ms'] = Variable<int>(lastAckTimeMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateTableCompanion(')
          ..write('contactId: $contactId, ')
          ..write('lastPullMsgSeq: $lastPullMsgSeq, ')
          ..write('lastPullTimeMs: $lastPullTimeMs, ')
          ..write('hasMoreRemote: $hasMoreRemote, ')
          ..write('syncVersionId: $syncVersionId, ')
          ..write('lastAckMsgId: $lastAckMsgId, ')
          ..write('lastAckTimeMs: $lastAckTimeMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingOperationTableTable extends PendingOperationTable
    with TableInfo<$PendingOperationTableTable, PendingOperationTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingOperationTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _opTypeMeta = const VerificationMeta('opType');
  @override
  late final GeneratedColumn<String> opType = GeneratedColumn<String>(
    'op_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactIdMeta = const VerificationMeta(
    'contactId',
  );
  @override
  late final GeneratedColumn<String> contactId = GeneratedColumn<String>(
    'contact_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final GeneratedColumn<int> nextRetryAt = GeneratedColumn<int>(
    'next_retry_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    opType,
    contactId,
    payloadJson,
    retryCount,
    nextRetryAt,
    createdAt,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_operation_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingOperationTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('op_type')) {
      context.handle(
        _opTypeMeta,
        opType.isAcceptableOrUnknown(data['op_type']!, _opTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_opTypeMeta);
    }
    if (data.containsKey('contact_id')) {
      context.handle(
        _contactIdMeta,
        contactId.isAcceptableOrUnknown(data['contact_id']!, _contactIdMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PendingOperationTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingOperationTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      opType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_type'],
      )!,
      contactId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_id'],
      ),
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      ),
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_retry_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $PendingOperationTableTable createAlias(String alias) {
    return $PendingOperationTableTable(attachedDatabase, alias);
  }
}

class PendingOperationTableData extends DataClass
    implements Insertable<PendingOperationTableData> {
  final int id;
  final String opType;
  final String? contactId;
  final String? payloadJson;
  final int retryCount;
  final int? nextRetryAt;
  final int createdAt;
  final String? lastError;
  const PendingOperationTableData({
    required this.id,
    required this.opType,
    this.contactId,
    this.payloadJson,
    required this.retryCount,
    this.nextRetryAt,
    required this.createdAt,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['op_type'] = Variable<String>(opType);
    if (!nullToAbsent || contactId != null) {
      map['contact_id'] = Variable<String>(contactId);
    }
    if (!nullToAbsent || payloadJson != null) {
      map['payload_json'] = Variable<String>(payloadJson);
    }
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<int>(nextRetryAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  PendingOperationTableCompanion toCompanion(bool nullToAbsent) {
    return PendingOperationTableCompanion(
      id: Value(id),
      opType: Value(opType),
      contactId: contactId == null && nullToAbsent
          ? const Value.absent()
          : Value(contactId),
      payloadJson: payloadJson == null && nullToAbsent
          ? const Value.absent()
          : Value(payloadJson),
      retryCount: Value(retryCount),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
      createdAt: Value(createdAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory PendingOperationTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingOperationTableData(
      id: serializer.fromJson<int>(json['id']),
      opType: serializer.fromJson<String>(json['opType']),
      contactId: serializer.fromJson<String?>(json['contactId']),
      payloadJson: serializer.fromJson<String?>(json['payloadJson']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      nextRetryAt: serializer.fromJson<int?>(json['nextRetryAt']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'opType': serializer.toJson<String>(opType),
      'contactId': serializer.toJson<String?>(contactId),
      'payloadJson': serializer.toJson<String?>(payloadJson),
      'retryCount': serializer.toJson<int>(retryCount),
      'nextRetryAt': serializer.toJson<int?>(nextRetryAt),
      'createdAt': serializer.toJson<int>(createdAt),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  PendingOperationTableData copyWith({
    int? id,
    String? opType,
    Value<String?> contactId = const Value.absent(),
    Value<String?> payloadJson = const Value.absent(),
    int? retryCount,
    Value<int?> nextRetryAt = const Value.absent(),
    int? createdAt,
    Value<String?> lastError = const Value.absent(),
  }) => PendingOperationTableData(
    id: id ?? this.id,
    opType: opType ?? this.opType,
    contactId: contactId.present ? contactId.value : this.contactId,
    payloadJson: payloadJson.present ? payloadJson.value : this.payloadJson,
    retryCount: retryCount ?? this.retryCount,
    nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
    createdAt: createdAt ?? this.createdAt,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  PendingOperationTableData copyWithCompanion(
    PendingOperationTableCompanion data,
  ) {
    return PendingOperationTableData(
      id: data.id.present ? data.id.value : this.id,
      opType: data.opType.present ? data.opType.value : this.opType,
      contactId: data.contactId.present ? data.contactId.value : this.contactId,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingOperationTableData(')
          ..write('id: $id, ')
          ..write('opType: $opType, ')
          ..write('contactId: $contactId, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    opType,
    contactId,
    payloadJson,
    retryCount,
    nextRetryAt,
    createdAt,
    lastError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingOperationTableData &&
          other.id == this.id &&
          other.opType == this.opType &&
          other.contactId == this.contactId &&
          other.payloadJson == this.payloadJson &&
          other.retryCount == this.retryCount &&
          other.nextRetryAt == this.nextRetryAt &&
          other.createdAt == this.createdAt &&
          other.lastError == this.lastError);
}

class PendingOperationTableCompanion
    extends UpdateCompanion<PendingOperationTableData> {
  final Value<int> id;
  final Value<String> opType;
  final Value<String?> contactId;
  final Value<String?> payloadJson;
  final Value<int> retryCount;
  final Value<int?> nextRetryAt;
  final Value<int> createdAt;
  final Value<String?> lastError;
  const PendingOperationTableCompanion({
    this.id = const Value.absent(),
    this.opType = const Value.absent(),
    this.contactId = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastError = const Value.absent(),
  });
  PendingOperationTableCompanion.insert({
    this.id = const Value.absent(),
    required String opType,
    this.contactId = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastError = const Value.absent(),
  }) : opType = Value(opType);
  static Insertable<PendingOperationTableData> custom({
    Expression<int>? id,
    Expression<String>? opType,
    Expression<String>? contactId,
    Expression<String>? payloadJson,
    Expression<int>? retryCount,
    Expression<int>? nextRetryAt,
    Expression<int>? createdAt,
    Expression<String>? lastError,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (opType != null) 'op_type': opType,
      if (contactId != null) 'contact_id': contactId,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (retryCount != null) 'retry_count': retryCount,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (createdAt != null) 'created_at': createdAt,
      if (lastError != null) 'last_error': lastError,
    });
  }

  PendingOperationTableCompanion copyWith({
    Value<int>? id,
    Value<String>? opType,
    Value<String?>? contactId,
    Value<String?>? payloadJson,
    Value<int>? retryCount,
    Value<int?>? nextRetryAt,
    Value<int>? createdAt,
    Value<String?>? lastError,
  }) {
    return PendingOperationTableCompanion(
      id: id ?? this.id,
      opType: opType ?? this.opType,
      contactId: contactId ?? this.contactId,
      payloadJson: payloadJson ?? this.payloadJson,
      retryCount: retryCount ?? this.retryCount,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      createdAt: createdAt ?? this.createdAt,
      lastError: lastError ?? this.lastError,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (opType.present) {
      map['op_type'] = Variable<String>(opType.value);
    }
    if (contactId.present) {
      map['contact_id'] = Variable<String>(contactId.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<int>(nextRetryAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingOperationTableCompanion(')
          ..write('id: $id, ')
          ..write('opType: $opType, ')
          ..write('contactId: $contactId, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }
}

class $UserProfileCacheTableTable extends UserProfileCacheTable
    with TableInfo<$UserProfileCacheTableTable, UserProfileCacheTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileCacheTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<int> uid = GeneratedColumn<int>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<um.UserInfo, String> userJson =
      GeneratedColumn<String>(
        'user_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      ).withConverter<um.UserInfo>(
        $UserProfileCacheTableTable.$converteruserJson,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<um.UserAlbum>, String>
  albumsJson =
      GeneratedColumn<String>(
        'albums_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<um.UserAlbum>>(
        $UserProfileCacheTableTable.$converteralbumsJson,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [uid, userJson, albumsJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile_cache_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileCacheTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid};
  @override
  UserProfileCacheTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileCacheTableData(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uid'],
      )!,
      userJson: $UserProfileCacheTableTable.$converteruserJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}user_json'],
        )!,
      ),
      albumsJson: $UserProfileCacheTableTable.$converteralbumsJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}albums_json'],
        )!,
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfileCacheTableTable createAlias(String alias) {
    return $UserProfileCacheTableTable(attachedDatabase, alias);
  }

  static TypeConverter<um.UserInfo, String> $converteruserJson =
      const _UserInfoConverter();
  static TypeConverter<List<um.UserAlbum>, String> $converteralbumsJson =
      const _AlbumListConverter();
}

class UserProfileCacheTableData extends DataClass
    implements Insertable<UserProfileCacheTableData> {
  /// 目标用户 uid
  final int uid;

  /// 用户信息 JSON（与后端字段完全一致）
  final um.UserInfo userJson;

  /// 相册 JSON 数组
  final List<um.UserAlbum> albumsJson;

  /// 最近一次写入时间（ms）
  final int updatedAt;
  const UserProfileCacheTableData({
    required this.uid,
    required this.userJson,
    required this.albumsJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<int>(uid);
    {
      map['user_json'] = Variable<String>(
        $UserProfileCacheTableTable.$converteruserJson.toSql(userJson),
      );
    }
    {
      map['albums_json'] = Variable<String>(
        $UserProfileCacheTableTable.$converteralbumsJson.toSql(albumsJson),
      );
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserProfileCacheTableCompanion toCompanion(bool nullToAbsent) {
    return UserProfileCacheTableCompanion(
      uid: Value(uid),
      userJson: Value(userJson),
      albumsJson: Value(albumsJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfileCacheTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileCacheTableData(
      uid: serializer.fromJson<int>(json['uid']),
      userJson: serializer.fromJson<um.UserInfo>(json['userJson']),
      albumsJson: serializer.fromJson<List<um.UserAlbum>>(json['albumsJson']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<int>(uid),
      'userJson': serializer.toJson<um.UserInfo>(userJson),
      'albumsJson': serializer.toJson<List<um.UserAlbum>>(albumsJson),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  UserProfileCacheTableData copyWith({
    int? uid,
    um.UserInfo? userJson,
    List<um.UserAlbum>? albumsJson,
    int? updatedAt,
  }) => UserProfileCacheTableData(
    uid: uid ?? this.uid,
    userJson: userJson ?? this.userJson,
    albumsJson: albumsJson ?? this.albumsJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfileCacheTableData copyWithCompanion(
    UserProfileCacheTableCompanion data,
  ) {
    return UserProfileCacheTableData(
      uid: data.uid.present ? data.uid.value : this.uid,
      userJson: data.userJson.present ? data.userJson.value : this.userJson,
      albumsJson: data.albumsJson.present
          ? data.albumsJson.value
          : this.albumsJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileCacheTableData(')
          ..write('uid: $uid, ')
          ..write('userJson: $userJson, ')
          ..write('albumsJson: $albumsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uid, userJson, albumsJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileCacheTableData &&
          other.uid == this.uid &&
          other.userJson == this.userJson &&
          other.albumsJson == this.albumsJson &&
          other.updatedAt == this.updatedAt);
}

class UserProfileCacheTableCompanion
    extends UpdateCompanion<UserProfileCacheTableData> {
  final Value<int> uid;
  final Value<um.UserInfo> userJson;
  final Value<List<um.UserAlbum>> albumsJson;
  final Value<int> updatedAt;
  const UserProfileCacheTableCompanion({
    this.uid = const Value.absent(),
    this.userJson = const Value.absent(),
    this.albumsJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfileCacheTableCompanion.insert({
    this.uid = const Value.absent(),
    this.userJson = const Value.absent(),
    this.albumsJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<UserProfileCacheTableData> custom({
    Expression<int>? uid,
    Expression<String>? userJson,
    Expression<String>? albumsJson,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (userJson != null) 'user_json': userJson,
      if (albumsJson != null) 'albums_json': albumsJson,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfileCacheTableCompanion copyWith({
    Value<int>? uid,
    Value<um.UserInfo>? userJson,
    Value<List<um.UserAlbum>>? albumsJson,
    Value<int>? updatedAt,
  }) {
    return UserProfileCacheTableCompanion(
      uid: uid ?? this.uid,
      userJson: userJson ?? this.userJson,
      albumsJson: albumsJson ?? this.albumsJson,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<int>(uid.value);
    }
    if (userJson.present) {
      map['user_json'] = Variable<String>(
        $UserProfileCacheTableTable.$converteruserJson.toSql(userJson.value),
      );
    }
    if (albumsJson.present) {
      map['albums_json'] = Variable<String>(
        $UserProfileCacheTableTable.$converteralbumsJson.toSql(
          albumsJson.value,
        ),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileCacheTableCompanion(')
          ..write('uid: $uid, ')
          ..write('userJson: $userJson, ')
          ..write('albumsJson: $albumsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TextTranslationCacheTableTable extends TextTranslationCacheTable
    with
        TableInfo<
          $TextTranslationCacheTableTable,
          TextTranslationCacheTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TextTranslationCacheTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _langMeta = const VerificationMeta('lang');
  @override
  late final GeneratedColumn<String> lang = GeneratedColumn<String>(
    'lang',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTextMeta = const VerificationMeta(
    'sourceText',
  );
  @override
  late final GeneratedColumn<String> sourceText = GeneratedColumn<String>(
    'source_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    lang,
    sourceText,
    translation,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'text_translation_cache_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TextTranslationCacheTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lang')) {
      context.handle(
        _langMeta,
        lang.isAcceptableOrUnknown(data['lang']!, _langMeta),
      );
    } else if (isInserting) {
      context.missing(_langMeta);
    }
    if (data.containsKey('source_text')) {
      context.handle(
        _sourceTextMeta,
        sourceText.isAcceptableOrUnknown(data['source_text']!, _sourceTextMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTextMeta);
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translationMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lang, sourceText};
  @override
  TextTranslationCacheTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TextTranslationCacheTableData(
      lang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lang'],
      )!,
      sourceText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_text'],
      )!,
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TextTranslationCacheTableTable createAlias(String alias) {
    return $TextTranslationCacheTableTable(attachedDatabase, alias);
  }
}

class TextTranslationCacheTableData extends DataClass
    implements Insertable<TextTranslationCacheTableData> {
  /// 目标语言（小写简码，例如 en / zh / ar）
  final String lang;

  /// 原文
  final String sourceText;

  /// 翻译结果
  final String translation;

  /// 创建时间（ms）
  final int createdAt;

  /// 最近一次写入时间（ms）
  final int updatedAt;
  const TextTranslationCacheTableData({
    required this.lang,
    required this.sourceText,
    required this.translation,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lang'] = Variable<String>(lang);
    map['source_text'] = Variable<String>(sourceText);
    map['translation'] = Variable<String>(translation);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  TextTranslationCacheTableCompanion toCompanion(bool nullToAbsent) {
    return TextTranslationCacheTableCompanion(
      lang: Value(lang),
      sourceText: Value(sourceText),
      translation: Value(translation),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TextTranslationCacheTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TextTranslationCacheTableData(
      lang: serializer.fromJson<String>(json['lang']),
      sourceText: serializer.fromJson<String>(json['sourceText']),
      translation: serializer.fromJson<String>(json['translation']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lang': serializer.toJson<String>(lang),
      'sourceText': serializer.toJson<String>(sourceText),
      'translation': serializer.toJson<String>(translation),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  TextTranslationCacheTableData copyWith({
    String? lang,
    String? sourceText,
    String? translation,
    int? createdAt,
    int? updatedAt,
  }) => TextTranslationCacheTableData(
    lang: lang ?? this.lang,
    sourceText: sourceText ?? this.sourceText,
    translation: translation ?? this.translation,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TextTranslationCacheTableData copyWithCompanion(
    TextTranslationCacheTableCompanion data,
  ) {
    return TextTranslationCacheTableData(
      lang: data.lang.present ? data.lang.value : this.lang,
      sourceText: data.sourceText.present
          ? data.sourceText.value
          : this.sourceText,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TextTranslationCacheTableData(')
          ..write('lang: $lang, ')
          ..write('sourceText: $sourceText, ')
          ..write('translation: $translation, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(lang, sourceText, translation, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextTranslationCacheTableData &&
          other.lang == this.lang &&
          other.sourceText == this.sourceText &&
          other.translation == this.translation &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TextTranslationCacheTableCompanion
    extends UpdateCompanion<TextTranslationCacheTableData> {
  final Value<String> lang;
  final Value<String> sourceText;
  final Value<String> translation;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const TextTranslationCacheTableCompanion({
    this.lang = const Value.absent(),
    this.sourceText = const Value.absent(),
    this.translation = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TextTranslationCacheTableCompanion.insert({
    required String lang,
    required String sourceText,
    required String translation,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : lang = Value(lang),
       sourceText = Value(sourceText),
       translation = Value(translation);
  static Insertable<TextTranslationCacheTableData> custom({
    Expression<String>? lang,
    Expression<String>? sourceText,
    Expression<String>? translation,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lang != null) 'lang': lang,
      if (sourceText != null) 'source_text': sourceText,
      if (translation != null) 'translation': translation,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TextTranslationCacheTableCompanion copyWith({
    Value<String>? lang,
    Value<String>? sourceText,
    Value<String>? translation,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return TextTranslationCacheTableCompanion(
      lang: lang ?? this.lang,
      sourceText: sourceText ?? this.sourceText,
      translation: translation ?? this.translation,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lang.present) {
      map['lang'] = Variable<String>(lang.value);
    }
    if (sourceText.present) {
      map['source_text'] = Variable<String>(sourceText.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TextTranslationCacheTableCompanion(')
          ..write('lang: $lang, ')
          ..write('sourceText: $sourceText, ')
          ..write('translation: $translation, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ConversationTableTable conversationTable =
      $ConversationTableTable(this);
  late final $MessageTableTable messageTable = $MessageTableTable(this);
  late final $SyncStateTableTable syncStateTable = $SyncStateTableTable(this);
  late final $PendingOperationTableTable pendingOperationTable =
      $PendingOperationTableTable(this);
  late final $UserProfileCacheTableTable userProfileCacheTable =
      $UserProfileCacheTableTable(this);
  late final $TextTranslationCacheTableTable textTranslationCacheTable =
      $TextTranslationCacheTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    conversationTable,
    messageTable,
    syncStateTable,
    pendingOperationTable,
    userProfileCacheTable,
    textTranslationCacheTable,
  ];
}

typedef $$ConversationTableTableCreateCompanionBuilder =
    ConversationTableCompanion Function({
      required String contactId,
      Value<int?> peerUid,
      Value<String?> peerName,
      Value<String?> peerAvatar,
      Value<int?> contactType,
      Value<int> contactBusType,
      Value<int?> remoteContactId,
      Value<String?> lastMsgLocalId,
      Value<int?> lastMsgRemoteId,
      Value<int?> lastMsgType,
      Value<String?> lastMsgPreview,
      Value<int?> lastMsgTimeMs,
      Value<int?> lastMsgSenderUid,
      Value<int> unreadCount,
      Value<int> unreadGiftCount,
      Value<bool> isOfficial,
      Value<int?> versionId,
      Value<int?> remoteSyncAt,
      Value<int> localUpdatedAt,
      Value<String?> draftText,
      Value<String?> extraJson,
      Value<bool> muteFlag,
      Value<int> rowid,
    });
typedef $$ConversationTableTableUpdateCompanionBuilder =
    ConversationTableCompanion Function({
      Value<String> contactId,
      Value<int?> peerUid,
      Value<String?> peerName,
      Value<String?> peerAvatar,
      Value<int?> contactType,
      Value<int> contactBusType,
      Value<int?> remoteContactId,
      Value<String?> lastMsgLocalId,
      Value<int?> lastMsgRemoteId,
      Value<int?> lastMsgType,
      Value<String?> lastMsgPreview,
      Value<int?> lastMsgTimeMs,
      Value<int?> lastMsgSenderUid,
      Value<int> unreadCount,
      Value<int> unreadGiftCount,
      Value<bool> isOfficial,
      Value<int?> versionId,
      Value<int?> remoteSyncAt,
      Value<int> localUpdatedAt,
      Value<String?> draftText,
      Value<String?> extraJson,
      Value<bool> muteFlag,
      Value<int> rowid,
    });

class $$ConversationTableTableFilterComposer
    extends Composer<_$AppDatabase, $ConversationTableTable> {
  $$ConversationTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get peerUid => $composableBuilder(
    column: $table.peerUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peerName => $composableBuilder(
    column: $table.peerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peerAvatar => $composableBuilder(
    column: $table.peerAvatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contactType => $composableBuilder(
    column: $table.contactType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contactBusType => $composableBuilder(
    column: $table.contactBusType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remoteContactId => $composableBuilder(
    column: $table.remoteContactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMsgLocalId => $composableBuilder(
    column: $table.lastMsgLocalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastMsgRemoteId => $composableBuilder(
    column: $table.lastMsgRemoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastMsgType => $composableBuilder(
    column: $table.lastMsgType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMsgPreview => $composableBuilder(
    column: $table.lastMsgPreview,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastMsgTimeMs => $composableBuilder(
    column: $table.lastMsgTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastMsgSenderUid => $composableBuilder(
    column: $table.lastMsgSenderUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unreadGiftCount => $composableBuilder(
    column: $table.unreadGiftCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOfficial => $composableBuilder(
    column: $table.isOfficial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versionId => $composableBuilder(
    column: $table.versionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remoteSyncAt => $composableBuilder(
    column: $table.remoteSyncAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get draftText => $composableBuilder(
    column: $table.draftText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extraJson => $composableBuilder(
    column: $table.extraJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get muteFlag => $composableBuilder(
    column: $table.muteFlag,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConversationTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ConversationTableTable> {
  $$ConversationTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get peerUid => $composableBuilder(
    column: $table.peerUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peerName => $composableBuilder(
    column: $table.peerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peerAvatar => $composableBuilder(
    column: $table.peerAvatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contactType => $composableBuilder(
    column: $table.contactType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contactBusType => $composableBuilder(
    column: $table.contactBusType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remoteContactId => $composableBuilder(
    column: $table.remoteContactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMsgLocalId => $composableBuilder(
    column: $table.lastMsgLocalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastMsgRemoteId => $composableBuilder(
    column: $table.lastMsgRemoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastMsgType => $composableBuilder(
    column: $table.lastMsgType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMsgPreview => $composableBuilder(
    column: $table.lastMsgPreview,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastMsgTimeMs => $composableBuilder(
    column: $table.lastMsgTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastMsgSenderUid => $composableBuilder(
    column: $table.lastMsgSenderUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unreadGiftCount => $composableBuilder(
    column: $table.unreadGiftCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOfficial => $composableBuilder(
    column: $table.isOfficial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versionId => $composableBuilder(
    column: $table.versionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remoteSyncAt => $composableBuilder(
    column: $table.remoteSyncAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get draftText => $composableBuilder(
    column: $table.draftText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extraJson => $composableBuilder(
    column: $table.extraJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get muteFlag => $composableBuilder(
    column: $table.muteFlag,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConversationTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConversationTableTable> {
  $$ConversationTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get contactId =>
      $composableBuilder(column: $table.contactId, builder: (column) => column);

  GeneratedColumn<int> get peerUid =>
      $composableBuilder(column: $table.peerUid, builder: (column) => column);

  GeneratedColumn<String> get peerName =>
      $composableBuilder(column: $table.peerName, builder: (column) => column);

  GeneratedColumn<String> get peerAvatar => $composableBuilder(
    column: $table.peerAvatar,
    builder: (column) => column,
  );

  GeneratedColumn<int> get contactType => $composableBuilder(
    column: $table.contactType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get contactBusType => $composableBuilder(
    column: $table.contactBusType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remoteContactId => $composableBuilder(
    column: $table.remoteContactId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastMsgLocalId => $composableBuilder(
    column: $table.lastMsgLocalId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastMsgRemoteId => $composableBuilder(
    column: $table.lastMsgRemoteId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastMsgType => $composableBuilder(
    column: $table.lastMsgType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastMsgPreview => $composableBuilder(
    column: $table.lastMsgPreview,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastMsgTimeMs => $composableBuilder(
    column: $table.lastMsgTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastMsgSenderUid => $composableBuilder(
    column: $table.lastMsgSenderUid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unreadGiftCount => $composableBuilder(
    column: $table.unreadGiftCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isOfficial => $composableBuilder(
    column: $table.isOfficial,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versionId =>
      $composableBuilder(column: $table.versionId, builder: (column) => column);

  GeneratedColumn<int> get remoteSyncAt => $composableBuilder(
    column: $table.remoteSyncAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get draftText =>
      $composableBuilder(column: $table.draftText, builder: (column) => column);

  GeneratedColumn<String> get extraJson =>
      $composableBuilder(column: $table.extraJson, builder: (column) => column);

  GeneratedColumn<bool> get muteFlag =>
      $composableBuilder(column: $table.muteFlag, builder: (column) => column);
}

class $$ConversationTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConversationTableTable,
          ConversationTableData,
          $$ConversationTableTableFilterComposer,
          $$ConversationTableTableOrderingComposer,
          $$ConversationTableTableAnnotationComposer,
          $$ConversationTableTableCreateCompanionBuilder,
          $$ConversationTableTableUpdateCompanionBuilder,
          (
            ConversationTableData,
            BaseReferences<
              _$AppDatabase,
              $ConversationTableTable,
              ConversationTableData
            >,
          ),
          ConversationTableData,
          PrefetchHooks Function()
        > {
  $$ConversationTableTableTableManager(
    _$AppDatabase db,
    $ConversationTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConversationTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConversationTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConversationTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> contactId = const Value.absent(),
                Value<int?> peerUid = const Value.absent(),
                Value<String?> peerName = const Value.absent(),
                Value<String?> peerAvatar = const Value.absent(),
                Value<int?> contactType = const Value.absent(),
                Value<int> contactBusType = const Value.absent(),
                Value<int?> remoteContactId = const Value.absent(),
                Value<String?> lastMsgLocalId = const Value.absent(),
                Value<int?> lastMsgRemoteId = const Value.absent(),
                Value<int?> lastMsgType = const Value.absent(),
                Value<String?> lastMsgPreview = const Value.absent(),
                Value<int?> lastMsgTimeMs = const Value.absent(),
                Value<int?> lastMsgSenderUid = const Value.absent(),
                Value<int> unreadCount = const Value.absent(),
                Value<int> unreadGiftCount = const Value.absent(),
                Value<bool> isOfficial = const Value.absent(),
                Value<int?> versionId = const Value.absent(),
                Value<int?> remoteSyncAt = const Value.absent(),
                Value<int> localUpdatedAt = const Value.absent(),
                Value<String?> draftText = const Value.absent(),
                Value<String?> extraJson = const Value.absent(),
                Value<bool> muteFlag = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConversationTableCompanion(
                contactId: contactId,
                peerUid: peerUid,
                peerName: peerName,
                peerAvatar: peerAvatar,
                contactType: contactType,
                contactBusType: contactBusType,
                remoteContactId: remoteContactId,
                lastMsgLocalId: lastMsgLocalId,
                lastMsgRemoteId: lastMsgRemoteId,
                lastMsgType: lastMsgType,
                lastMsgPreview: lastMsgPreview,
                lastMsgTimeMs: lastMsgTimeMs,
                lastMsgSenderUid: lastMsgSenderUid,
                unreadCount: unreadCount,
                unreadGiftCount: unreadGiftCount,
                isOfficial: isOfficial,
                versionId: versionId,
                remoteSyncAt: remoteSyncAt,
                localUpdatedAt: localUpdatedAt,
                draftText: draftText,
                extraJson: extraJson,
                muteFlag: muteFlag,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String contactId,
                Value<int?> peerUid = const Value.absent(),
                Value<String?> peerName = const Value.absent(),
                Value<String?> peerAvatar = const Value.absent(),
                Value<int?> contactType = const Value.absent(),
                Value<int> contactBusType = const Value.absent(),
                Value<int?> remoteContactId = const Value.absent(),
                Value<String?> lastMsgLocalId = const Value.absent(),
                Value<int?> lastMsgRemoteId = const Value.absent(),
                Value<int?> lastMsgType = const Value.absent(),
                Value<String?> lastMsgPreview = const Value.absent(),
                Value<int?> lastMsgTimeMs = const Value.absent(),
                Value<int?> lastMsgSenderUid = const Value.absent(),
                Value<int> unreadCount = const Value.absent(),
                Value<int> unreadGiftCount = const Value.absent(),
                Value<bool> isOfficial = const Value.absent(),
                Value<int?> versionId = const Value.absent(),
                Value<int?> remoteSyncAt = const Value.absent(),
                Value<int> localUpdatedAt = const Value.absent(),
                Value<String?> draftText = const Value.absent(),
                Value<String?> extraJson = const Value.absent(),
                Value<bool> muteFlag = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConversationTableCompanion.insert(
                contactId: contactId,
                peerUid: peerUid,
                peerName: peerName,
                peerAvatar: peerAvatar,
                contactType: contactType,
                contactBusType: contactBusType,
                remoteContactId: remoteContactId,
                lastMsgLocalId: lastMsgLocalId,
                lastMsgRemoteId: lastMsgRemoteId,
                lastMsgType: lastMsgType,
                lastMsgPreview: lastMsgPreview,
                lastMsgTimeMs: lastMsgTimeMs,
                lastMsgSenderUid: lastMsgSenderUid,
                unreadCount: unreadCount,
                unreadGiftCount: unreadGiftCount,
                isOfficial: isOfficial,
                versionId: versionId,
                remoteSyncAt: remoteSyncAt,
                localUpdatedAt: localUpdatedAt,
                draftText: draftText,
                extraJson: extraJson,
                muteFlag: muteFlag,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConversationTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConversationTableTable,
      ConversationTableData,
      $$ConversationTableTableFilterComposer,
      $$ConversationTableTableOrderingComposer,
      $$ConversationTableTableAnnotationComposer,
      $$ConversationTableTableCreateCompanionBuilder,
      $$ConversationTableTableUpdateCompanionBuilder,
      (
        ConversationTableData,
        BaseReferences<
          _$AppDatabase,
          $ConversationTableTable,
          ConversationTableData
        >,
      ),
      ConversationTableData,
      PrefetchHooks Function()
    >;
typedef $$MessageTableTableCreateCompanionBuilder =
    MessageTableCompanion Function({
      Value<int> id,
      required String contactId,
      Value<String?> localId,
      Value<int?> msgId,
      Value<int?> senderUid,
      Value<int?> receiverUid,
      Value<int?> msgType,
      Value<int> status,
      Value<int?> sequence,
      Value<int> createTimeMs,
      Value<int?> updateTimeMs,
      Value<bool> isRead,
      Value<String> richContentJson,
      Value<String> translationsJson,
      Value<String?> attachmentLocalPath,
      Value<String?> thumbLocalPath,
      Value<String?> extraJson,
      Value<bool> isDeleted,
      Value<bool> isSynced,
    });
typedef $$MessageTableTableUpdateCompanionBuilder =
    MessageTableCompanion Function({
      Value<int> id,
      Value<String> contactId,
      Value<String?> localId,
      Value<int?> msgId,
      Value<int?> senderUid,
      Value<int?> receiverUid,
      Value<int?> msgType,
      Value<int> status,
      Value<int?> sequence,
      Value<int> createTimeMs,
      Value<int?> updateTimeMs,
      Value<bool> isRead,
      Value<String> richContentJson,
      Value<String> translationsJson,
      Value<String?> attachmentLocalPath,
      Value<String?> thumbLocalPath,
      Value<String?> extraJson,
      Value<bool> isDeleted,
      Value<bool> isSynced,
    });

class $$MessageTableTableFilterComposer
    extends Composer<_$AppDatabase, $MessageTableTable> {
  $$MessageTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get msgId => $composableBuilder(
    column: $table.msgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get senderUid => $composableBuilder(
    column: $table.senderUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receiverUid => $composableBuilder(
    column: $table.receiverUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get msgType => $composableBuilder(
    column: $table.msgType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createTimeMs => $composableBuilder(
    column: $table.createTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updateTimeMs => $composableBuilder(
    column: $table.updateTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get richContentJson => $composableBuilder(
    column: $table.richContentJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationsJson => $composableBuilder(
    column: $table.translationsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachmentLocalPath => $composableBuilder(
    column: $table.attachmentLocalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbLocalPath => $composableBuilder(
    column: $table.thumbLocalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extraJson => $composableBuilder(
    column: $table.extraJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MessageTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MessageTableTable> {
  $$MessageTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get msgId => $composableBuilder(
    column: $table.msgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get senderUid => $composableBuilder(
    column: $table.senderUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receiverUid => $composableBuilder(
    column: $table.receiverUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get msgType => $composableBuilder(
    column: $table.msgType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createTimeMs => $composableBuilder(
    column: $table.createTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updateTimeMs => $composableBuilder(
    column: $table.updateTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get richContentJson => $composableBuilder(
    column: $table.richContentJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationsJson => $composableBuilder(
    column: $table.translationsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachmentLocalPath => $composableBuilder(
    column: $table.attachmentLocalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbLocalPath => $composableBuilder(
    column: $table.thumbLocalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extraJson => $composableBuilder(
    column: $table.extraJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MessageTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessageTableTable> {
  $$MessageTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contactId =>
      $composableBuilder(column: $table.contactId, builder: (column) => column);

  GeneratedColumn<String> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<int> get msgId =>
      $composableBuilder(column: $table.msgId, builder: (column) => column);

  GeneratedColumn<int> get senderUid =>
      $composableBuilder(column: $table.senderUid, builder: (column) => column);

  GeneratedColumn<int> get receiverUid => $composableBuilder(
    column: $table.receiverUid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get msgType =>
      $composableBuilder(column: $table.msgType, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<int> get createTimeMs => $composableBuilder(
    column: $table.createTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updateTimeMs => $composableBuilder(
    column: $table.updateTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<String> get richContentJson => $composableBuilder(
    column: $table.richContentJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationsJson => $composableBuilder(
    column: $table.translationsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attachmentLocalPath => $composableBuilder(
    column: $table.attachmentLocalPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbLocalPath => $composableBuilder(
    column: $table.thumbLocalPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get extraJson =>
      $composableBuilder(column: $table.extraJson, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);
}

class $$MessageTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MessageTableTable,
          MessageTableData,
          $$MessageTableTableFilterComposer,
          $$MessageTableTableOrderingComposer,
          $$MessageTableTableAnnotationComposer,
          $$MessageTableTableCreateCompanionBuilder,
          $$MessageTableTableUpdateCompanionBuilder,
          (
            MessageTableData,
            BaseReferences<_$AppDatabase, $MessageTableTable, MessageTableData>,
          ),
          MessageTableData,
          PrefetchHooks Function()
        > {
  $$MessageTableTableTableManager(_$AppDatabase db, $MessageTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessageTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessageTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessageTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> contactId = const Value.absent(),
                Value<String?> localId = const Value.absent(),
                Value<int?> msgId = const Value.absent(),
                Value<int?> senderUid = const Value.absent(),
                Value<int?> receiverUid = const Value.absent(),
                Value<int?> msgType = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<int?> sequence = const Value.absent(),
                Value<int> createTimeMs = const Value.absent(),
                Value<int?> updateTimeMs = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<String> richContentJson = const Value.absent(),
                Value<String> translationsJson = const Value.absent(),
                Value<String?> attachmentLocalPath = const Value.absent(),
                Value<String?> thumbLocalPath = const Value.absent(),
                Value<String?> extraJson = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => MessageTableCompanion(
                id: id,
                contactId: contactId,
                localId: localId,
                msgId: msgId,
                senderUid: senderUid,
                receiverUid: receiverUid,
                msgType: msgType,
                status: status,
                sequence: sequence,
                createTimeMs: createTimeMs,
                updateTimeMs: updateTimeMs,
                isRead: isRead,
                richContentJson: richContentJson,
                translationsJson: translationsJson,
                attachmentLocalPath: attachmentLocalPath,
                thumbLocalPath: thumbLocalPath,
                extraJson: extraJson,
                isDeleted: isDeleted,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String contactId,
                Value<String?> localId = const Value.absent(),
                Value<int?> msgId = const Value.absent(),
                Value<int?> senderUid = const Value.absent(),
                Value<int?> receiverUid = const Value.absent(),
                Value<int?> msgType = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<int?> sequence = const Value.absent(),
                Value<int> createTimeMs = const Value.absent(),
                Value<int?> updateTimeMs = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<String> richContentJson = const Value.absent(),
                Value<String> translationsJson = const Value.absent(),
                Value<String?> attachmentLocalPath = const Value.absent(),
                Value<String?> thumbLocalPath = const Value.absent(),
                Value<String?> extraJson = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => MessageTableCompanion.insert(
                id: id,
                contactId: contactId,
                localId: localId,
                msgId: msgId,
                senderUid: senderUid,
                receiverUid: receiverUid,
                msgType: msgType,
                status: status,
                sequence: sequence,
                createTimeMs: createTimeMs,
                updateTimeMs: updateTimeMs,
                isRead: isRead,
                richContentJson: richContentJson,
                translationsJson: translationsJson,
                attachmentLocalPath: attachmentLocalPath,
                thumbLocalPath: thumbLocalPath,
                extraJson: extraJson,
                isDeleted: isDeleted,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MessageTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MessageTableTable,
      MessageTableData,
      $$MessageTableTableFilterComposer,
      $$MessageTableTableOrderingComposer,
      $$MessageTableTableAnnotationComposer,
      $$MessageTableTableCreateCompanionBuilder,
      $$MessageTableTableUpdateCompanionBuilder,
      (
        MessageTableData,
        BaseReferences<_$AppDatabase, $MessageTableTable, MessageTableData>,
      ),
      MessageTableData,
      PrefetchHooks Function()
    >;
typedef $$SyncStateTableTableCreateCompanionBuilder =
    SyncStateTableCompanion Function({
      required String contactId,
      Value<int?> lastPullMsgSeq,
      Value<int?> lastPullTimeMs,
      Value<bool> hasMoreRemote,
      Value<int?> syncVersionId,
      Value<int?> lastAckMsgId,
      Value<int?> lastAckTimeMs,
      Value<int> rowid,
    });
typedef $$SyncStateTableTableUpdateCompanionBuilder =
    SyncStateTableCompanion Function({
      Value<String> contactId,
      Value<int?> lastPullMsgSeq,
      Value<int?> lastPullTimeMs,
      Value<bool> hasMoreRemote,
      Value<int?> syncVersionId,
      Value<int?> lastAckMsgId,
      Value<int?> lastAckTimeMs,
      Value<int> rowid,
    });

class $$SyncStateTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStateTableTable> {
  $$SyncStateTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPullMsgSeq => $composableBuilder(
    column: $table.lastPullMsgSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPullTimeMs => $composableBuilder(
    column: $table.lastPullTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasMoreRemote => $composableBuilder(
    column: $table.hasMoreRemote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncVersionId => $composableBuilder(
    column: $table.syncVersionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastAckMsgId => $composableBuilder(
    column: $table.lastAckMsgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastAckTimeMs => $composableBuilder(
    column: $table.lastAckTimeMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStateTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStateTableTable> {
  $$SyncStateTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPullMsgSeq => $composableBuilder(
    column: $table.lastPullMsgSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPullTimeMs => $composableBuilder(
    column: $table.lastPullTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasMoreRemote => $composableBuilder(
    column: $table.hasMoreRemote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncVersionId => $composableBuilder(
    column: $table.syncVersionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastAckMsgId => $composableBuilder(
    column: $table.lastAckMsgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastAckTimeMs => $composableBuilder(
    column: $table.lastAckTimeMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStateTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStateTableTable> {
  $$SyncStateTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get contactId =>
      $composableBuilder(column: $table.contactId, builder: (column) => column);

  GeneratedColumn<int> get lastPullMsgSeq => $composableBuilder(
    column: $table.lastPullMsgSeq,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastPullTimeMs => $composableBuilder(
    column: $table.lastPullTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasMoreRemote => $composableBuilder(
    column: $table.hasMoreRemote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncVersionId => $composableBuilder(
    column: $table.syncVersionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastAckMsgId => $composableBuilder(
    column: $table.lastAckMsgId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastAckTimeMs => $composableBuilder(
    column: $table.lastAckTimeMs,
    builder: (column) => column,
  );
}

class $$SyncStateTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStateTableTable,
          SyncStateTableData,
          $$SyncStateTableTableFilterComposer,
          $$SyncStateTableTableOrderingComposer,
          $$SyncStateTableTableAnnotationComposer,
          $$SyncStateTableTableCreateCompanionBuilder,
          $$SyncStateTableTableUpdateCompanionBuilder,
          (
            SyncStateTableData,
            BaseReferences<
              _$AppDatabase,
              $SyncStateTableTable,
              SyncStateTableData
            >,
          ),
          SyncStateTableData,
          PrefetchHooks Function()
        > {
  $$SyncStateTableTableTableManager(
    _$AppDatabase db,
    $SyncStateTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStateTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStateTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStateTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> contactId = const Value.absent(),
                Value<int?> lastPullMsgSeq = const Value.absent(),
                Value<int?> lastPullTimeMs = const Value.absent(),
                Value<bool> hasMoreRemote = const Value.absent(),
                Value<int?> syncVersionId = const Value.absent(),
                Value<int?> lastAckMsgId = const Value.absent(),
                Value<int?> lastAckTimeMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateTableCompanion(
                contactId: contactId,
                lastPullMsgSeq: lastPullMsgSeq,
                lastPullTimeMs: lastPullTimeMs,
                hasMoreRemote: hasMoreRemote,
                syncVersionId: syncVersionId,
                lastAckMsgId: lastAckMsgId,
                lastAckTimeMs: lastAckTimeMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String contactId,
                Value<int?> lastPullMsgSeq = const Value.absent(),
                Value<int?> lastPullTimeMs = const Value.absent(),
                Value<bool> hasMoreRemote = const Value.absent(),
                Value<int?> syncVersionId = const Value.absent(),
                Value<int?> lastAckMsgId = const Value.absent(),
                Value<int?> lastAckTimeMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateTableCompanion.insert(
                contactId: contactId,
                lastPullMsgSeq: lastPullMsgSeq,
                lastPullTimeMs: lastPullTimeMs,
                hasMoreRemote: hasMoreRemote,
                syncVersionId: syncVersionId,
                lastAckMsgId: lastAckMsgId,
                lastAckTimeMs: lastAckTimeMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStateTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStateTableTable,
      SyncStateTableData,
      $$SyncStateTableTableFilterComposer,
      $$SyncStateTableTableOrderingComposer,
      $$SyncStateTableTableAnnotationComposer,
      $$SyncStateTableTableCreateCompanionBuilder,
      $$SyncStateTableTableUpdateCompanionBuilder,
      (
        SyncStateTableData,
        BaseReferences<_$AppDatabase, $SyncStateTableTable, SyncStateTableData>,
      ),
      SyncStateTableData,
      PrefetchHooks Function()
    >;
typedef $$PendingOperationTableTableCreateCompanionBuilder =
    PendingOperationTableCompanion Function({
      Value<int> id,
      required String opType,
      Value<String?> contactId,
      Value<String?> payloadJson,
      Value<int> retryCount,
      Value<int?> nextRetryAt,
      Value<int> createdAt,
      Value<String?> lastError,
    });
typedef $$PendingOperationTableTableUpdateCompanionBuilder =
    PendingOperationTableCompanion Function({
      Value<int> id,
      Value<String> opType,
      Value<String?> contactId,
      Value<String?> payloadJson,
      Value<int> retryCount,
      Value<int?> nextRetryAt,
      Value<int> createdAt,
      Value<String?> lastError,
    });

class $$PendingOperationTableTableFilterComposer
    extends Composer<_$AppDatabase, $PendingOperationTableTable> {
  $$PendingOperationTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opType => $composableBuilder(
    column: $table.opType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingOperationTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingOperationTableTable> {
  $$PendingOperationTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opType => $composableBuilder(
    column: $table.opType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactId => $composableBuilder(
    column: $table.contactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingOperationTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingOperationTableTable> {
  $$PendingOperationTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get opType =>
      $composableBuilder(column: $table.opType, builder: (column) => column);

  GeneratedColumn<String> get contactId =>
      $composableBuilder(column: $table.contactId, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$PendingOperationTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingOperationTableTable,
          PendingOperationTableData,
          $$PendingOperationTableTableFilterComposer,
          $$PendingOperationTableTableOrderingComposer,
          $$PendingOperationTableTableAnnotationComposer,
          $$PendingOperationTableTableCreateCompanionBuilder,
          $$PendingOperationTableTableUpdateCompanionBuilder,
          (
            PendingOperationTableData,
            BaseReferences<
              _$AppDatabase,
              $PendingOperationTableTable,
              PendingOperationTableData
            >,
          ),
          PendingOperationTableData,
          PrefetchHooks Function()
        > {
  $$PendingOperationTableTableTableManager(
    _$AppDatabase db,
    $PendingOperationTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingOperationTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PendingOperationTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PendingOperationTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> opType = const Value.absent(),
                Value<String?> contactId = const Value.absent(),
                Value<String?> payloadJson = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<int?> nextRetryAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
              }) => PendingOperationTableCompanion(
                id: id,
                opType: opType,
                contactId: contactId,
                payloadJson: payloadJson,
                retryCount: retryCount,
                nextRetryAt: nextRetryAt,
                createdAt: createdAt,
                lastError: lastError,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String opType,
                Value<String?> contactId = const Value.absent(),
                Value<String?> payloadJson = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<int?> nextRetryAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
              }) => PendingOperationTableCompanion.insert(
                id: id,
                opType: opType,
                contactId: contactId,
                payloadJson: payloadJson,
                retryCount: retryCount,
                nextRetryAt: nextRetryAt,
                createdAt: createdAt,
                lastError: lastError,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingOperationTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingOperationTableTable,
      PendingOperationTableData,
      $$PendingOperationTableTableFilterComposer,
      $$PendingOperationTableTableOrderingComposer,
      $$PendingOperationTableTableAnnotationComposer,
      $$PendingOperationTableTableCreateCompanionBuilder,
      $$PendingOperationTableTableUpdateCompanionBuilder,
      (
        PendingOperationTableData,
        BaseReferences<
          _$AppDatabase,
          $PendingOperationTableTable,
          PendingOperationTableData
        >,
      ),
      PendingOperationTableData,
      PrefetchHooks Function()
    >;
typedef $$UserProfileCacheTableTableCreateCompanionBuilder =
    UserProfileCacheTableCompanion Function({
      Value<int> uid,
      Value<um.UserInfo> userJson,
      Value<List<um.UserAlbum>> albumsJson,
      Value<int> updatedAt,
    });
typedef $$UserProfileCacheTableTableUpdateCompanionBuilder =
    UserProfileCacheTableCompanion Function({
      Value<int> uid,
      Value<um.UserInfo> userJson,
      Value<List<um.UserAlbum>> albumsJson,
      Value<int> updatedAt,
    });

class $$UserProfileCacheTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileCacheTableTable> {
  $$UserProfileCacheTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<um.UserInfo, um.UserInfo, String>
  get userJson => $composableBuilder(
    column: $table.userJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<um.UserAlbum>, List<um.UserAlbum>, String>
  get albumsJson => $composableBuilder(
    column: $table.albumsJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfileCacheTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileCacheTableTable> {
  $$UserProfileCacheTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userJson => $composableBuilder(
    column: $table.userJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get albumsJson => $composableBuilder(
    column: $table.albumsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfileCacheTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileCacheTableTable> {
  $$UserProfileCacheTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumnWithTypeConverter<um.UserInfo, String> get userJson =>
      $composableBuilder(column: $table.userJson, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<um.UserAlbum>, String> get albumsJson =>
      $composableBuilder(
        column: $table.albumsJson,
        builder: (column) => column,
      );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfileCacheTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfileCacheTableTable,
          UserProfileCacheTableData,
          $$UserProfileCacheTableTableFilterComposer,
          $$UserProfileCacheTableTableOrderingComposer,
          $$UserProfileCacheTableTableAnnotationComposer,
          $$UserProfileCacheTableTableCreateCompanionBuilder,
          $$UserProfileCacheTableTableUpdateCompanionBuilder,
          (
            UserProfileCacheTableData,
            BaseReferences<
              _$AppDatabase,
              $UserProfileCacheTableTable,
              UserProfileCacheTableData
            >,
          ),
          UserProfileCacheTableData,
          PrefetchHooks Function()
        > {
  $$UserProfileCacheTableTableTableManager(
    _$AppDatabase db,
    $UserProfileCacheTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileCacheTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$UserProfileCacheTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$UserProfileCacheTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> uid = const Value.absent(),
                Value<um.UserInfo> userJson = const Value.absent(),
                Value<List<um.UserAlbum>> albumsJson = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => UserProfileCacheTableCompanion(
                uid: uid,
                userJson: userJson,
                albumsJson: albumsJson,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> uid = const Value.absent(),
                Value<um.UserInfo> userJson = const Value.absent(),
                Value<List<um.UserAlbum>> albumsJson = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => UserProfileCacheTableCompanion.insert(
                uid: uid,
                userJson: userJson,
                albumsJson: albumsJson,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfileCacheTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfileCacheTableTable,
      UserProfileCacheTableData,
      $$UserProfileCacheTableTableFilterComposer,
      $$UserProfileCacheTableTableOrderingComposer,
      $$UserProfileCacheTableTableAnnotationComposer,
      $$UserProfileCacheTableTableCreateCompanionBuilder,
      $$UserProfileCacheTableTableUpdateCompanionBuilder,
      (
        UserProfileCacheTableData,
        BaseReferences<
          _$AppDatabase,
          $UserProfileCacheTableTable,
          UserProfileCacheTableData
        >,
      ),
      UserProfileCacheTableData,
      PrefetchHooks Function()
    >;
typedef $$TextTranslationCacheTableTableCreateCompanionBuilder =
    TextTranslationCacheTableCompanion Function({
      required String lang,
      required String sourceText,
      required String translation,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });
typedef $$TextTranslationCacheTableTableUpdateCompanionBuilder =
    TextTranslationCacheTableCompanion Function({
      Value<String> lang,
      Value<String> sourceText,
      Value<String> translation,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$TextTranslationCacheTableTableFilterComposer
    extends Composer<_$AppDatabase, $TextTranslationCacheTableTable> {
  $$TextTranslationCacheTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TextTranslationCacheTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TextTranslationCacheTableTable> {
  $$TextTranslationCacheTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get lang => $composableBuilder(
    column: $table.lang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TextTranslationCacheTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TextTranslationCacheTableTable> {
  $$TextTranslationCacheTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get lang =>
      $composableBuilder(column: $table.lang, builder: (column) => column);

  GeneratedColumn<String> get sourceText => $composableBuilder(
    column: $table.sourceText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TextTranslationCacheTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TextTranslationCacheTableTable,
          TextTranslationCacheTableData,
          $$TextTranslationCacheTableTableFilterComposer,
          $$TextTranslationCacheTableTableOrderingComposer,
          $$TextTranslationCacheTableTableAnnotationComposer,
          $$TextTranslationCacheTableTableCreateCompanionBuilder,
          $$TextTranslationCacheTableTableUpdateCompanionBuilder,
          (
            TextTranslationCacheTableData,
            BaseReferences<
              _$AppDatabase,
              $TextTranslationCacheTableTable,
              TextTranslationCacheTableData
            >,
          ),
          TextTranslationCacheTableData,
          PrefetchHooks Function()
        > {
  $$TextTranslationCacheTableTableTableManager(
    _$AppDatabase db,
    $TextTranslationCacheTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TextTranslationCacheTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TextTranslationCacheTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TextTranslationCacheTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> lang = const Value.absent(),
                Value<String> sourceText = const Value.absent(),
                Value<String> translation = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TextTranslationCacheTableCompanion(
                lang: lang,
                sourceText: sourceText,
                translation: translation,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String lang,
                required String sourceText,
                required String translation,
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TextTranslationCacheTableCompanion.insert(
                lang: lang,
                sourceText: sourceText,
                translation: translation,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TextTranslationCacheTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TextTranslationCacheTableTable,
      TextTranslationCacheTableData,
      $$TextTranslationCacheTableTableFilterComposer,
      $$TextTranslationCacheTableTableOrderingComposer,
      $$TextTranslationCacheTableTableAnnotationComposer,
      $$TextTranslationCacheTableTableCreateCompanionBuilder,
      $$TextTranslationCacheTableTableUpdateCompanionBuilder,
      (
        TextTranslationCacheTableData,
        BaseReferences<
          _$AppDatabase,
          $TextTranslationCacheTableTable,
          TextTranslationCacheTableData
        >,
      ),
      TextTranslationCacheTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ConversationTableTableTableManager get conversationTable =>
      $$ConversationTableTableTableManager(_db, _db.conversationTable);
  $$MessageTableTableTableManager get messageTable =>
      $$MessageTableTableTableManager(_db, _db.messageTable);
  $$SyncStateTableTableTableManager get syncStateTable =>
      $$SyncStateTableTableTableManager(_db, _db.syncStateTable);
  $$PendingOperationTableTableTableManager get pendingOperationTable =>
      $$PendingOperationTableTableTableManager(_db, _db.pendingOperationTable);
  $$UserProfileCacheTableTableTableManager get userProfileCacheTable =>
      $$UserProfileCacheTableTableTableManager(_db, _db.userProfileCacheTable);
  $$TextTranslationCacheTableTableTableManager get textTranslationCacheTable =>
      $$TextTranslationCacheTableTableTableManager(
        _db,
        _db.textTranslationCacheTable,
      );
}

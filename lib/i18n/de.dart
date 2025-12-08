import 'translation_keys.dart';

const Map<String, String> de = {
  // Network request related
  TranslationKeys.httpConnectTimeout: 'Verbindungszeitüberschreitung',
  TranslationKeys.httpReceiveTimeout: 'Empfangszeitüberschreitung',
  TranslationKeys.httpSendTimeout: 'Sendezeitüberschreitung',
  TranslationKeys.httpCancel: 'Anfrage abgebrochen',
  TranslationKeys.networkError: 'Netzwerkfehler',
  TranslationKeys.systemError: 'Systemfehler',
  TranslationKeys.unauthorized: 'Nicht autorisierter Zugriff',
  TranslationKeys.forbidden: 'Zugriff verboten',
  TranslationKeys.notFound: 'Ressource nicht gefunden',
  TranslationKeys.requestFailed: 'Anfrage fehlgeschlagen',
  TranslationKeys.internalServerError: 'Interner Serverfehler',

  // Login related
  TranslationKeys.loginButton: 'Anmelden',
  TranslationKeys.loginAgreement: 'Mit der Anmeldung stimmen Sie den Nutzungsbedingungen und der Datenschutzrichtlinie zu',
  TranslationKeys.loginFastButton: 'Schneller Login',
  TranslationKeys.loginOrLoginWith: 'Oder anmelden mit',
  TranslationKeys.loginCantLogin: 'Du kannst dich nicht anmelden?',
  TranslationKeys.loginAgreementPrefix: 'Mit der Registrierung stimmst du unserer ',
  TranslationKeys.loginPrivacyPolicy: 'Datenschutzerklärung ',
  TranslationKeys.loginAgreementAnd: 'und ',
  TranslationKeys.loginTermsOfService: 'Nutzungsbedingungen zu',

  // Login process prompts
  TranslationKeys.loginLoading: 'Anmeldung läuft...',
  TranslationKeys.loginSuccess: 'Anmeldung erfolgreich',

  // Login agreement dialog
  TranslationKeys.loginAgreementDialogTitle: 'Nutzungsbedingungen',
  TranslationKeys.loginAgreementDialogMessagePrefix: 'Bitte lesen und akzeptieren Sie unsere ',
  TranslationKeys.loginAgreementDialogMessageSuffix: ', bevor Sie fortfahren.',
  TranslationKeys.loginAgreementDialogConfirm: 'Zustimmen und Fortfahren',
  TranslationKeys.loginAgreementDialogCancel: 'Abbrechen',

  // Phone login
  TranslationKeys.phoneLogin: 'Telefonanmeldung',
  TranslationKeys.phoneNumber: 'Telefonnummer',
  TranslationKeys.verificationCode: 'Bestätigungscode',
  TranslationKeys.sendCode: 'Code senden',
  TranslationKeys.resendCode: 'Erneut senden',
  TranslationKeys.phoneLoginButton: 'Anmelden',
  TranslationKeys.phoneNumberHint: 'Geben Sie Ihre Telefonnummer ein',
  TranslationKeys.verificationCodeHint: 'Geben Sie den Bestätigungscode ein',
  TranslationKeys.codeSentSuccess: 'Bestätigungscode gesendet',
  TranslationKeys.phoneNumberRequired: 'Bitte Telefonnummer eingeben',
  TranslationKeys.verificationCodeRequired: 'Bitte Bestätigungscode eingeben',

  // Home tabs & common
  TranslationKeys.tabVideo: 'Video',
  TranslationKeys.tabMessage: 'Nachricht',
  TranslationKeys.tabMe: 'Ich',
  TranslationKeys.noData: 'Keine Daten',

  // Message page
  TranslationKeys.messageTitle: 'Nachricht',
  TranslationKeys.noConversations: 'Keine Unterhaltungen',
  TranslationKeys.conversation: 'Unterhaltung',
  TranslationKeys.userWithId: 'Benutzer@uid',
  TranslationKeys.msgTypeImage: '[Bild]',
  TranslationKeys.msgTypeAudio: '[Audio]',
  TranslationKeys.msgTypeGift: '[Geschenk]',
  TranslationKeys.msgTypeCard: '[Karte]',
  TranslationKeys.msgTypeShareRoom: '[Raum teilen]',
  TranslationKeys.msgTypeVideoChat: '[Videoanruf]',
  TranslationKeys.msgTypeVideo: '[Video]',
  TranslationKeys.msgTypePrivateVideo: '[Privates Video]',
  TranslationKeys.msgTypePrivateImage: '[Privates Bild]',
  TranslationKeys.unsupportedMessageType: '[Nicht unterstützte Nachricht]',

  // Common
  TranslationKeys.commonCancel: 'Abbrechen',
  TranslationKeys.commonConfirm: 'Bestätigen',
  TranslationKeys.commonTips: 'Tipps',
  TranslationKeys.commonReport: 'Melden',
  TranslationKeys.commonViewInformation: 'Informationen anzeigen',
  TranslationKeys.commonBlock: 'Blockieren',
  TranslationKeys.commonUnblock: 'Entsperren',
  TranslationKeys.commonClearChat: 'Chatverlauf löschen',
  TranslationKeys.commonReply: 'Antworten',
  TranslationKeys.chatActionVideo: 'Video',
  TranslationKeys.chatActionGift: 'Geschenk',
  TranslationKeys.chatActionCamera: 'Kamera',
  TranslationKeys.chatActionPhoto: 'Foto',
  TranslationKeys.chatHintSayHello: 'Sag Hallo…',

  // Chat page
  TranslationKeys.chatLoadMore: 'Frühere Nachrichten anzeigen',
  TranslationKeys.chatLoadingHistory: 'Verlauf wird geladen...',
  TranslationKeys.chatHoldToTalk: 'Halten zum Sprechen',
  TranslationKeys.chatReleaseToSend: 'Loslassen zum Senden',
  TranslationKeys.chatCancelRecording: 'Aufnahme abgebrochen',
  TranslationKeys.chatRecordTooShort: 'Aufnahme zu kurz',
  TranslationKeys.chatAudioUnavailable: 'Audio nicht verfügbar',
  TranslationKeys.chatRecordSlideUpHint: 'Loslassen zum Senden, nach oben wischen zum Abbrechen',
  TranslationKeys.chatEmojiRecentsEmpty: 'Noch keine kürzlichen Emojis',
  TranslationKeys.chatEmojiSearchHint: 'Emoji suchen',
  TranslationKeys.chatTranslate: 'Übersetzen',
  TranslationKeys.chatTranslating: 'Übersetzen...',
  TranslationKeys.chatTranslateFailed: 'Übersetzung fehlgeschlagen',
  TranslationKeys.giftSendButton: 'Senden',
  TranslationKeys.giftLoadRetry: 'Wiederholen',
  TranslationKeys.giftReceived: 'Erhalten',
  TranslationKeys.giftSentYouGift: 'hat dir @gift gesendet',
  TranslationKeys.giftYouSentGift: 'Du hast @gift gesendet',
  TranslationKeys.messageMenuPin: 'Unterhaltung anheften',
  TranslationKeys.messageMenuUnpin: 'Unterhaltung lösen',
  TranslationKeys.messageMenuDelete: 'Unterhaltung löschen',
  TranslationKeys.messageMenuDeleteAll: 'Alle Unterhaltungen löschen',
  TranslationKeys.messageMenuMarkRead: 'Alle als gelesen markieren',
  TranslationKeys.chatCopy: 'Kopieren',
  TranslationKeys.copySuccessSimple: 'Kopiert',

  // Permissions
  TranslationKeys.permissionDialogTitle: 'Berechtigung erforderlich',
  TranslationKeys.permissionDialogMessage: 'Einige Berechtigungen wurden dauerhaft verweigert. Bitte aktivieren Sie diese in den Systemeinstellungen, um fortzufahren.',
  TranslationKeys.permissionDialogSettings: 'Einstellungen öffnen',

  // Me tab
  TranslationKeys.notLoggedIn: 'Nicht angemeldet',
  TranslationKeys.idLabel: 'ID: @uid',
  TranslationKeys.copySuccess: 'Kopiert: @text',
  TranslationKeys.wallet: 'Geldbörse',
  TranslationKeys.helpAndFeedback: 'Hilfe & Feedback',
  TranslationKeys.settings: 'Einstellungen',
  TranslationKeys.aboutUs: 'Über uns',
  TranslationKeys.aboutPrivacyAgreement: 'Datenschutzrichtlinie',
  TranslationKeys.aboutUserAgreement: 'Nutzungsbedingungen',
  TranslationKeys.aboutApplicationVersion: 'Anwendungsversion',
  TranslationKeys.aboutEnterOfficialWebsite: 'Offizielle Website besuchen',
  TranslationKeys.logout: 'Abmelden',
  TranslationKeys.exitThisAccount: 'Möchten Sie sich von diesem Konto abmelden?',

  // Coin store
  TranslationKeys.coinStore: 'Münzshop',
  TranslationKeys.coinStoreTitle: 'Meine Münzen',
  TranslationKeys.coinStoreHistory: 'Verlauf',
  TranslationKeys.coinStoreChannels: 'Aufladekanäle',
  TranslationKeys.coinStoreNoChannels: 'Keine Kanäle verfügbar',
  TranslationKeys.coinStoreNoProducts: 'Keine Pakete verfügbar',
  TranslationKeys.coinStoreConfirm: 'Aufladung bestätigen',
  TranslationKeys.coinStoreTip: 'Bei Aufladeproblemen wenden Sie sich bitte an',
  TranslationKeys.coinStoreCustomerService: 'Kundenservice',
  TranslationKeys.coinStorePaymentSuccess: 'Zahlung erfolgreich',
  TranslationKeys.coinStoreFirstChargeBuyNow: 'Jetzt kaufen',
  TranslationKeys.coinStoreFirstChargeBonus: 'Bonus',
  TranslationKeys.coinStoreFirstChargeFaq: 'Regeln',
  TranslationKeys.coinStoreFirstChargeRemainingTime: 'Verbleibende Zeit',
  TranslationKeys.coinStoreFirstChargeRuleContent: """1. Activity Period
The recharge benefit activity will be held from [Start Date] to [End Date]. All recharges made within this period are eligible for the corresponding benefits.

2. Eligibility
- This activity is open to all registered users of our [App Name/Platform Name].
- Users must have a valid account in good standing on the platform to participate in the recharge activity.

3. Recharge Rewards
- Tier 1 Recharge:
  · For users who recharge [Amount 1], they will receive [Reward 1]. For example, if a user recharges \$10, they will get 100 bonus coins.
- Tier 2 Recharge:
  · When a user recharges [Amount 2], they are eligible for [Reward 2]. Such as recharging \$50, users will receive a special in-app item and 500 bonus coins.
- Tier 3 Recharge:
  · For those who recharge [Amount 3], the reward is [Reward 3]. For instance, a recharge of \$100 will entitle the user to a VIP membership for one month and 1000 bonus coins.

4. Reward Claiming
Rewards will be automatically credited to the user's account within [Time Limit] after the successful recharge. For example, bonus coins will be added to the user's wallet within 24 hours. In the case of in-app items or VIP memberships, they will be activated immediately for the user to use.

5. Terms and Conditions
The platform reserves the right to modify or cancel the activity at any time. In such a case, users will be notified in advance through in-app announcements or other appropriate channels. Any attempt to manipulate the recharge process or abuse the activity rules may result in the forfeiture of rewards and possible account suspension. The interpretation of these activity rules is subject to the platform. If users have any questions regarding the activity, they can contact our customer support team at [Contact Information]. This activity is not applicable in conjunction with other ongoing promotions, unless otherwise stated.""",

  // Video tab
  TranslationKeys.trending: 'Trends',
  TranslationKeys.call: 'Anrufen',
  TranslationKeys.chat: 'Chat',
  TranslationKeys.video: 'Video',
  TranslationKeys.personalSignature: 'Persönliche Signatur',
  TranslationKeys.online: 'Online',

  // Settings & Language
  TranslationKeys.language: 'Sprache',
  TranslationKeys.languageEnglish: 'Englisch',
  TranslationKeys.languageChinese: 'Vereinfachtes Chinesisch',
  TranslationKeys.languageArabic: 'Arabisch',
  TranslationKeys.languageChanged: 'Sprache aktualisiert',
  TranslationKeys.autoTranslate: 'Automatische Übersetzung',

  // EasyRefresh texts
  TranslationKeys.erHeaderDrag: 'Nach unten ziehen zum Aktualisieren',
  TranslationKeys.erHeaderArmed: 'Loslassen zum Aktualisieren',
  TranslationKeys.erHeaderReady: 'Aktualisierung gleich...',
  TranslationKeys.erHeaderProcessing: 'Aktualisierung...',
  TranslationKeys.erHeaderProcessed: 'Aktualisierung abgeschlossen',
  TranslationKeys.erHeaderFailed: 'Aktualisierung fehlgeschlagen',
  TranslationKeys.erHeaderNoMore: 'Keine weiteren Daten',
  TranslationKeys.erHeaderMessage: 'Letzte Aktualisierung: %T',

  TranslationKeys.erFooterDrag: 'Nach oben ziehen für mehr',
  TranslationKeys.erFooterArmed: 'Loslassen für mehr',
  TranslationKeys.erFooterReady: 'Laden gleich...',
  TranslationKeys.erFooterProcessing: 'Laden...',
  TranslationKeys.erFooterProcessed: 'Laden abgeschlossen',
  TranslationKeys.erFooterFailed: 'Laden fehlgeschlagen',
  TranslationKeys.erFooterNoMore: 'Keine weiteren Daten',
  TranslationKeys.erFooterMessage: 'Letzte Aktualisierung: %T',
  TranslationKeys.chatGiftMultiplySymbol: 'x',
  TranslationKeys.chatCardClickToView: 'Klicken zum Anzeigen',
  TranslationKeys.chatClearConfirmMessage: 'Sind Sie sicher, dass Sie den Chatverlauf mit diesem Benutzer löschen möchten?',
  TranslationKeys.chatClearConfirmButton: 'Bestätigen',
  TranslationKeys.chatClearCloseButton: 'Geschlossen',

  // Call related
  TranslationKeys.callCalling: 'Anruf läuft, bitte warten',
  TranslationKeys.callVideoPrice: 'Videoanruf: @price Münzen/Min',
  TranslationKeys.callHangup: 'Auflegen',
  TranslationKeys.callHangupConfirm: 'Sind Sie sicher, dass Sie auflegen möchten?',
  TranslationKeys.callContinue: 'Anruf fortsetzen',
  TranslationKeys.callFreeRetentionTitle: 'Warte, geh noch nicht! Du hast noch @seconds s @freeText Videoanrufzeit übrig.',
  TranslationKeys.callFreeText: 'KOSTENLOS',
  TranslationKeys.callAccept: 'Annehmen',
  TranslationKeys.callCamera: 'Kamera',
  TranslationKeys.callCameraOffHint: 'Sie haben die Kamera ausgeschaltet',
  TranslationKeys.callCameraOn: 'Kamera an',
  TranslationKeys.callCameraOff: 'Kamera aus',
  TranslationKeys.callEnded: 'Der Anruf ist beendet',
  TranslationKeys.callBusyNoOperation: 'Videoanruf läuft, keine Operationen',
  TranslationKeys.recharge: 'Aufladen',

  // Gender
  TranslationKeys.genderMale: 'Männlich',
  TranslationKeys.genderFemale: 'Weiblich',

  // Profile edit
  TranslationKeys.profileEditTitle: 'Profil bearbeiten',
  TranslationKeys.profileNickname: 'Spitzname',
  TranslationKeys.profileGender: 'Geschlecht',
  TranslationKeys.profileSignature: 'Signatur',
  TranslationKeys.profileBirth: 'Geburtstag',
  TranslationKeys.profileSave: 'Speichern',
  TranslationKeys.profileSaveSuccess: 'Erfolgreich gespeichert',
  TranslationKeys.basicData: 'Grundinformationen',
  TranslationKeys.profileUserId: 'Benutzer-ID',
  TranslationKeys.profileNationality: 'Nationalität',
  TranslationKeys.album: 'Album',
  TranslationKeys.albumSelectFromGallery: 'Aus Galerie auswählen',
  TranslationKeys.albumTakePhoto: 'Foto aufnehmen',
  TranslationKeys.albumUploadFailed: 'Upload fehlgeschlagen, bitte erneut versuchen',
  TranslationKeys.albumUploading: 'Hochladen...',

  // Text edit page
  TranslationKeys.textEditSave: 'speichern',
  TranslationKeys.textEditNicknamePlaceholder: 'Geben Sie Ihren Spitznamen ein',
  TranslationKeys.textEditSignaturePlaceholder: 'Geben Sie Ihre Bio ein',

  // Call records page
  TranslationKeys.closeFriend: 'Enger Freund',
  TranslationKeys.closeFriendEmptyTip: 'Noch keine engen Freunde',
  TranslationKeys.callRecords: 'Anrufverlauf',
  TranslationKeys.ingoingCall: 'Eingehender Anruf',
  TranslationKeys.outgoingCall: 'Ausgehender Anruf',
  TranslationKeys.callTabMessage: 'Nachricht',
  TranslationKeys.callTabCall: 'Anruf',
};

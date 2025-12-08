import 'translation_keys.dart';

const Map<String, String> fr = {
  // Network request related
  TranslationKeys.httpConnectTimeout: 'Délai de connexion dépassé',
  TranslationKeys.httpReceiveTimeout: 'Délai de réception dépassé',
  TranslationKeys.httpSendTimeout: 'Délai d\'envoi dépassé',
  TranslationKeys.httpCancel: 'Requête annulée',
  TranslationKeys.networkError: 'Erreur réseau',
  TranslationKeys.systemError: 'Erreur système',
  TranslationKeys.unauthorized: 'Accès non autorisé',
  TranslationKeys.forbidden: 'Accès interdit',
  TranslationKeys.notFound: 'Ressource introuvable',
  TranslationKeys.requestFailed: 'Échec de la requête',
  TranslationKeys.internalServerError: 'Erreur interne du serveur',

  // Login related
  TranslationKeys.loginButton: 'Connexion',
  TranslationKeys.loginAgreement: 'En vous connectant, vous acceptez les Conditions d\'utilisation et la Politique de confidentialité',
  TranslationKeys.loginFastButton: 'Connexion rapide',
  TranslationKeys.loginOrLoginWith: 'Ou connectez-vous avec',
  TranslationKeys.loginCantLogin: 'Impossible de se connecter ?',
  TranslationKeys.loginAgreementPrefix: 'En vous inscrivant, vous acceptez notre ',
  TranslationKeys.loginPrivacyPolicy: 'politique de confidentialité ',
  TranslationKeys.loginAgreementAnd: 'et ',
  TranslationKeys.loginTermsOfService: 'conditions d’utilisation',

  // Login process prompts
  TranslationKeys.loginLoading: 'Connexion en cours...',
  TranslationKeys.loginSuccess: 'Connexion réussie',

  // Login agreement dialog
  TranslationKeys.loginAgreementDialogTitle: 'Conditions d\'utilisation',
  TranslationKeys.loginAgreementDialogMessagePrefix: 'Veuillez lire et accepter notre ',
  TranslationKeys.loginAgreementDialogMessageSuffix: ' avant de continuer.',
  TranslationKeys.loginAgreementDialogConfirm: 'Accepter et Continuer',
  TranslationKeys.loginAgreementDialogCancel: 'Annuler',

  // Phone login
  TranslationKeys.phoneLogin: 'Connexion par téléphone',
  TranslationKeys.phoneNumber: 'Numéro de téléphone',
  TranslationKeys.verificationCode: 'Code de vérification',
  TranslationKeys.sendCode: 'Envoyer le code',
  TranslationKeys.resendCode: 'Renvoyer',
  TranslationKeys.phoneLoginButton: 'Connexion',
  TranslationKeys.phoneNumberHint: 'Entrez votre numéro de téléphone',
  TranslationKeys.verificationCodeHint: 'Entrez le code de vérification',
  TranslationKeys.codeSentSuccess: 'Code de vérification envoyé',
  TranslationKeys.phoneNumberRequired: 'Veuillez entrer le numéro de téléphone',
  TranslationKeys.verificationCodeRequired: 'Veuillez entrer le code de vérification',

  // Home tabs & common
  TranslationKeys.tabVideo: 'Vidéo',
  TranslationKeys.tabMessage: 'Message',
  TranslationKeys.tabMe: 'Moi',
  TranslationKeys.noData: 'Aucune donnée',

  // Message page
  TranslationKeys.messageTitle: 'Message',
  TranslationKeys.noConversations: 'Aucune conversation',
  TranslationKeys.conversation: 'Conversation',
  TranslationKeys.userWithId: 'Utilisateur@uid',
  TranslationKeys.msgTypeImage: '[Image]',
  TranslationKeys.msgTypeAudio: '[Audio]',
  TranslationKeys.msgTypeGift: '[Cadeau]',
  TranslationKeys.msgTypeCard: '[Carte]',
  TranslationKeys.msgTypeShareRoom: '[Partage de salon]',
  TranslationKeys.msgTypeVideoChat: '[Appel vidéo]',
  TranslationKeys.msgTypeVideo: '[Vidéo]',
  TranslationKeys.msgTypePrivateVideo: '[Vidéo privée]',
  TranslationKeys.msgTypePrivateImage: '[Image privée]',
  TranslationKeys.unsupportedMessageType: '[Message non pris en charge]',

  // Common
  TranslationKeys.commonCancel: 'Annuler',
  TranslationKeys.commonConfirm: 'Confirmer',
  TranslationKeys.commonTips: 'Conseils',
  TranslationKeys.commonReport: 'Signaler',
  TranslationKeys.commonViewInformation: 'Voir les informations',
  TranslationKeys.commonBlock: 'Bloquer',
  TranslationKeys.commonUnblock: 'Débloquer',
  TranslationKeys.commonClearChat: 'Effacer l\'historique',
  TranslationKeys.commonReply: 'Répondre',
  TranslationKeys.chatActionVideo: 'Vidéo',
  TranslationKeys.chatActionGift: 'Cadeau',
  TranslationKeys.chatActionCamera: 'Caméra',
  TranslationKeys.chatActionPhoto: 'Photo',
  TranslationKeys.chatHintSayHello: 'Dites bonjour…',

  // Chat page
  TranslationKeys.chatLoadMore: 'Voir les messages précédents',
  TranslationKeys.chatLoadingHistory: 'Chargement de l\'historique...',
  TranslationKeys.chatHoldToTalk: 'Maintenez pour parler',
  TranslationKeys.chatReleaseToSend: 'Relâchez pour envoyer',
  TranslationKeys.chatCancelRecording: 'Enregistrement annulé',
  TranslationKeys.chatRecordTooShort: 'Enregistrement trop court',
  TranslationKeys.chatAudioUnavailable: 'Audio indisponible',
  TranslationKeys.chatRecordSlideUpHint: 'Relâchez pour envoyer, glissez vers le haut pour annuler',
  TranslationKeys.chatEmojiRecentsEmpty: 'Pas d\'emojis récents',
  TranslationKeys.chatEmojiSearchHint: 'Rechercher un emoji',
  TranslationKeys.chatTranslate: 'Traduire',
  TranslationKeys.chatTranslating: 'Traduction en cours...',
  TranslationKeys.chatTranslateFailed: 'Échec de la traduction',
  TranslationKeys.giftSendButton: 'Envoyer',
  TranslationKeys.giftLoadRetry: 'Réessayer',
  TranslationKeys.giftReceived: 'Reçu',
  TranslationKeys.giftSentYouGift: 'vous a envoyé @gift',
  TranslationKeys.giftYouSentGift: 'Vous avez envoyé @gift',
  TranslationKeys.messageMenuPin: 'Épingler la conversation',
  TranslationKeys.messageMenuUnpin: 'Désépingler la conversation',
  TranslationKeys.messageMenuDelete: 'Supprimer la conversation',
  TranslationKeys.messageMenuDeleteAll: 'Supprimer toutes les conversations',
  TranslationKeys.messageMenuMarkRead: 'Tout marquer comme lu',
  TranslationKeys.chatCopy: 'Copier',
  TranslationKeys.copySuccessSimple: 'Copié',

  // Permissions
  TranslationKeys.permissionDialogTitle: 'Autorisation requise',
  TranslationKeys.permissionDialogMessage: 'Certaines autorisations sont refusées de manière permanente. Veuillez les activer dans les paramètres système pour continuer.',
  TranslationKeys.permissionDialogSettings: 'Ouvrir les paramètres',

  // Me tab
  TranslationKeys.notLoggedIn: 'Non connecté',
  TranslationKeys.idLabel: 'ID : @uid',
  TranslationKeys.copySuccess: 'Copié : @text',
  TranslationKeys.wallet: 'Portefeuille',
  TranslationKeys.helpAndFeedback: 'Aide et commentaires',
  TranslationKeys.settings: 'Paramètres',
  TranslationKeys.aboutUs: 'À propos de nous',
  TranslationKeys.aboutPrivacyAgreement: 'Politique de confidentialité',
  TranslationKeys.aboutUserAgreement: 'Conditions d\'utilisation',
  TranslationKeys.aboutApplicationVersion: 'Version de l\'application',
  TranslationKeys.aboutEnterOfficialWebsite: 'Visiter le site officiel',
  TranslationKeys.logout: 'Déconnexion',
  TranslationKeys.exitThisAccount: 'Voulez-vous vous déconnecter de ce compte ?',

  // Coin store
  TranslationKeys.coinStore: 'Boutique de pièces',
  TranslationKeys.coinStoreTitle: 'Mes pièces',
  TranslationKeys.coinStoreHistory: 'Historique',
  TranslationKeys.coinStoreChannels: 'Canaux de recharge',
  TranslationKeys.coinStoreNoChannels: 'Aucun canal disponible',
  TranslationKeys.coinStoreNoProducts: 'Aucun forfait disponible',
  TranslationKeys.coinStoreConfirm: 'Confirmer la recharge',
  TranslationKeys.coinStoreTip: 'Si vous rencontrez des problèmes de recharge, veuillez contacter',
  TranslationKeys.coinStoreCustomerService: 'Service client',
  TranslationKeys.coinStorePaymentSuccess: 'Paiement réussi',
  TranslationKeys.coinStoreFirstChargeBuyNow: 'Acheter maintenant',
  TranslationKeys.coinStoreFirstChargeBonus: 'Bonus',
  TranslationKeys.coinStoreFirstChargeFaq: 'Règles',
  TranslationKeys.coinStoreFirstChargeRemainingTime: 'Temps restant',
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
  TranslationKeys.trending: 'Tendances',
  TranslationKeys.call: 'Appeler',
  TranslationKeys.chat: 'Discussion',
  TranslationKeys.video: 'Vidéo',
  TranslationKeys.personalSignature: 'Signature personnelle',
  TranslationKeys.online: 'En ligne',

  // Settings & Language
  TranslationKeys.language: 'Langue',
  TranslationKeys.languageEnglish: 'Anglais',
  TranslationKeys.languageChinese: 'Chinois simplifié',
  TranslationKeys.languageArabic: 'Arabe',
  TranslationKeys.languageChanged: 'Langue mise à jour',
  TranslationKeys.autoTranslate: 'Traduction automatique',

  // EasyRefresh texts
  TranslationKeys.erHeaderDrag: 'Tirez vers le bas pour actualiser',
  TranslationKeys.erHeaderArmed: 'Relâchez pour actualiser',
  TranslationKeys.erHeaderReady: 'Actualisation imminente...',
  TranslationKeys.erHeaderProcessing: 'Actualisation en cours...',
  TranslationKeys.erHeaderProcessed: 'Actualisation terminée',
  TranslationKeys.erHeaderFailed: 'Échec de l\'actualisation',
  TranslationKeys.erHeaderNoMore: 'Plus de données',
  TranslationKeys.erHeaderMessage: 'Dernière mise à jour : %T',

  TranslationKeys.erFooterDrag: 'Tirez vers le haut pour charger plus',
  TranslationKeys.erFooterArmed: 'Relâchez pour charger plus',
  TranslationKeys.erFooterReady: 'Chargement imminent...',
  TranslationKeys.erFooterProcessing: 'Chargement...',
  TranslationKeys.erFooterProcessed: 'Chargement terminé',
  TranslationKeys.erFooterFailed: 'Échec du chargement',
  TranslationKeys.erFooterNoMore: 'Plus de données',
  TranslationKeys.erFooterMessage: 'Dernière mise à jour : %T',
  TranslationKeys.chatGiftMultiplySymbol: 'x',
  TranslationKeys.chatCardClickToView: 'Cliquez pour voir',
  TranslationKeys.chatClearConfirmMessage: 'Êtes-vous sûr de vouloir effacer l\'historique de discussion avec cet utilisateur ?',
  TranslationKeys.chatClearConfirmButton: 'Confirmer',
  TranslationKeys.chatClearCloseButton: 'Fermé',

  // Call related
  TranslationKeys.callCalling: 'Appel en cours, veuillez patienter',
  TranslationKeys.callVideoPrice: 'Appel vidéo : @price pièces/min',
  TranslationKeys.callHangup: 'Raccrocher',
  TranslationKeys.callHangupConfirm: 'Êtes-vous sûr de vouloir raccrocher ?',
  TranslationKeys.callContinue: 'Continuer l\'appel',
  TranslationKeys.callFreeRetentionTitle: 'Attendez, ne partez pas encore ! Il vous reste @seconds s de @freeText pour l\'appel vidéo.',
  TranslationKeys.callFreeText: 'GRATUIT',
  TranslationKeys.callAccept: 'Accepter',
  TranslationKeys.callCamera: 'Caméra',
  TranslationKeys.callCameraOffHint: 'Vous avez désactivé la caméra',
  TranslationKeys.callCameraOn: 'Caméra activée',
  TranslationKeys.callCameraOff: 'Caméra désactivée',
  TranslationKeys.callEnded: 'L\'appel est terminé',
  TranslationKeys.callBusyNoOperation: 'Appel vidéo en cours, aucune opération',
  TranslationKeys.recharge: 'Recharger',

  // Gender
  TranslationKeys.genderMale: 'Homme',
  TranslationKeys.genderFemale: 'Femme',

  // Profile edit
  TranslationKeys.profileEditTitle: 'Modifier le profil',
  TranslationKeys.profileNickname: 'Pseudo',
  TranslationKeys.profileGender: 'Genre',
  TranslationKeys.profileSignature: 'Signature',
  TranslationKeys.profileBirth: 'Date de naissance',
  TranslationKeys.profileSave: 'Enregistrer',
  TranslationKeys.profileSaveSuccess: 'Enregistré avec succès',
  TranslationKeys.basicData: 'Informations de base',
  TranslationKeys.profileUserId: 'ID utilisateur',
  TranslationKeys.profileNationality: 'Nationalité',
  TranslationKeys.album: 'Album',
  TranslationKeys.albumSelectFromGallery: 'Sélectionner depuis la galerie',
  TranslationKeys.albumTakePhoto: 'Prendre une photo',
  TranslationKeys.albumUploadFailed: 'Échec du téléchargement, veuillez réessayer',
  TranslationKeys.albumUploading: 'Téléchargement...',

  // Text edit page
  TranslationKeys.textEditSave: 'enregistrer',
  TranslationKeys.textEditNicknamePlaceholder: 'Entrez votre pseudo',
  TranslationKeys.textEditSignaturePlaceholder: 'Entrez votre bio',

  // Call records page
  TranslationKeys.closeFriend: 'Ami proche',
  TranslationKeys.closeFriendEmptyTip: 'Pas encore d\'amis proches',
  TranslationKeys.callRecords: 'Historique des appels',
  TranslationKeys.ingoingCall: 'Appel entrant',
  TranslationKeys.outgoingCall: 'Appel sortant',
  TranslationKeys.callTabMessage: 'Message',
  TranslationKeys.callTabCall: 'Appel',
};

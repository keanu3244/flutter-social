import 'translation_keys.dart';

const Map<String, String> es = {
  // Network request related
  TranslationKeys.httpConnectTimeout: 'Tiempo de conexión agotado',
  TranslationKeys.httpReceiveTimeout: 'Tiempo de recepción agotado',
  TranslationKeys.httpSendTimeout: 'Tiempo de envío agotado',
  TranslationKeys.httpCancel: 'Solicitud cancelada',
  TranslationKeys.networkError: 'Error de red',
  TranslationKeys.systemError: 'Error del sistema',
  TranslationKeys.unauthorized: 'Acceso no autorizado',
  TranslationKeys.forbidden: 'Acceso prohibido',
  TranslationKeys.notFound: 'Recurso no encontrado',
  TranslationKeys.requestFailed: 'Solicitud fallida',
  TranslationKeys.internalServerError: 'Error interno del servidor',

  // Login related
  TranslationKeys.loginButton: 'Iniciar sesión',
  TranslationKeys.loginAgreement: 'Al iniciar sesión, aceptas el Acuerdo de Usuario y la Política de Privacidad',
  TranslationKeys.loginFastButton: 'Inicio rápido',
  TranslationKeys.loginOrLoginWith: 'O inicia sesión con',
  TranslationKeys.loginCantLogin: '¿No puedes iniciar sesión?',
  TranslationKeys.loginAgreementPrefix: 'Al registrarte, aceptas nuestra ',
  TranslationKeys.loginPrivacyPolicy: 'política de privacidad ',
  TranslationKeys.loginAgreementAnd: 'y ',
  TranslationKeys.loginTermsOfService: 'términos del servicio',

  // Login process prompts
  TranslationKeys.loginLoading: 'Iniciando sesión...',
  TranslationKeys.loginSuccess: 'Inicio de sesión exitoso',

  // Login agreement dialog
  TranslationKeys.loginAgreementDialogTitle: 'Acuerdo de Usuario',
  TranslationKeys.loginAgreementDialogMessagePrefix: 'Por favor lea y acepte nuestra ',
  TranslationKeys.loginAgreementDialogMessageSuffix: ' antes de continuar.',
  TranslationKeys.loginAgreementDialogConfirm: 'Aceptar y Continuar',
  TranslationKeys.loginAgreementDialogCancel: 'Cancelar',

  // Phone login
  TranslationKeys.phoneLogin: 'Inicio de sesión por teléfono',
  TranslationKeys.phoneNumber: 'Número de teléfono',
  TranslationKeys.verificationCode: 'Código de verificación',
  TranslationKeys.sendCode: 'Enviar código',
  TranslationKeys.resendCode: 'Reenviar',
  TranslationKeys.phoneLoginButton: 'Iniciar sesión',
  TranslationKeys.phoneNumberHint: 'Ingresa tu número de teléfono',
  TranslationKeys.verificationCodeHint: 'Ingresa el código de verificación',
  TranslationKeys.codeSentSuccess: 'Código de verificación enviado',
  TranslationKeys.phoneNumberRequired: 'Por favor ingresa el número de teléfono',
  TranslationKeys.verificationCodeRequired: 'Por favor ingresa el código de verificación',

  // Home tabs & common
  TranslationKeys.tabVideo: 'Video',
  TranslationKeys.tabMessage: 'Mensaje',
  TranslationKeys.tabMe: 'Yo',
  TranslationKeys.noData: 'Sin datos',

  // Message page
  TranslationKeys.messageTitle: 'Mensaje',
  TranslationKeys.noConversations: 'Sin conversaciones',
  TranslationKeys.conversation: 'Conversación',
  TranslationKeys.userWithId: 'Usuario@uid',
  TranslationKeys.msgTypeImage: '[Imagen]',
  TranslationKeys.msgTypeAudio: '[Audio]',
  TranslationKeys.msgTypeGift: '[Regalo]',
  TranslationKeys.msgTypeCard: '[Tarjeta]',
  TranslationKeys.msgTypeShareRoom: '[Compartir sala]',
  TranslationKeys.msgTypeVideoChat: '[Videollamada]',
  TranslationKeys.msgTypeVideo: '[Video]',
  TranslationKeys.msgTypePrivateVideo: '[Video privado]',
  TranslationKeys.msgTypePrivateImage: '[Imagen privada]',
  TranslationKeys.unsupportedMessageType: '[Mensaje no soportado]',

  // Common
  TranslationKeys.commonCancel: 'Cancelar',
  TranslationKeys.commonConfirm: 'Confirmar',
  TranslationKeys.commonTips: 'Consejos',
  TranslationKeys.commonReport: 'Reportar',
  TranslationKeys.commonViewInformation: 'Ver información',
  TranslationKeys.commonBlock: 'Bloquear',
  TranslationKeys.commonUnblock: 'Desbloquear',
  TranslationKeys.commonClearChat: 'Borrar historial de chat',
  TranslationKeys.commonReply: 'Responder',
  TranslationKeys.chatActionVideo: 'Video',
  TranslationKeys.chatActionGift: 'Regalo',
  TranslationKeys.chatActionCamera: 'Cámara',
  TranslationKeys.chatActionPhoto: 'Foto',
  TranslationKeys.chatHintSayHello: 'Di hola…',

  // Chat page
  TranslationKeys.chatLoadMore: 'Ver mensajes anteriores',
  TranslationKeys.chatLoadingHistory: 'Cargando historial...',
  TranslationKeys.chatHoldToTalk: 'Mantén presionado para hablar',
  TranslationKeys.chatReleaseToSend: 'Suelta para enviar',
  TranslationKeys.chatCancelRecording: 'Grabación cancelada',
  TranslationKeys.chatRecordTooShort: 'Grabación muy corta',
  TranslationKeys.chatAudioUnavailable: 'Audio no disponible',
  TranslationKeys.chatRecordSlideUpHint: 'Suelta para enviar, desliza hacia arriba para cancelar',
  TranslationKeys.chatEmojiRecentsEmpty: 'Sin emojis recientes',
  TranslationKeys.chatEmojiSearchHint: 'Buscar emoji',
  TranslationKeys.chatTranslate: 'Traducir',
  TranslationKeys.chatTranslating: 'Traduciendo...',
  TranslationKeys.chatTranslateFailed: 'Traducción fallida',
  TranslationKeys.giftSendButton: 'Enviar',
  TranslationKeys.giftLoadRetry: 'Reintentar',
  TranslationKeys.giftReceived: 'Recibido',
  TranslationKeys.giftSentYouGift: 'te envió @gift',
  TranslationKeys.giftYouSentGift: 'Enviaste @gift',
  TranslationKeys.messageMenuPin: 'Fijar conversación',
  TranslationKeys.messageMenuUnpin: 'Desfijar conversación',
  TranslationKeys.messageMenuDelete: 'Eliminar conversación',
  TranslationKeys.messageMenuDeleteAll: 'Eliminar todas las conversaciones',
  TranslationKeys.messageMenuMarkRead: 'Marcar todo como leído',
  TranslationKeys.chatCopy: 'Copiar',
  TranslationKeys.copySuccessSimple: 'Copiado',

  // Permissions
  TranslationKeys.permissionDialogTitle: 'Permiso requerido',
  TranslationKeys.permissionDialogMessage: 'Algunos permisos están permanentemente denegados. Por favor habilítalos en la configuración del sistema para continuar.',
  TranslationKeys.permissionDialogSettings: 'Abrir configuración',

  // Me tab
  TranslationKeys.notLoggedIn: 'No has iniciado sesión',
  TranslationKeys.idLabel: 'ID: @uid',
  TranslationKeys.copySuccess: 'Copiado: @text',
  TranslationKeys.wallet: 'Billetera',
  TranslationKeys.helpAndFeedback: 'Ayuda y comentarios',
  TranslationKeys.settings: 'Configuración',
  TranslationKeys.aboutUs: 'Sobre nosotros',
  TranslationKeys.aboutPrivacyAgreement: 'Política de privacidad',
  TranslationKeys.aboutUserAgreement: 'Acuerdo de usuario',
  TranslationKeys.aboutApplicationVersion: 'Versión de la aplicación',
  TranslationKeys.aboutEnterOfficialWebsite: 'Visitar sitio oficial',
  TranslationKeys.logout: 'Cerrar sesión',
  TranslationKeys.exitThisAccount: '¿Deseas cerrar sesión de esta cuenta?',

  // Coin store
  TranslationKeys.coinStore: 'Tienda de monedas',
  TranslationKeys.coinStoreTitle: 'Mis monedas',
  TranslationKeys.coinStoreHistory: 'Historial',
  TranslationKeys.coinStoreChannels: 'Canales de recarga',
  TranslationKeys.coinStoreNoChannels: 'No hay canales disponibles',
  TranslationKeys.coinStoreNoProducts: 'No hay paquetes disponibles',
  TranslationKeys.coinStoreConfirm: 'Confirmar recarga',
  TranslationKeys.coinStoreTip: 'Si tienes problemas con la recarga, por favor contacta',
  TranslationKeys.coinStoreCustomerService: 'Servicio al cliente',
  TranslationKeys.coinStorePaymentSuccess: 'Pago exitoso',
  TranslationKeys.coinStoreFirstChargeBuyNow: 'Comprar ahora',
  TranslationKeys.coinStoreFirstChargeBonus: 'Bonus',
  TranslationKeys.coinStoreFirstChargeFaq: 'Reglas',
  TranslationKeys.coinStoreFirstChargeRemainingTime: 'Tiempo restante',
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
  TranslationKeys.trending: 'Tendencias',
  TranslationKeys.call: 'Llamar',
  TranslationKeys.chat: 'Chat',
  TranslationKeys.video: 'Video',
  TranslationKeys.personalSignature: 'Firma personal',
  TranslationKeys.online: 'En línea',

  // Settings & Language
  TranslationKeys.language: 'Idioma',
  TranslationKeys.languageEnglish: 'Inglés',
  TranslationKeys.languageChinese: 'Chino simplificado',
  TranslationKeys.languageArabic: 'Árabe',
  TranslationKeys.languageChanged: 'Idioma actualizado',
  TranslationKeys.autoTranslate: 'Traducción automática',

  // EasyRefresh texts
  TranslationKeys.erHeaderDrag: 'Desliza hacia abajo para actualizar',
  TranslationKeys.erHeaderArmed: 'Suelta para actualizar',
  TranslationKeys.erHeaderReady: 'Actualizando pronto...',
  TranslationKeys.erHeaderProcessing: 'Actualizando...',
  TranslationKeys.erHeaderProcessed: 'Actualización completada',
  TranslationKeys.erHeaderFailed: 'Actualización fallida',
  TranslationKeys.erHeaderNoMore: 'No hay más datos',
  TranslationKeys.erHeaderMessage: 'Última actualización: %T',

  TranslationKeys.erFooterDrag: 'Desliza hacia arriba para cargar más',
  TranslationKeys.erFooterArmed: 'Suelta para cargar más',
  TranslationKeys.erFooterReady: 'Cargando pronto...',
  TranslationKeys.erFooterProcessing: 'Cargando...',
  TranslationKeys.erFooterProcessed: 'Carga completada',
  TranslationKeys.erFooterFailed: 'Carga fallida',
  TranslationKeys.erFooterNoMore: 'No hay más datos',
  TranslationKeys.erFooterMessage: 'Última actualización: %T',
  TranslationKeys.chatGiftMultiplySymbol: 'x',
  TranslationKeys.chatCardClickToView: 'Clic para ver',
  TranslationKeys.chatClearConfirmMessage: '¿Estás seguro de borrar el historial de chat con este usuario?',
  TranslationKeys.chatClearConfirmButton: 'Confirmar',
  TranslationKeys.chatClearCloseButton: 'Cerrado',

  // Call related
  TranslationKeys.callCalling: 'Llamando, por favor espera',
  TranslationKeys.callVideoPrice: 'Videollamada: @price monedas/min',
  TranslationKeys.callHangup: 'Colgar',
  TranslationKeys.callHangupConfirm: '¿Estás seguro de colgar?',
  TranslationKeys.callContinue: 'Continuar llamada',
  TranslationKeys.callFreeRetentionTitle: '¡Espera, no te vayas todavía! Aún tienes @seconds s de @freeText de videollamada.',
  TranslationKeys.callFreeText: 'GRATIS',
  TranslationKeys.callAccept: 'Aceptar',
  TranslationKeys.callCamera: 'Cámara',
  TranslationKeys.callCameraOffHint: 'Has desactivado la cámara',
  TranslationKeys.callCameraOn: 'Cámara encendida',
  TranslationKeys.callCameraOff: 'Cámara apagada',
  TranslationKeys.callEnded: 'La llamada ha terminado',
  TranslationKeys.callBusyNoOperation: 'Videollamada en curso, sin operaciones',
  TranslationKeys.recharge: 'Recargar',

  // Gender
  TranslationKeys.genderMale: 'Masculino',
  TranslationKeys.genderFemale: 'Femenino',

  // Profile edit
  TranslationKeys.profileEditTitle: 'Editar perfil',
  TranslationKeys.profileNickname: 'Apodo',
  TranslationKeys.profileGender: 'Género',
  TranslationKeys.profileSignature: 'Firma',
  TranslationKeys.profileBirth: 'Cumpleaños',
  TranslationKeys.profileSave: 'Guardar',
  TranslationKeys.profileSaveSuccess: 'Guardado exitosamente',
  TranslationKeys.basicData: 'Información básica',
  TranslationKeys.profileUserId: 'ID de usuario',
  TranslationKeys.profileNationality: 'Nacionalidad',
  TranslationKeys.album: 'Álbum',
  TranslationKeys.albumSelectFromGallery: 'Seleccionar de galería',
  TranslationKeys.albumTakePhoto: 'Tomar foto',
  TranslationKeys.albumUploadFailed: 'Subida fallida, por favor intenta de nuevo',
  TranslationKeys.albumUploading: 'Subiendo...',

  // Text edit page
  TranslationKeys.textEditSave: 'guardar',
  TranslationKeys.textEditNicknamePlaceholder: 'Ingresa tu apodo',
  TranslationKeys.textEditSignaturePlaceholder: 'Ingresa tu bio',

  // Call records page
  TranslationKeys.closeFriend: 'Amigo cercano',
  TranslationKeys.closeFriendEmptyTip: 'Aún no hay amigos cercanos',
  TranslationKeys.callRecords: 'Historial de llamadas',
  TranslationKeys.ingoingCall: 'Llamada entrante',
  TranslationKeys.outgoingCall: 'Llamada saliente',
  TranslationKeys.callTabMessage: 'Mensaje',
  TranslationKeys.callTabCall: 'Llamada',
};

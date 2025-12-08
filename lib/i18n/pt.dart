import 'translation_keys.dart';

const Map<String, String> pt = {
  // Network request related
  TranslationKeys.httpConnectTimeout: 'Tempo de conexão esgotado',
  TranslationKeys.httpReceiveTimeout: 'Tempo de recebimento esgotado',
  TranslationKeys.httpSendTimeout: 'Tempo de envio esgotado',
  TranslationKeys.httpCancel: 'Solicitação cancelada',
  TranslationKeys.networkError: 'Erro de rede',
  TranslationKeys.systemError: 'Erro do sistema',
  TranslationKeys.unauthorized: 'Acesso não autorizado',
  TranslationKeys.forbidden: 'Acesso proibido',
  TranslationKeys.notFound: 'Recurso não encontrado',
  TranslationKeys.requestFailed: 'Solicitação falhou',
  TranslationKeys.internalServerError: 'Erro interno do servidor',

  // Login related
  TranslationKeys.loginButton: 'Entrar',
  TranslationKeys.loginAgreement: 'Ao entrar, você concorda com o Acordo do Usuário e a Política de Privacidade',
  TranslationKeys.loginFastButton: 'Login rápido',
  TranslationKeys.loginOrLoginWith: 'Ou entre com',
  TranslationKeys.loginCantLogin: 'Não consegue entrar?',
  TranslationKeys.loginAgreementPrefix: 'Ao registrar-se, você concorda com nossa ',
  TranslationKeys.loginPrivacyPolicy: 'política de privacidade ',
  TranslationKeys.loginAgreementAnd: 'e ',
  TranslationKeys.loginTermsOfService: 'termos de serviço',

  // Login process prompts
  TranslationKeys.loginLoading: 'Entrando...',
  TranslationKeys.loginSuccess: 'Login bem-sucedido',

  // Login agreement dialog
  TranslationKeys.loginAgreementDialogTitle: 'Acordo do Usuário',
  TranslationKeys.loginAgreementDialogMessagePrefix: 'Por favor, leia e concorde com nossa ',
  TranslationKeys.loginAgreementDialogMessageSuffix: ' antes de continuar.',
  TranslationKeys.loginAgreementDialogConfirm: 'Concordar e Continuar',
  TranslationKeys.loginAgreementDialogCancel: 'Cancelar',

  // Phone login
  TranslationKeys.phoneLogin: 'Login por telefone',
  TranslationKeys.phoneNumber: 'Número de telefone',
  TranslationKeys.verificationCode: 'Código de verificação',
  TranslationKeys.sendCode: 'Enviar código',
  TranslationKeys.resendCode: 'Reenviar',
  TranslationKeys.phoneLoginButton: 'Entrar',
  TranslationKeys.phoneNumberHint: 'Digite seu número de telefone',
  TranslationKeys.verificationCodeHint: 'Digite o código de verificação',
  TranslationKeys.codeSentSuccess: 'Código de verificação enviado',
  TranslationKeys.phoneNumberRequired: 'Por favor, digite o número de telefone',
  TranslationKeys.verificationCodeRequired: 'Por favor, digite o código de verificação',

  // Home tabs & common
  TranslationKeys.tabVideo: 'Vídeo',
  TranslationKeys.tabMessage: 'Mensagem',
  TranslationKeys.tabMe: 'Eu',
  TranslationKeys.noData: 'Sem dados',

  // Message page
  TranslationKeys.messageTitle: 'Mensagem',
  TranslationKeys.noConversations: 'Sem conversas',
  TranslationKeys.conversation: 'Conversa',
  TranslationKeys.userWithId: 'Usuário@uid',
  TranslationKeys.msgTypeImage: '[Imagem]',
  TranslationKeys.msgTypeAudio: '[Áudio]',
  TranslationKeys.msgTypeGift: '[Presente]',
  TranslationKeys.msgTypeCard: '[Cartão]',
  TranslationKeys.msgTypeShareRoom: '[Compartilhar sala]',
  TranslationKeys.msgTypeVideoChat: '[Chamada de vídeo]',
  TranslationKeys.msgTypeVideo: '[Vídeo]',
  TranslationKeys.msgTypePrivateVideo: '[Vídeo privado]',
  TranslationKeys.msgTypePrivateImage: '[Imagem privada]',
  TranslationKeys.unsupportedMessageType: '[Mensagem não suportada]',

  // Common
  TranslationKeys.commonCancel: 'Cancelar',
  TranslationKeys.commonConfirm: 'Confirmar',
  TranslationKeys.commonTips: 'Dicas',
  TranslationKeys.commonReport: 'Denunciar',
  TranslationKeys.commonViewInformation: 'Ver informações',
  TranslationKeys.commonBlock: 'Bloquear',
  TranslationKeys.commonUnblock: 'Desbloquear',
  TranslationKeys.commonClearChat: 'Limpar histórico de chat',
  TranslationKeys.commonReply: 'Responder',
  TranslationKeys.chatActionVideo: 'Vídeo',
  TranslationKeys.chatActionGift: 'Presente',
  TranslationKeys.chatActionCamera: 'Câmera',
  TranslationKeys.chatActionPhoto: 'Foto',
  TranslationKeys.chatHintSayHello: 'Diga olá…',

  // Chat page
  TranslationKeys.chatLoadMore: 'Ver mensagens anteriores',
  TranslationKeys.chatLoadingHistory: 'Carregando histórico...',
  TranslationKeys.chatHoldToTalk: 'Segure para falar',
  TranslationKeys.chatReleaseToSend: 'Solte para enviar',
  TranslationKeys.chatCancelRecording: 'Gravação cancelada',
  TranslationKeys.chatRecordTooShort: 'Gravação muito curta',
  TranslationKeys.chatAudioUnavailable: 'Áudio indisponível',
  TranslationKeys.chatRecordSlideUpHint: 'Solte para enviar, deslize para cima para cancelar',
  TranslationKeys.chatEmojiRecentsEmpty: 'Sem emojis recentes',
  TranslationKeys.chatEmojiSearchHint: 'Buscar emoji',
  TranslationKeys.chatTranslate: 'Traduzir',
  TranslationKeys.chatTranslating: 'Traduzindo...',
  TranslationKeys.chatTranslateFailed: 'Tradução falhou',
  TranslationKeys.giftSendButton: 'Enviar',
  TranslationKeys.giftLoadRetry: 'Tentar novamente',
  TranslationKeys.giftReceived: 'Recebido',
  TranslationKeys.giftSentYouGift: 'enviou @gift para você',
  TranslationKeys.giftYouSentGift: 'Você enviou @gift',
  TranslationKeys.messageMenuPin: 'Fixar conversa',
  TranslationKeys.messageMenuUnpin: 'Desafixar conversa',
  TranslationKeys.messageMenuDelete: 'Excluir conversa',
  TranslationKeys.messageMenuDeleteAll: 'Excluir todas as conversas',
  TranslationKeys.messageMenuMarkRead: 'Marcar tudo como lido',
  TranslationKeys.chatCopy: 'Copiar',
  TranslationKeys.copySuccessSimple: 'Copiado',

  // Permissions
  TranslationKeys.permissionDialogTitle: 'Permissão necessária',
  TranslationKeys.permissionDialogMessage: 'Algumas permissões foram negadas permanentemente. Por favor, habilite-as nas configurações do sistema para continuar.',
  TranslationKeys.permissionDialogSettings: 'Abrir configurações',

  // Me tab
  TranslationKeys.notLoggedIn: 'Não conectado',
  TranslationKeys.idLabel: 'ID: @uid',
  TranslationKeys.copySuccess: 'Copiado: @text',
  TranslationKeys.wallet: 'Carteira',
  TranslationKeys.helpAndFeedback: 'Ajuda e feedback',
  TranslationKeys.settings: 'Configurações',
  TranslationKeys.aboutUs: 'Sobre nós',
  TranslationKeys.aboutPrivacyAgreement: 'Política de privacidade',
  TranslationKeys.aboutUserAgreement: 'Acordo do usuário',
  TranslationKeys.aboutApplicationVersion: 'Versão do aplicativo',
  TranslationKeys.aboutEnterOfficialWebsite: 'Visitar site oficial',
  TranslationKeys.logout: 'Sair',
  TranslationKeys.exitThisAccount: 'Deseja sair desta conta?',

  // Coin store
  TranslationKeys.coinStore: 'Loja de moedas',
  TranslationKeys.coinStoreTitle: 'Minhas moedas',
  TranslationKeys.coinStoreHistory: 'Histórico',
  TranslationKeys.coinStoreChannels: 'Canais de recarga',
  TranslationKeys.coinStoreNoChannels: 'Nenhum canal disponível',
  TranslationKeys.coinStoreNoProducts: 'Nenhum pacote disponível',
  TranslationKeys.coinStoreConfirm: 'Confirmar recarga',
  TranslationKeys.coinStoreTip: 'Se tiver problemas com recarga, entre em contato com',
  TranslationKeys.coinStoreCustomerService: 'Atendimento ao cliente',
  TranslationKeys.coinStorePaymentSuccess: 'Pagamento bem-sucedido',
  TranslationKeys.coinStoreFirstChargeBuyNow: 'Comprar agora',
  TranslationKeys.coinStoreFirstChargeBonus: 'Bônus',
  TranslationKeys.coinStoreFirstChargeFaq: 'Regras',
  TranslationKeys.coinStoreFirstChargeRemainingTime: 'Tempo restante',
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
  TranslationKeys.trending: 'Tendências',
  TranslationKeys.call: 'Ligar',
  TranslationKeys.chat: 'Chat',
  TranslationKeys.video: 'Vídeo',
  TranslationKeys.personalSignature: 'Assinatura pessoal',
  TranslationKeys.online: 'Online',

  // Settings & Language
  TranslationKeys.language: 'Idioma',
  TranslationKeys.languageEnglish: 'Inglês',
  TranslationKeys.languageChinese: 'Chinês simplificado',
  TranslationKeys.languageArabic: 'Árabe',
  TranslationKeys.languageChanged: 'Idioma atualizado',
  TranslationKeys.autoTranslate: 'Tradução automática',

  // EasyRefresh texts
  TranslationKeys.erHeaderDrag: 'Puxe para baixo para atualizar',
  TranslationKeys.erHeaderArmed: 'Solte para atualizar',
  TranslationKeys.erHeaderReady: 'Atualizando em breve...',
  TranslationKeys.erHeaderProcessing: 'Atualizando...',
  TranslationKeys.erHeaderProcessed: 'Atualização concluída',
  TranslationKeys.erHeaderFailed: 'Atualização falhou',
  TranslationKeys.erHeaderNoMore: 'Sem mais dados',
  TranslationKeys.erHeaderMessage: 'Última atualização: %T',

  TranslationKeys.erFooterDrag: 'Puxe para cima para carregar mais',
  TranslationKeys.erFooterArmed: 'Solte para carregar mais',
  TranslationKeys.erFooterReady: 'Carregando em breve...',
  TranslationKeys.erFooterProcessing: 'Carregando...',
  TranslationKeys.erFooterProcessed: 'Carregamento concluído',
  TranslationKeys.erFooterFailed: 'Carregamento falhou',
  TranslationKeys.erFooterNoMore: 'Sem mais dados',
  TranslationKeys.erFooterMessage: 'Última atualização: %T',
  TranslationKeys.chatGiftMultiplySymbol: 'x',
  TranslationKeys.chatCardClickToView: 'Clique para ver',
  TranslationKeys.chatClearConfirmMessage: 'Tem certeza de que deseja limpar o histórico de chat com este usuário?',
  TranslationKeys.chatClearConfirmButton: 'Confirmar',
  TranslationKeys.chatClearCloseButton: 'Fechado',

  // Call related
  TranslationKeys.callCalling: 'Ligando, aguarde',
  TranslationKeys.callVideoPrice: 'Chamada de vídeo: @price moedas/min',
  TranslationKeys.callHangup: 'Desligar',
  TranslationKeys.callHangupConfirm: 'Tem certeza de que deseja desligar?',
  TranslationKeys.callContinue: 'Continuar chamada',
  TranslationKeys.callFreeRetentionTitle: 'Espere, não vá ainda! Você ainda tem @seconds s de @freeText de chamada de vídeo.',
  TranslationKeys.callFreeText: 'GRÁTIS',
  TranslationKeys.callAccept: 'Aceitar',
  TranslationKeys.callCamera: 'Câmera',
  TranslationKeys.callCameraOffHint: 'Você desligou a câmera',
  TranslationKeys.callCameraOn: 'Câmera ligada',
  TranslationKeys.callCameraOff: 'Câmera desligada',
  TranslationKeys.callEnded: 'A chamada terminou',
  TranslationKeys.callBusyNoOperation: 'Chamada de vídeo em andamento, sem operações',
  TranslationKeys.recharge: 'Recarregar',

  // Gender
  TranslationKeys.genderMale: 'Masculino',
  TranslationKeys.genderFemale: 'Feminino',

  // Profile edit
  TranslationKeys.profileEditTitle: 'Editar perfil',
  TranslationKeys.profileNickname: 'Apelido',
  TranslationKeys.profileGender: 'Gênero',
  TranslationKeys.profileSignature: 'Assinatura',
  TranslationKeys.profileBirth: 'Aniversário',
  TranslationKeys.profileSave: 'Salvar',
  TranslationKeys.profileSaveSuccess: 'Salvo com sucesso',
  TranslationKeys.basicData: 'Informações básicas',
  TranslationKeys.profileUserId: 'ID do usuário',
  TranslationKeys.profileNationality: 'Nacionalidade',
  TranslationKeys.album: 'Álbum',
  TranslationKeys.albumSelectFromGallery: 'Selecionar da galeria',
  TranslationKeys.albumTakePhoto: 'Tirar foto',
  TranslationKeys.albumUploadFailed: 'Upload falhou, tente novamente',
  TranslationKeys.albumUploading: 'Enviando...',

  // Text edit page
  TranslationKeys.textEditSave: 'salvar',
  TranslationKeys.textEditNicknamePlaceholder: 'Digite seu apelido',
  TranslationKeys.textEditSignaturePlaceholder: 'Digite sua bio',

  // Call records page
  TranslationKeys.closeFriend: 'Amigo próximo',
  TranslationKeys.closeFriendEmptyTip: 'Ainda não há amigos próximos',
  TranslationKeys.callRecords: 'Histórico de chamadas',
  TranslationKeys.ingoingCall: 'Chamada recebida',
  TranslationKeys.outgoingCall: 'Chamada feita',
  TranslationKeys.callTabMessage: 'Mensagem',
  TranslationKeys.callTabCall: 'Chamada',
};

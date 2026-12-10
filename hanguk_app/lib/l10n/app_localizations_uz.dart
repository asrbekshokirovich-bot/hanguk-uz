// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get trainingTabTitle => 'Tayyorgarlik markazi';

  @override
  String get trainingTabSubtitle =>
      'Universitet arizalaringizni sun\'iy intellekt yordamida mashq qiling.';

  @override
  String get studyPlanCardTitle => 'Study Plan tuzish';

  @override
  String get studyPlanCardDesc =>
      'O\'qish maqsadlaringiz uchun ishonchli reja tuzing.';

  @override
  String get personalStatementCardTitle => 'Personal Statement';

  @override
  String get personalStatementCardDesc =>
      'Samarali va jozibali shaxsiy insho yozing.';

  @override
  String get interviewCardTitle => 'Suhbatga tayyorgarlik';

  @override
  String get interviewCardDesc =>
      'Sinov savollari bilan mashq qiling va o\'zingizga ishonchni mustahkamlang.';

  @override
  String get applyCta => 'Universitetga ariza topshirish';

  @override
  String get noApplicationsTitle => 'Hozircha arizalar yo\'q';

  @override
  String get noApplicationsBody =>
      'Avval maqsadli universitetni qo\'shing — insho yozish u yerdan boshlanadi.';

  @override
  String get startInterview => 'Suhbatni boshlash';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get endInterview => 'Suhbatni tugatish';

  @override
  String get endSession => 'Sessiyani tugatish';

  @override
  String get practiceAgain => 'Yana mashq qilish';

  @override
  String get connecting => 'Ulanmoqda...';

  @override
  String get greetWait => 'Ulanmoqda — intervyuer tez orada salomlashadi...';

  @override
  String get yourTurn => 'Javob berish navbatingiz';

  @override
  String get aiSpeaking => 'Intervyuer gapirmoqda...';

  @override
  String get wrappingUp => 'Suhbat yakunlanmoqda...';

  @override
  String get micRequired => 'Suhbat uchun mikrofon ruxsati kerak.';

  @override
  String get walkaroundLoadingTitle => 'Kampus sayri yuklanmoqda';

  @override
  String get walkaroundLoadingSubtitle =>
      'Kampus atrofidagi ko‘cha panoramasi yuklanmoqda.';

  @override
  String get walkaroundNoPanoTitle => 'Bu yerda ko‘cha panoramasi yo‘q';

  @override
  String get walkaroundNoPanoSubtitle =>
      'Bu kampus yaqinida sayr qilsa bo‘ladigan ko‘cha panoramasi yo‘q.';

  @override
  String get walkaroundBlockedTitle => 'Ko‘cha panoramasi mavjud emas';

  @override
  String get walkaroundBlockedSubtitle =>
      'Xarita provayderi bu so‘rovni blokladi. Boshqa tarmoq orqali qayta urinib ko‘ring.';

  @override
  String get walkaroundNetworkTitle => 'Xarita xizmatiga ulanib bo‘lmadi';

  @override
  String get walkaroundNetworkSubtitle =>
      'Internetni tekshirib, qayta urinib ko‘ring.';

  @override
  String get walkaroundInitErrorTitle =>
      'Ko‘cha panoramasini ishga tushirib bo‘lmadi';

  @override
  String get walkaroundInitErrorSubtitle =>
      'Sayrni boshlashda xatolik yuz berdi. Iltimos, qayta urinib ko‘ring.';

  @override
  String get virtualTourTitle => 'Virtual sayohat';

  @override
  String get virtualWalkaroundTitle => 'Virtual sayr';

  @override
  String get visitUniversityWebsite => 'Universitet veb-saytiga o\'tish';

  @override
  String universityTier(int tier) {
    return 'Daraja $tier';
  }

  @override
  String get universityVerified => 'Tasdiqlangan';

  @override
  String get universityNextEvent => 'Keyingi tadbir';

  @override
  String get navApplications => 'Arizalar';

  @override
  String get navMap => 'Xarita';

  @override
  String get navDocs => 'Hujjatlar';

  @override
  String get navTraining => 'Tayyorgarlik';

  @override
  String get applicationsTabTitle => 'Arizalarim';

  @override
  String get mapTabTitle => 'Universitetlar';

  @override
  String get documentsTabTitle => 'Hujjatlarim';

  @override
  String get documentUploadInfo =>
      'Asl hujjatlaringizning to‘g‘ri PDF yoki JPEG nusxalarini yuklang. Har bir fayl uchun eng ko‘pi 10MB.';

  @override
  String get documentsRequiredHeading => 'Kerakli hujjatlar';

  @override
  String get documentUploadFailed =>
      'Hujjatingizni yuklab bo‘lmadi. Iltimos, qayta urinib ko‘ring.';

  @override
  String get documentPreviewFailed =>
      'Hujjatni ochib bo‘lmadi. Iltimos, qayta urinib ko‘ring.';

  @override
  String get documentLoadError => 'Hujjatlaringizni yuklab bo‘lmadi.';

  @override
  String get commonRetry => 'Qayta urinish';

  @override
  String get onboardingSkip => 'O\'tkazib yuborish';

  @override
  String get onboardingNext => 'Keyingi';

  @override
  String get onboardingStart => 'Boshlash';

  @override
  String get onboardingStep1Title => 'Arizalaringizni kuzating';

  @override
  String get onboardingStep1Body =>
      'Har bir universitet arizasini hujjatlardan qarorgacha bitta joyda kuzating.';

  @override
  String get onboardingStep2Title =>
      'Universitetlarni o\'rganing va hujjat yuklang';

  @override
  String get onboardingStep2Body =>
      'Universitetlarni xaritada toping va har biri uchun kerakli hujjatlarni xavfsiz yuklang.';

  @override
  String get onboardingStep3Title => 'AI bilan suhbatga tayyorlaning';

  @override
  String get onboardingStep3Body =>
      'AI murabbiy bilan koreys universitetlari suhbatlarini mashq qiling va darhol fikr-mulohaza oling.';

  @override
  String get appsEmptyTitle => 'Hozircha arizalar yo\'q';

  @override
  String get appsEmptyBody =>
      'Universitetga ariza topshirganingizdan so\'ng arizalaringiz shu yerda ko\'rinadi.';

  @override
  String get appsLoadError => 'Arizalaringizni yuklab bo\'lmadi.';

  @override
  String get appsPendingHeading => 'Kutilayotgan arizalar';

  @override
  String get appsActiveHeading => 'Faol arizalar';

  @override
  String get searchHint => 'Qidirish...';

  @override
  String get clearSearch => 'Qidiruvni tozalash';

  @override
  String get filterAll => 'Hammasi';

  @override
  String get filterPartner => 'Hamkor';

  @override
  String get filterTop => 'Top';

  @override
  String get noUniversitiesMatch => 'Bu filtrga mos universitet yo\'q';

  @override
  String get clearFilters => 'Filtrlarni tozalash';

  @override
  String get universitiesLoadError => 'Universitetlarni yuklab bo\'lmadi';

  @override
  String get checkConnectionRetry =>
      'Internetni tekshirib, qayta urinib ko\'ring';

  @override
  String get switchToListView => 'Ro\'yxat ko\'rinishiga o\'tish';

  @override
  String get switchToMapView => 'Xarita ko\'rinishiga o\'tish';

  @override
  String get chatInputHint =>
      'Janubiy Koreya haqida xohlagan savolingizni bering...';

  @override
  String get accountTooltip => 'Hisob';

  @override
  String get ok => 'OK';

  @override
  String get loadingLabel => 'Yuklanmoqda...';

  @override
  String get accountBackTooltip => 'Orqaga';

  @override
  String get accountTitle => 'Hisob';

  @override
  String get accountSignedInAs => 'Tizimga kirgan hisob';

  @override
  String get accountUnknownAccount => '(noma\'lum hisob)';

  @override
  String get accountSessionLabel => 'Sessiya';

  @override
  String get accountSigningOut => 'Chiqilmoqda...';

  @override
  String get accountSignOut => 'Tizimdan chiqish';

  @override
  String get accountYourDataLabel => 'Sizning ma\'lumotlaringiz';

  @override
  String get accountYourDataBody =>
      'Hanguk saqlab turgan barcha hisob ma\'lumotlaringizning — profil, arizalar, o\'quv rejalari, qoralamalar, intervyu seanslari va izohlar — JSON nusxasini yuklab oling.';

  @override
  String get accountPreparingExport => 'Eksport tayyorlanmoqda...';

  @override
  String get accountDownloadMyData => 'Ma\'lumotlarimni yuklab olish';

  @override
  String get accountDangerZoneLabel => 'Xavfli zona';

  @override
  String get accountDangerZoneBody =>
      'Hisobni o\'chirish qaytarib bo\'lmaydigan amaldir. Profilingiz, arizalaringiz, o\'quv rejalaringiz, motivatsion xat qoralamalari, intervyu seanslari va yozuvlaringiz butunlay o\'chiriladi. Saqlangan hujjatlar 30 kun ichida, zaxira nusxalari esa 90 kun ichida muddati tugaydi.';

  @override
  String get accountDeleteAccount => 'Hisobni o\'chirish';

  @override
  String get accountPrivacyPolicy => 'Maxfiylik siyosati';

  @override
  String get accountTermsOfService => 'Foydalanish shartlari';

  @override
  String get accountDeleteErrorTitle => 'Hisob o\'chirilmadi';

  @override
  String accountDeleteErrorBody(Object error) {
    return 'Ma\'lumotlaringizni o\'chirishda xatolik yuz berdi:\n\n$error\n\nO\'chirishni yakunlay olishimiz uchun privacy@hanguk.uz manziliga email yuboring.';
  }

  @override
  String accountExportFailed(Object error) {
    return 'Eksport amalga oshmadi: $error';
  }

  @override
  String get accountDeleteDialogTitle => 'Hisobingizni o\'chirib tashlaysizmi?';

  @override
  String get accountDeleteDialogBody =>
      'Bu hisobingizni, arizalaringizni, o\'quv rejalaringizni, motivatsion xat qoralamalarini, intervyu seanslari va yozuvlarini butunlay o\'chirib tashlaydi.\n\nTasdiqlash uchun DELETE deb yozing.';

  @override
  String get accountDeleteDialogConfirm => 'Butunlay o\'chirish';

  @override
  String get accountDeleteProgress => 'Hisob o\'chirilmoqda...';

  @override
  String get loginStudentPortal => 'Talaba portali';

  @override
  String get loginAccessCodeHelp =>
      'Konsultantingiz yoki universitet vakili bergan 8 belgili kodni kiriting.';

  @override
  String get loginAccessCodeButton => 'Kirish kodi orqali kirish';

  @override
  String get loginSwitchToPhone => '← Telefon raqami orqali kirmoqchiman';

  @override
  String get loginComingSoonTitle => 'Tez orada';

  @override
  String get loginComingSoonBody =>
      'Tizimlarimiz yangilanayotgani sababli ommaviy ro\'yxatdan o\'tish va telefon orqali kirish vaqtincha to\'xtatildi.\n\nTalabalar: hozircha sehrli kirish kodingiz bilan tizimga kiring.';

  @override
  String get loginSwitchToMagicCode => 'Sehrli kod orqali kirishga o\'tish';

  @override
  String get loginErrorInvalidPhone =>
      'Iltimos, to\'g\'ri telefon raqamini kiriting (masalan, +12345678).';

  @override
  String get loginErrorPasswordTooShort =>
      'Parol kamida 6 ta belgidan iborat bo\'lishi kerak.';

  @override
  String get loginErrorInvalidCredentials =>
      'Telefon raqami yoki parol noto\'g\'ri.';

  @override
  String get loginErrorInvalidAccessCode =>
      'Iltimos, to\'g\'ri kirish kodini kiriting (kamida 6 belgi).';

  @override
  String get signUpErrorNameRequired => 'To\'liq ismni kiritish shart.';

  @override
  String get signUpErrorPhoneRequired =>
      'To\'g\'ri telefon raqami kerak (masalan, +12345678).';

  @override
  String get signUpErrorPasswordMismatch => 'Parollar mos kelmadi.';

  @override
  String get signUpSuccess => 'Hisob yaratildi! Iltimos, tizimga kiring.';

  @override
  String get notifSettingsTitle => 'Bildirishnoma sozlamalari';

  @override
  String get notifSettingsEmptyTitle => 'Hali kuzatilayotgan universitet yo\'q';

  @override
  String get notifSettingsEmptyBody =>
      'Universitet sahifasida \"Bu muassasani kuzatish\"ni bosib obuna bo\'ling. Kamida bitta kuzatuv qo\'shilgach, bildirishnoma sozlamalari shu yerda paydo bo\'ladi.';

  @override
  String get notifSettingsCalendar => 'Taqvim o\'zgarishlari';

  @override
  String get notifSettingsCalendarDesc => 'Muddat sanalari o\'zgarsa';

  @override
  String get notifSettingsCorrection => 'Tuzatish e\'lonlari';

  @override
  String get notifSettingsCorrectionDesc =>
      '정정공고 e\'lon qilindi — eng yuqori ustuvorlik';

  @override
  String get notifSettingsRequirement => 'Talab o\'zgarishlari';

  @override
  String get notifSettingsRequirementDesc =>
      'TOPIK / GPA / til imtihoni qoidalari o\'zgarsa';

  @override
  String get notifSettingsScholarship => 'Stipendiya yangiliklari';

  @override
  String get notifSettingsScholarshipDesc =>
      'Standart bo\'yicha o\'chirilgan — ko\'p bildirishnoma keladi';

  @override
  String notifSettingsLoadError(Object error) {
    return 'Xato: $error';
  }

  @override
  String notifSettingsPushLanguage(String lang) {
    return 'Push bildirishnoma tili: $lang';
  }

  @override
  String notifSettingsUpdateError(Object error) {
    return 'Sozlamani yangilab bo\'lmadi: $error';
  }

  @override
  String get interviewDialogStepUniversity =>
      '1. Maqsadli universitetni tanlang';

  @override
  String get interviewDialogStepTrack => '2. Suhbat tilini tanlang';

  @override
  String get interviewDialogStepPersona => '3. Suhbatdosh tipi';

  @override
  String get interviewNoAppsBody =>
      'Avval maqsadli universitetni qo\'shing — suhbat mashqi o\'sha maktabga moslab boriladi.';

  @override
  String get trackKorean => 'Koreyscha';

  @override
  String get trackEnglish => 'Inglizcha';

  @override
  String get personaFriendly => 'Do\'stona qabul xodimi';

  @override
  String get personaStrict => 'Qattiqqo\'l professor';

  @override
  String get personaImpatient => 'Sabri yo\'q viza xodimi';

  @override
  String get personaFriendlyCaps => 'Do\'stona qabul xodimi';

  @override
  String get personaStrictCaps => 'Qattiqqo\'l professor';

  @override
  String get personaImpatientCaps => 'Sabri yo\'q viza xodimi';

  @override
  String get micBlockedInSettings => 'Mikrofon tizim sozlamalarida bloklangan.';

  @override
  String get openSettings => 'Sozlamalarni ochish';

  @override
  String genericError(Object error) {
    return 'Xato: $error';
  }

  @override
  String errorLoadingApplications(Object error) {
    return 'Arizalarni yuklab bo\'lmadi: $error';
  }

  @override
  String get noAppsInlineHint =>
      'Hozircha arizalar yo\'q — Arizalar tabidan qo\'shing.';

  @override
  String get aiStatusWaiting => 'Kiritishni kutmoqda...';

  @override
  String get aiStatusCoolingDown => 'AI dam olmoqda…';

  @override
  String get aiStatusAnalyzing => 'AI tahlil qilmoqda...';

  @override
  String get aiStatusReady => 'Tayyor';

  @override
  String get aiStatusPredicting => 'AI taklif bermoqda...';

  @override
  String get aiStatusSupervisionActive => 'AI nazorati faol';

  @override
  String get aiStatusSpellCheckUnavailable => 'Qurilma lug\'ati mavjud emas';

  @override
  String get workspaceTitle => 'Ish maydoni';

  @override
  String get workspaceAnalyzeButton => 'Tahlil';

  @override
  String get aiSupervisionWarningsTitle => 'AI nazorat ogohlantirishlari:';

  @override
  String grammarReplaceWith(String original, String suggestion) {
    return '\"$original\" o\'rniga \"$suggestion\" yozing';
  }

  @override
  String draftingHint(String documentTitle) {
    return '$documentTitle matnini shu yerga yozing...';
  }

  @override
  String get ghostSuggestionSemantics => 'AI taklifi — qo\'yish uchun bosing';

  @override
  String get ghostAccept => 'Qabul qilish';

  @override
  String get ghostDismiss => 'Taklifni yopish';

  @override
  String get pastDraftsTooltip => 'Avvalgi qoralamalar';

  @override
  String get sessionSettingsTooltip => 'Sessiya sozlamalari';

  @override
  String get switchTrackEnglish => 'Til → Inglizcha';

  @override
  String get switchTrackKorean => 'Til → Koreyscha';

  @override
  String get createNewSession => 'Yangi sessiya yaratish';

  @override
  String get yourSavedDrafts => 'Saqlangan qoralamalar';

  @override
  String get noPreviousDrafts => 'Avvalgi qoralamalar topilmadi.';

  @override
  String get generalDraftLabel => 'Umumiy';

  @override
  String get studyPlanDocumentName => 'Study Plan';

  @override
  String get personalStatementDocumentName => 'Personal Statement';

  @override
  String savedDraftItemTitle(String universityName, String documentName) {
    return '$universityName $documentName';
  }

  @override
  String sessionStatusLabel(String status) {
    return 'Holat: $status';
  }

  @override
  String get deleteSessionTitle => 'Sessiyani o\'chirish';

  @override
  String get deleteSessionBody =>
      'Ushbu sessiyani o\'chirib tashlamoqchimisiz? Bu amalni qaytarib bo\'lmaydi.';

  @override
  String get deleteLabel => 'O\'chirish';

  @override
  String get stepperLabelGuide => 'Qo\'llanma';

  @override
  String get stepperLabelExample => 'Namuna';

  @override
  String get stepperLabelDraft => 'Qoralama';

  @override
  String get stepperLabelFeedback => 'Izoh';

  @override
  String get readExamplesButton => 'Namunalarni ko\'rish';

  @override
  String get targetUniversityLabel => 'Maqsadli universitet';

  @override
  String get startDraftingButton => 'Yozishni boshlash';

  @override
  String get newStudyPlanDialogTitle => 'Yangi Study Plan';

  @override
  String get newPersonalStatementDialogTitle => 'Yangi Personal Statement';

  @override
  String get selectTargetUniversityStep => '1. Maqsadli universitetni tanlang';

  @override
  String get selectLanguageTrackStep => '2. Yozish tilini tanlang';

  @override
  String get createSession => 'Sessiya yaratish';

  @override
  String get aiExampleEmbassyTitle => 'Elchixona uchun namuna';

  @override
  String aiExampleUniversityTitle(String universityName) {
    return '$universityName uchun namuna';
  }

  @override
  String get aiExampleEmbassyLabel => 'Koreya Respublikasi Elchixonasi (Viza)';

  @override
  String get aiExampleWritingPlaceholder => 'AI namuna yozmoqda...';

  @override
  String get copyButton => 'Nusxa olish';

  @override
  String get copiedSnackbar => 'Matn nusxalandi!';

  @override
  String get analysisFeedbackTitle => 'Tahlil va izohlar';

  @override
  String get noAnalysisYet => 'Hozircha tahlil yaratilmagan.';

  @override
  String get analysisErrorPlanRequired =>
      'Tahlil Premium va No Risk tariflariga kiradi. Sizning hozirgi tarifingizda bu yo\'q.';

  @override
  String get analysisErrorRateLimited =>
      'Juda ko\'p tahlil so\'raldi. Bir daqiqa kutib, qayta urinib ko\'ring.';

  @override
  String get analysisErrorServiceDown =>
      'Tahlil xizmati vaqtincha ishlamayapti. Qoralamangiz saqlangan — birozdan keyin urinib ko\'ring.';

  @override
  String get analysisErrorFailed =>
      'Tahlilni yakunlab bo\'lmadi. Qoralamangiz saqlangan — internetni tekshirib, qayta urinib ko\'ring.';

  @override
  String get analysisRetryButton => 'Qayta urinish';

  @override
  String get aiReviewedDraft => 'AI qoralamani ko\'rib chiqdi.';

  @override
  String get returnToDrafting => 'Qoralamaga qaytish';

  @override
  String get studyPlanHistoryTitle => 'Study Plan tarixi';

  @override
  String get personalStatementHistoryTitle => 'Personal Statement tarixi';

  @override
  String get draftingHistoryTitle => 'Qoralamalar tarixi';

  @override
  String get noPastDraftsYet => 'Hali saqlangan qoralamalar yo\'q';

  @override
  String get noPastDraftsBody =>
      'Yangi sessiya boshlang — qoralamalaringiz oxirgi tahrir tartibida shu yerda paydo bo\'ladi.';

  @override
  String get noTargetUniversity => 'Maqsadli universitet yo\'q';

  @override
  String sessionStepLabel(int step) {
    return 'Bosqich $step';
  }

  @override
  String get metricWords => 'So\'zlar';

  @override
  String get metricCharacters => 'Belgilar';

  @override
  String get saveStatusUnsaved => 'Saqlanmagan';

  @override
  String get saveStatusSaving => 'Saqlanmoqda...';

  @override
  String get saveStatusSaved => 'Saqlandi';

  @override
  String get saveStatusError => 'Saqlash xatosi';

  @override
  String get interviewPracticeTitle => 'Suhbat mashqi';

  @override
  String get interviewSettingUp => 'Suhbat tayyorlanmoqda...';

  @override
  String get interviewSetupTitle => 'AI suhbat sozlamalari';

  @override
  String get interviewSetupSubtitle =>
      'Suhbatni boshlashdan oldin AI suhbatdosh sozlamalarini moslang.';

  @override
  String get interviewTypeLabel => 'Suhbat turi';

  @override
  String get interviewTypeGeneral => 'Umumiy tanishtiruv';

  @override
  String get interviewTypeUniversitySpecific => 'Universitetga moslangan';

  @override
  String get interviewTypeVisa => 'Viza / Elchixona suhbati';

  @override
  String get targetUniversityFieldLabel => 'Maqsadli universitet';

  @override
  String get languageLabel => 'Til';

  @override
  String get interviewerPersonaLabel => 'Suhbatdosh tipi';

  @override
  String get focusTopicLabel => 'Mavzu (ixtiyoriy)';

  @override
  String get focusTopicHint =>
      'masalan, Kompyuter ilmlari mutaxassisligi haqida...';

  @override
  String get timedModeTitle => 'Vaqt cheklovi';

  @override
  String get timedModeSubtitle => 'Qattiq 5 daqiqalik cheklov';

  @override
  String get startPracticeButton => 'Mashqni boshlash';

  @override
  String get pickUniversityFirstHint =>
      'Yuqoridan maqsadli universitetni tanlang.';

  @override
  String get coachingFiller => 'Qo\'shimcha so\'zlardan voz keching!';

  @override
  String get lifelineHintsTitle => '💡 Yordam maslahatlari:';

  @override
  String get speakerAi => 'AI';

  @override
  String get speakerYou => 'Siz';

  @override
  String connectionInterrupted(String detail) {
    return 'Aloqa uzildi: $detail';
  }

  @override
  String get interviewAnalyticsTitle => 'Suhbat tahlili';

  @override
  String get analyzingTranscript => 'AI transkripsiyani tahlil qilmoqda...';

  @override
  String get noFeedbackAvailable => 'Izoh topilmadi.';

  @override
  String get overallScoreLabel => 'Umumiy ball';

  @override
  String get metricCommunication => 'Muloqot';

  @override
  String get metricConfidence => 'Ishonchlilik';

  @override
  String get metricContent => 'Mazmun';

  @override
  String get metricLanguage => 'Til';

  @override
  String get detailedFeedbackTitle => 'Batafsil izoh';

  @override
  String get detailedFeedbackFallback => 'Yaxshi natija.';

  @override
  String get strengthsLabel => 'Kuchli tomonlar';

  @override
  String get areasToImproveLabel => 'Yaxshilash kerak';

  @override
  String get startAnotherInterview => 'Yangi suhbatni boshlash';

  @override
  String get sessionRecording => 'Sessiya yozuvi';

  @override
  String get audioRecordingNotFound => 'Audio yozuv topilmadi.';

  @override
  String get interviewHistoryTitle => 'Suhbatlar tarixi';

  @override
  String get noPastInterviews => 'O\'tgan suhbatlar topilmadi.';

  @override
  String get unknownTarget => 'Noma\'lum maqsad';

  @override
  String get unknownUniversity => 'Noma\'lum universitet';

  @override
  String get abandonedSessionNote =>
      'Bu sessiya izohsiz tugatilgan — qayta tinglash mavjud emas.';

  @override
  String get activeSessionNote =>
      'Bu sessiya hali faol. Tugatib izohni ko\'ring.';

  @override
  String get deleteSessionTooltip => 'Sessiyani o\'chirish';

  @override
  String get deleteInterviewDialogTitle =>
      'Bu sessiyani o\'chirib tashlaysizmi?';

  @override
  String get deleteInterviewDialogBody =>
      'Izoh va yozuv havolasi butunlay o\'chiriladi.';

  @override
  String deleteFailed(Object error) {
    return 'O\'chirish amalga oshmadi: $error';
  }

  @override
  String get a11yTooltipAskAi => 'Hanguk AI dan so\'rash';

  @override
  String get a11yTooltipClearChat => 'Chat tarixini tozalash';

  @override
  String get a11yTooltipSendMessage => 'Xabar yuborish';

  @override
  String get a11yTooltipClose => 'Yopish';

  @override
  String get a11yTooltipPreviewDocument => 'Hujjatni ko\'rib chiqish';

  @override
  String get a11yTooltipDeleteDocument => 'Hujjatni o\'chirish';

  @override
  String get a11yTooltipInterviewHistory => 'Suhbat tarixi';

  @override
  String get a11yTooltipCloseSession => 'Sessiyani yopish';

  @override
  String get a11yTooltipDeleteSession => 'Sessiyani o\'chirish';

  @override
  String get a11yTooltipBack => 'Orqaga';

  @override
  String get a11yTooltipPlayRecording => 'Yozuvni ijro etish';

  @override
  String get a11yTooltipPauseRecording => 'Yozuvni to\'xtatish';

  @override
  String get trackMismatchWarning =>
      'Qoralamangiz tili siz tanlagan yo\'nalishga mos kelmayapti. Iltimos, tanlangan tilda qayta yozing.';

  @override
  String get interviewStartError =>
      'Suhbatni boshlab bo\'lmadi. Internet aloqasini tekshirib, qayta urinib ko\'ring.';

  @override
  String get perAnswerReviewTitle => 'Har bir javob tahlili';

  @override
  String get betterAnswerLabel => 'KUCHLIROQ JAVOB';

  @override
  String get navHome => 'Bosh sahifa';

  @override
  String get navMenu => 'Menyu';

  @override
  String get greetingMorning => 'Xayrli tong';

  @override
  String get greetingAfternoon => 'Xayrli kun';

  @override
  String get greetingEvening => 'Xayrli kech';

  @override
  String get welcomeHeadline => 'Xush kelibsiz';

  @override
  String get welcomeSubtitle =>
      'Janubiy Koreya universitetiga yo\'lingiz shu yerdan boshlanadi.';

  @override
  String get welcomeMagicCodeCta => 'Menda sehrli kod bor';

  @override
  String get welcomeExploreCta => 'Universitetlarni ko‘rish';

  @override
  String get magicCodeTitle => 'Sehrli kod';

  @override
  String get homeJourneyEyebrow => 'Sizning yo\'lingiz';

  @override
  String get homeContinueJourney => 'Yo\'lni davom ettirish';

  @override
  String get homeViewAll => 'Barchasini ko\'rish';

  @override
  String documentsCollected(int collected, int total) {
    return '$total tadan $collected tasi yig\'ildi';
  }

  @override
  String get documentActionUpload => 'Yuklash';

  @override
  String get documentStatusApproved => 'Tasdiqlangan';

  @override
  String get documentStatusPendingReview => 'Tekshiruvda';

  @override
  String get statusDocs => 'Hujjatlar';

  @override
  String get statusSubmitted => 'Yuborilgan';

  @override
  String get statusInReview => 'Ko‘rib chiqilmoqda';

  @override
  String get statusWaiting => 'Kutilmoqda';

  @override
  String get statusRejected => 'Rad etilgan';

  @override
  String get journeyStageDocumentPrep => 'Hujjatlarni tayyorlash';

  @override
  String get journeyStageOnlineApplication => 'Onlayn ariza';

  @override
  String get journeyStageOfflineApplication => 'Oflayn ariza';

  @override
  String get journeyStageInterview => 'Suhbat';

  @override
  String get journeyStageWaitingInvoice => 'Hisob-fakturani kutish';

  @override
  String get journeyStageTuitionPayment => 'Kontrakt to\'lovi';

  @override
  String get journeyStageWaitingAdmission => 'Qabul xatini kutish';

  @override
  String get journeyStageVisaPreparation => 'Vizaga tayyorgarlik';

  @override
  String get journeyStageWaitingVisa => 'Viza berilishini kutish';

  @override
  String mapUniversitiesMapped(int count) {
    return '$count ta universitet xaritada';
  }

  @override
  String get updateAvailableTitle => 'Yangilanish mavjud';

  @override
  String updateVersionReady(String version) {
    return '$version versiyasi o\'rnatishga tayyor.';
  }

  @override
  String updateSizeMb(String size) {
    return 'Hajmi: $size MB';
  }

  @override
  String get updateSigningKeyWarning =>
      'Bu yangilanish ilovaning imzo kalitini o\'zgartiradi. O\'rnatilgandan so\'ng sehrli kod bilan qayta kirishingiz kerak bo\'ladi.';

  @override
  String get updateNow => 'Hozir yangilash';

  @override
  String get updateLater => 'Keyinroq';

  @override
  String get updateDownloadingTitle => 'Yangilanish yuklab olinmoqda';

  @override
  String updateDownloadProgress(String downloaded, String total) {
    return '$downloaded MB / $total MB';
  }

  @override
  String get updateInstallingLabel => 'Tekshirilmoqda va o\'rnatilmoqda…';

  @override
  String get updateFailedTitle => 'Yangilanish amalga oshmadi';

  @override
  String get updateErrorNetwork =>
      'Yangilanishni yuklab bo\'lmadi. Internet aloqangizni tekshirib, qayta urinib ko\'ring.';

  @override
  String get updateErrorHashMismatch =>
      'Yuklab olingan fayl yaxlitlik tekshiruvidan o\'tmadi. Qayta urinib ko\'ring — muammo takrorlansa, maslahatchingizga murojaat qiling.';

  @override
  String get updateErrorInstallDenied =>
      'O\'rnatishni qurilmangiz blokladi. Telefon sozlamalarida Hanguk uchun \"Noma\'lum ilovalarni o\'rnatish\" ruxsatini bering, so\'ng qayta urinib ko\'ring.';

  @override
  String get updateErrorStorage =>
      'Yangilanishni yuklab olish uchun xotirada joy yetarli emas. Joy bo\'shatib, qayta urinib ko\'ring.';

  @override
  String get updateErrorUnsupportedPlatform =>
      'Bu platformada yangilanishlar hozircha mavjud emas.';

  @override
  String get updateErrorUnknown =>
      'Yangilanish amalga oshmadi. Qayta urinib ko\'ring yoki maslahatchingizga murojaat qiling.';

  @override
  String get guestModeEyebrow => 'Mehmon rejimi';

  @override
  String get guestJoinCta => 'Hangukka qo‘shilish';

  @override
  String get guestExploreTitle => 'Universitetingizni toping';

  @override
  String guestUniversitiesCount(int count) {
    return '$count ta universitet';
  }

  @override
  String get guestNavExplore => 'Kashf etish';

  @override
  String get guestNavCompare => 'Taqqoslash';

  @override
  String guestCompareCount(int count) {
    return 'Taqqoslash $count/2';
  }

  @override
  String get guestCompareEmptySlot => 'Kashf etishdan qo‘shing';

  @override
  String get guestCompareApplyCta => 'Hanguk bilan topshirish';

  @override
  String get guestCompareReassurance =>
      'Magic kod oling — jamoamiz hujjatlardan vizagacha butun jarayonda yo‘l ko‘rsatadi.';

  @override
  String get guestRowCity => 'Shahar';

  @override
  String get guestRowTier => 'Daraja';

  @override
  String get guestRowIeqas => 'IEQAS holati';

  @override
  String get ieqasOutstanding => 'IEQAS a\'lo';

  @override
  String get ieqasAccredited => 'IEQAS akkreditatsiya';

  @override
  String get guestRowPartner => 'Hanguk hamkori';

  @override
  String get guestRowNextEvent => 'Keyingi sana';

  @override
  String get guestRowWebsite => 'Veb-sayt';

  @override
  String get guestRowTuition => 'Kontrakt narxi';

  @override
  String get guestRowApplication => 'Ariza topshirish';

  @override
  String get guestRowDocDeadline => 'Hujjat muddati';

  @override
  String get guestRowTopik => 'TOPIK';

  @override
  String get guestRowEnglish => 'Ingliz tili';

  @override
  String get guestRowInterview => 'Suhbat';

  @override
  String get guestRowDocuments => 'Kerakli hujjatlar';

  @override
  String guestTuitionYearNote(int year) {
    return '$year yil ma’lumoti';
  }

  @override
  String guestDocumentsCount(int count) {
    return '$count xil';
  }

  @override
  String get guestApostilleShort => 'apostil kerak';

  @override
  String get guestValueYes => 'Ha';

  @override
  String get guestValueNo => 'Yo‘q';

  @override
  String get roomTabStatus => 'Holat';

  @override
  String get roomTabDiscussion => 'Muhokama';

  @override
  String get roomTabNews => 'Yangiliklar';

  @override
  String get roomTabCalendar => 'Taqvim';

  @override
  String get roomApplicationProgress => 'Ariza jarayoni';

  @override
  String get roomChatEmpty => 'Hozircha xabarlar yo‘q. Suhbatni boshlang!';

  @override
  String get roomChatHint => 'Xonaga xabar yozing...';

  @override
  String get roomChatSenderFallback => 'Foydalanuvchi';

  @override
  String get roomNewsEmpty => 'Faol e‘lonlar yo‘q.';

  @override
  String get roomEventsEmpty => 'Bu sanada tadbirlar yo‘q.';

  @override
  String get uniDbPhaseBadge => 'Universitet bazasi · 0-bosqich tayyorlandi';

  @override
  String get uniDbRecentChangesTitle =>
      'Kuzatilayotgan universitetlaringizdagi yangiliklar';

  @override
  String get timeJustNow => 'hozirgina';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes daqiqa oldin';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours soat oldin';
  }

  @override
  String timeDaysAgo(int days) {
    return '$days kun oldin';
  }

  @override
  String get uniDbVerifiedDeadlinesTitle => 'Tasdiqlangan yaqin muddatlar';

  @override
  String get deadlineClosed => 'Yopilgan';

  @override
  String deadlineInDays(int days) {
    return '$days kundan keyin';
  }

  @override
  String deadlineInHours(int hours) {
    return '$hours soatdan keyin';
  }

  @override
  String deadlineInMinutes(int minutes) {
    return '$minutes daqiqadan keyin';
  }

  @override
  String get eventApplyOpen => 'Ariza qabuli boshlanadi';

  @override
  String get eventApplyClose => 'Ariza qabuli tugaydi';

  @override
  String get eventDocumentsDue => 'Hujjat topshirish muddati';

  @override
  String get eventFirstStageResults => '1-bosqich natijalari';

  @override
  String get eventInterviewLabel => 'Suhbat';

  @override
  String get eventPracticalExam => 'Amaliy imtihon';

  @override
  String get eventFinalResults => 'Yakuniy natijalar';

  @override
  String get eventAdditionalAdmit => 'Qo\'shimcha qabul';

  @override
  String get eventRegistrationOpen => 'Ro\'yxatdan o\'tish boshlanadi';

  @override
  String get eventRegistrationClose => 'Ro\'yxatdan o\'tish tugaydi';

  @override
  String get cycleForeign => 'Chet ellik abituriyentlar';

  @override
  String get cycleOverseasKoreanFull => 'Chet eldagi koreyslar (to\'liq)';

  @override
  String get cycleOverseasKoreanPartial => 'Chet eldagi koreyslar (qisman)';

  @override
  String get cycleSusi => 'Susi';

  @override
  String get cycleJeongsi => 'Jeongsi';

  @override
  String get cycleTransfer => 'O\'qishni ko\'chirish';

  @override
  String get cycleGradGeneral => 'Magistratura';

  @override
  String get cycleGradForeign => 'Magistratura (chet ellik)';

  @override
  String get uniSpecificHeader => 'Universitetga mos suhbat';

  @override
  String get uniSpecificPickPrompt =>
      'Suhbat savollari tanlangan universitetning qabul yo\'nalishi, talablari va asosiy muddatlariga moslashishi uchun yuqoridan universitet tanlang.';

  @override
  String uniSpecificLoadError(Object error) {
    return 'Qabul ma\'lumotlarini yuklab bo\'lmadi: $error\nUmumiy suhbatni baribir o\'tkazishingiz mumkin.';
  }

  @override
  String get uniSpecificNoData =>
      'Bu universitet uchun tasdiqlangan qabul ma\'lumotlari hali yo\'q. 모집요강 hujjati qo\'shilgunga qadar suhbat umumiy savollar bilan o\'tadi.';

  @override
  String get uniSpecificFallbackButton => 'Umumiy suhbatni sinab ko\'ring';

  @override
  String uniSpecificTrackLabel(String category) {
    return 'Yo\'nalish: $category';
  }

  @override
  String get uniSpecificSeedNote =>
      'Suhbat savollari ushbu qabul ma\'lumotlariga asoslanadi.';

  @override
  String get uniSpecificRecruitmentUnitFallback => 'Qabul yo\'nalishi';

  @override
  String get uniDbInstitutionTitle => 'Universitet';

  @override
  String get uniDbNotFoundTitle => 'Universitet topilmadi';

  @override
  String get uniDbNotFoundBody =>
      'Bu universitet hali katalogimizda yo\'q. Keyinroq qayta tekshirib ko\'ring.';

  @override
  String get uniDbUpcomingDeadlines => 'Yaqinlashayotgan muddatlar';

  @override
  String get uniDbNoDeadlines => 'Hozircha e\'lon qilingan muddatlar yo\'q.';

  @override
  String get uniDbTuitionHeading => 'Kontrakt to\'lovi';

  @override
  String get uniDbTuitionEmpty =>
      'Kontrakt to\'lovi ma\'lumotlari hali mavjud emas.';

  @override
  String get uniDbRequirementsHeading => 'Talablar';

  @override
  String get uniDbRequirementsEmpty => 'Qabul talablari hali mavjud emas.';

  @override
  String get uniDbScholarshipsHeading => 'Stipendiyalar';

  @override
  String get uniDbScholarshipsEmpty =>
      'Bu universitet uchun hali stipendiyalar ko\'rsatilmagan.';

  @override
  String get uniDbDocumentChecklistHeading => 'Hujjatlar ro\'yxati';

  @override
  String get uniDbDocumentsEmpty => 'Hujjatlar ro\'yxati hali mavjud emas.';

  @override
  String get uniDbTrackTitle => 'Bu universitetni kuzatish';

  @override
  String get uniDbTrackOnDesc =>
      'Muddatlar bosh sahifadagi bannerda ko\'rinadi va o\'zgarishlar haqida push-bildirishnoma olasiz.';

  @override
  String get uniDbTrackOffDesc =>
      'Muddatlar, tuzatish e\'lonlari va talablar o\'zgarishini kuzatish uchun yoqing.';

  @override
  String uniDbTrackError(Object error) {
    return 'Kuzatuvni yangilab bo\'lmadi: $error';
  }

  @override
  String get uniDbOpenGuidePdf => 'Qabul yo\'riqnomasi PDF-ini ochish';

  @override
  String get uniDbNoGuidePdf => 'Qabul yo\'riqnomasi PDF hali mavjud emas.';

  @override
  String get uniDbPdfNoApp =>
      'PDF-ni ochib bo\'lmadi — uni ochadigan ilova topilmadi.';

  @override
  String uniDbPdfError(Object error) {
    return 'PDF-ni ochib bo\'lmadi: $error';
  }

  @override
  String uniDbAcademicYear(int year) {
    return '$year o\'quv yili';
  }

  @override
  String uniDbSemesterLabel(int number) {
    return '$number-semestr';
  }

  @override
  String get uniDbFirstSemester => 'birinchi semestr';

  @override
  String uniDbAdmissionFee(String amount) {
    return '+ $amount qabul to\'lovi';
  }

  @override
  String uniDbGpaChip(String pct) {
    return 'GPA ≥ $pct%';
  }

  @override
  String get uniDbTopikTierTable => 'TOPIK darajalar jadvali';

  @override
  String uniDbDocumentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta hujjat',
      one: '1 ta hujjat',
    );
    return '$_temp0';
  }

  @override
  String get uniDbApostilleRequired => 'Apostil talab qilinadi';

  @override
  String uniDbLastVerified(String date) {
    return 'Oxirgi tekshiruv: $date';
  }

  @override
  String get eventOrientation => 'Tanishtiruv kuni';

  @override
  String get eventSemesterStart => 'Semestr boshlanadi';

  @override
  String get facultyHumanities => 'Gumanitar fanlar';

  @override
  String get facultySocialScience => 'Ijtimoiy fanlar';

  @override
  String get facultyNaturalScience => 'Tabiiy fanlar';

  @override
  String get facultyEngineering => 'Muhandislik';

  @override
  String get facultyMedical => 'Tibbiyot / Farmatsiya';

  @override
  String get facultyArts => 'San\'at';

  @override
  String get facultyPhysicalEducation => 'Jismoniy tarbiya';

  @override
  String get uniDbCompareTitle => 'Taqqoslash';

  @override
  String get uniDbCompareEmptyTitle => 'Universitetlarni taqqoslash';

  @override
  String get uniDbCompareEmptyBody =>
      'Kamida ikkita universitetni kuzatuvga qo\'shing, so\'ng taqqoslash uchun shu yerga qayting.';

  @override
  String get uniDbCompareNeedSecond =>
      'Taqqoslash uchun ikkinchi universitet kerak.';

  @override
  String uniDbCompareSelected(String name) {
    return 'Hozir tanlangan: $name';
  }

  @override
  String get uniDbColEnglishName => 'Inglizcha nomi';

  @override
  String get uniDbColUzbekName => 'O\'zbekcha nomi';

  @override
  String get uniDbColLastVerified => 'Oxirgi tekshiruv';

  @override
  String get uniDbTrackerTitle => 'Arizalar kuzatuvi';

  @override
  String get uniDbTrackerEmptyTitle =>
      'Hali kuzatilayotgan universitetlar yo\'q';

  @override
  String get uniDbTrackerEmptyBody =>
      'Universitet sahifasida uni kuzatuvga qo\'shing — muddatlari shu yerda ko\'rinadi.';

  @override
  String get uniDbLoadFailed => 'Universitetlar ro\'yxatini yuklab bo\'lmadi.';

  @override
  String get loginSubmitButton => 'Tizimga kirish';

  @override
  String get welcomeGuestCaption =>
      'Ko\'rish va solishtirish uchun kod shart emas.';

  @override
  String get welcomeClientsDivider => 'Hanguk mijozlari';

  @override
  String get loginNoCodePrompt => 'Kod yo\'qmi?';

  @override
  String get loginAskConsultant => 'Konsultantingizdan so\'rang';

  @override
  String get homeNotifications => 'Bildirishnomalar';

  @override
  String get notifApplicationUpdates => 'Ariza yangiliklari';

  @override
  String get notifToUpload => 'Yuklash kerak';

  @override
  String get notifAllCaughtUp => 'Hammasi bajarilgan';

  @override
  String get notifAllCaughtUpBody =>
      'Hujjatlar va arizalaringiz haqidagi eslatmalar shu yerda chiqadi.';

  @override
  String get guestContactEyebrow => 'Hanguk Consulting';

  @override
  String get guestContactTitle => 'Biz bilan bog\'laning';

  @override
  String get guestContactSubtitle =>
      'Qulay kanalni tanlang — hammasida javob beramiz.';

  @override
  String get guestContactTelegramChannel => 'Telegram kanal';

  @override
  String get guestContactTelegramChannelHint =>
      'Yangiliklar, muddatlar va qabullar';

  @override
  String get guestContactTelegramDirect => 'Telegramda yozish';

  @override
  String get guestContactTelegramDirectHint =>
      'Maslahatchiga to\'g\'ridan-to\'g\'ri savol bering';

  @override
  String get guestContactInstagram => 'Instagram';

  @override
  String get guestContactInstagramHint =>
      'Talabalar, kampuslar, kundalik hayot';

  @override
  String get guestContactCall => 'Qo\'ng\'iroq qilish';

  @override
  String get guestContactJoinHint => 'Sehrli kodingiz bormi?';

  @override
  String get guestContactLaunchFailed => 'Bu havolani ochib bo\'lmadi.';

  @override
  String get guestContactCta => 'Bog\'lanish';

  @override
  String get aiReportAction => 'Shikoyat';

  @override
  String get aiReportTitle => 'Ushbu javob ustidan shikoyat';

  @override
  String get aiReportBody =>
      'Ushbu AI javobida nima noto‘g‘ri ekanini yozing. Jamoamiz har bir shikoyatni ko‘rib chiqadi.';

  @override
  String get aiReportReasonHint => 'Nimasi noto‘g‘ri? (ixtiyoriy)';

  @override
  String get aiReportSubmit => 'Shikoyatni yuborish';

  @override
  String get aiReportThanks => 'Rahmat. Jamoamiz ushbu javobni ko‘rib chiqadi.';

  @override
  String get aiReportFailed =>
      'Shikoyatni yuborib bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get catalogSearchHint => 'Nom, shahar yoki yo\'nalish yozing';

  @override
  String get catalogListTitle => 'Universitetlar';

  @override
  String catalogCityUniversities(String city) {
    return '$city universitetlari';
  }

  @override
  String get catalogEmptyTitle => 'Universitet topilmadi';

  @override
  String get catalogEmptyBody => 'Boshqa shahar yoki filtrni tanlab ko\'ring.';

  @override
  String get catalogTypeState => 'Davlat universiteti';

  @override
  String get catalogTypePrivate => 'Xususiy universitet';

  @override
  String get catalogTypeSpecialized => 'Ixtisoslashgan oliygoh';

  @override
  String get catalogTypeStateShort => 'Davlat';

  @override
  String get catalogTypePrivateShort => 'Xususiy';

  @override
  String get catalogTypeSpecializedShort => 'Ixtisoslashgan';

  @override
  String get catalogFilterTitle => 'Filtr';

  @override
  String get catalogFilterClear => 'Tozalash';

  @override
  String get catalogFilterCity => 'Shahar';

  @override
  String catalogFilterCityPicked(int count) {
    return '$count ta tanlandi';
  }

  @override
  String get catalogFilterDegree => 'Daraja';

  @override
  String get catalogDegreeBachelor => 'Bakalavr';

  @override
  String get catalogDegreeMaster => 'Magistr';

  @override
  String get catalogFilterEnglish => 'Ingliz tili talabi';

  @override
  String get catalogFilterEnglishHint => 'sizning IELTS balingiz';

  @override
  String get catalogIeltsNone => 'Shart emas';

  @override
  String get catalogIeltsNoteAll =>
      'Barcha dasturlar (koreys va ingliz tilida)';

  @override
  String catalogIeltsNote(String score) {
    return 'Faqat ingliz tilidagi dasturlar, IELTS $score bilan kirish mumkin bo\'lganlar';
  }

  @override
  String get catalogFilterPrice => 'Kontrakt narxi';

  @override
  String get catalogPricePerSemester => 'semestr uchun';

  @override
  String get catalogPriceFrom => 'Dan';

  @override
  String get catalogPriceTo => 'Gacha';

  @override
  String catalogPriceUpTo(String amount) {
    return '$amount gacha';
  }

  @override
  String catalogApply(int count) {
    return '$count ta universitetni ko\'rsatish';
  }

  @override
  String get catalogFaculties => 'Fakultetlar';

  @override
  String catalogFacultyCount(int count) {
    return '$count ta fakultet';
  }

  @override
  String catalogProgramCount(int count) {
    return '$count ta yo\'nalish';
  }

  @override
  String catalogTuitionTitle(String name) {
    return 'Kontrakt narxi · $name';
  }

  @override
  String get catalogPerSemester => '/ semestr';

  @override
  String get catalogPerYear => '/ yil';

  @override
  String get catalogSemSuffix => '/semestr';

  @override
  String get catalogYearSuffix => '/yil';

  @override
  String get catalogYearlyTuition => 'Yillik kontrakt';

  @override
  String get catalogApplicationFee => 'Ariza to\'lovi';

  @override
  String get catalogEntranceFee => 'Kirish to\'lovi';

  @override
  String get catalogRequirements => 'Kirish talablari';

  @override
  String get catalogReqKorean => 'Koreys tili';

  @override
  String get catalogReqEnglish => 'Ingliz dasturi uchun';

  @override
  String get catalogReqRecommendation => 'Tavsiyanoma';

  @override
  String get catalogRecYes => 'Kerak';

  @override
  String get catalogRecNo => 'Shart emas';

  @override
  String get catalogRecOptional => 'Ixtiyoriy';

  @override
  String get catalogReqDocuments => 'Hujjatlar';

  @override
  String catalogDocsRequired(int count) {
    return '$count ta majburiy';
  }

  @override
  String get catalogReqApostille => 'Apostil';

  @override
  String catalogApostilleDocs(int count) {
    return '$count ta hujjatga';
  }

  @override
  String get catalogReqBank => 'Bank hisobi (D-2)';

  @override
  String catalogTimeline(String season) {
    return 'Muddatlar · $season';
  }

  @override
  String get catalogRoundLater => 'Keyin e\'lon qilinadi';

  @override
  String get catalogRoundEstimated => 'taxminiy';

  @override
  String get catalogRoundRelative => 'Aniq sana yo\'q';

  @override
  String get catalogWindowLabel => 'Hujjat topshirish vaqti';

  @override
  String catalogDaysLeft(int days) {
    return '$days kun qoldi';
  }

  @override
  String catalogWindowOpens(String date) {
    return '$date da ochiladi';
  }

  @override
  String get catalogWindowClosed => 'Muddat tugagan';

  @override
  String get catalogContact => 'Bog\'lanish';

  @override
  String get catalogSeasonSpring => 'Bahor';

  @override
  String get catalogSeasonAutumn => 'Kuz';

  @override
  String catalogSeasonLabel(String year, String term) {
    return '$year $term';
  }

  @override
  String get catalogFavorite => 'Solishtirishga qo\'shish';

  @override
  String get catalogNoDegreeData => 'Bu daraja bo\'yicha ma\'lumot hali yo\'q';

  @override
  String get catalogCompareChip => 'Taqqoslash';

  @override
  String catalogCompareChipCount(int count) {
    return 'Taqqoslash · $count/2';
  }

  @override
  String get catalogComparePickTwo => '2 ta universitet tanlang';

  @override
  String get compareTraySlotEmpty => 'Tanlang';

  @override
  String get compareTrayCta => 'Taqqoslash';

  @override
  String get compareTitle => 'Taqqoslash';

  @override
  String get compareOnlyDiff => 'Faqat farqlar';

  @override
  String get compareAddSlot => 'Universitet tanlang';

  @override
  String get compareNeedTwo => 'Taqqoslash uchun 2 ta universitet tanlang.';

  @override
  String get compareMainInfo => 'Asosiy ma’lumotlar';

  @override
  String get compareDetails => 'Batafsil ma’lumotlar';

  @override
  String get compareRowTuition => 'Kontrakt (semestr)';

  @override
  String get compareRowTopik => 'TOPIK talabi';

  @override
  String get compareRowIelts => 'IELTS talabi';

  @override
  String get compareRowDeadline => 'Ariza muddati';

  @override
  String get compareRowCity => 'Shahar';

  @override
  String get compareRowRequirements => 'Qabul talablari';

  @override
  String get compareBestCheaper => 'Arzonroq';

  @override
  String get compareBestLower => 'Pastroq';

  @override
  String get entryRegisterTitle => 'Ro‘yxatdan o‘tish';

  @override
  String get entryRegisterSubtitle =>
      'Telefon raqamingiz va parol bilan hisob yarating.';

  @override
  String get entryPhoneLabel => 'Telefon raqami';

  @override
  String get entryPasswordLabel => 'Parol';

  @override
  String get entryPasswordConfirmLabel => 'Parolni takrorlang';

  @override
  String get entryPasswordHint => 'Kamida 6 ta belgi';

  @override
  String get entryRegisterSubmit => 'Ro‘yxatdan o‘tish';

  @override
  String get entryHaveAccount => 'Hisobingiz bormi?';

  @override
  String get entrySignInLink => 'Kirish';

  @override
  String get entrySignInTitle => 'Kirish';

  @override
  String get entrySignInSubtitle =>
      'Ro‘yxatdan o‘tgan telefon raqamingiz va parolingizni kiriting.';

  @override
  String get entrySignInSubmit => 'Kirish';

  @override
  String get entryNoAccount => 'Hisobingiz yo‘qmi?';

  @override
  String get entryRegisterLink => 'Ro‘yxatdan o‘tish';

  @override
  String get entryErrorPhone =>
      'Telefon raqamini to‘liq kiriting: +998 dan keyin 9 ta raqam.';

  @override
  String get entryErrorPasswordShort =>
      'Parol kamida 6 ta belgidan iborat bo‘lsin.';

  @override
  String get entryErrorPasswordMismatch => 'Parollar bir xil emas.';

  @override
  String get entryErrorExists =>
      'Bu raqam allaqachon ro‘yxatdan o‘tgan. Parolingiz bilan kiring.';

  @override
  String get entryStudentNotice =>
      'Siz Hanguk talabasisiz — maslahatchingiz bergan Magic code bilan kiring.';

  @override
  String get entryErrorNotFound => 'Bu raqam ro‘yxatdan o‘tmagan.';

  @override
  String get entryErrorWrongPassword => 'Parol noto‘g‘ri.';

  @override
  String get entryErrorLocked =>
      'Juda ko‘p urinish. 15 daqiqadan keyin qayta urinib ko‘ring.';

  @override
  String get entryErrorNetwork =>
      'Serverga ulanib bo‘lmadi. Internetni tekshirib, qayta urinib ko‘ring.';

  @override
  String get entryShowPassword => 'Parolni ko‘rsatish';

  @override
  String get entryHidePassword => 'Parolni yashirish';

  @override
  String get entryLanguageLabel => 'Til';

  @override
  String get entryLanguageSheetTitle => 'Tilni tanlang';

  @override
  String get catalogStep1 => 'Online hujjat topshirish';

  @override
  String get catalogStep2 => 'Application fee to‘lash';

  @override
  String get catalogStep3 => 'Offline hujjat topshirish';

  @override
  String get catalogStep4 => 'Bank statement (universitet uchun)';

  @override
  String get catalogStep5 => 'Intervyu';

  @override
  String get catalogStep6 => 'Natija e’lon qilinishi';

  @override
  String get catalogStep7 => 'Kontrakt to‘lash';

  @override
  String get catalogStep8 => 'Certificate of Admission berilishi';

  @override
  String get catalogStep9 => 'Viza uchun bank statement';

  @override
  String get catalogStep10 => 'Viza uchun tarjima va apostil';

  @override
  String get catalogStep11 => 'Vizaga hujjat topshirish';

  @override
  String get surveysTitle => 'So‘rovnomalar';

  @override
  String get surveysLoadError => 'So‘rovnomalarni yuklab bo‘lmadi';

  @override
  String get surveysEmptyTitle => 'Hozircha so‘rovnomalar yo‘q';

  @override
  String get surveysEmptyBody => 'Yangi so‘rovnomalar shu yerda paydo bo‘ladi';

  @override
  String get surveyCompletedChip => 'Bajarildi';

  @override
  String get surveyNewChip => 'Yangi';

  @override
  String surveyQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta savol',
    );
    return '$_temp0';
  }

  @override
  String get surveyFillCta => 'To‘ldirish →';

  @override
  String surveyPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta so‘rovnoma',
    );
    return '$_temp0';
  }

  @override
  String get surveyPendingSubtitle => 'Javoblaringizni kutmoqda';

  @override
  String get surveyTitleFallback => 'So‘rovnoma';

  @override
  String get surveyAnswerAllRequired =>
      'Barcha majburiy savollarga javob bering';

  @override
  String get surveySubmitError =>
      'Javoblarni yuborib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get surveyThanksTitle => 'Rahmat!';

  @override
  String get surveyThanksBody => 'Javoblaringiz qabul qilindi';

  @override
  String get surveyQuestionsLoadError => 'Savollarni yuklab bo‘lmadi';

  @override
  String get surveyNoQuestions => 'Savollar topilmadi';

  @override
  String get surveyAlreadyCompleted =>
      'Siz bu so‘rovnomani allaqachon to‘ldirgansiz';

  @override
  String get surveySubmit => 'Yuborish';

  @override
  String get surveyRequired => 'Majburiy';

  @override
  String get surveyEmailHint => 'misol@mail.com';

  @override
  String get surveyNumberHint => 'Raqam kiriting';

  @override
  String get surveyLongTextHint => 'Batafsil yozing...';

  @override
  String get surveyTextHint => 'Javobingizni yozing...';

  @override
  String get surveyPickDate => 'Sanani tanlang';

  @override
  String get docTypeIdCard => 'Topshiruvchining ID karta (pasport) nusxasi';

  @override
  String get docTypeForeignPassport =>
      'Topshiruvchining zagran pasporti nusxasi';

  @override
  String get docTypePhoto => 'Rasm (3.5x4.5 sm)';

  @override
  String get docTypeDiploma => 'Diplom yoki attestat nusxasi';

  @override
  String get docTypeLanguageCertificate =>
      'Til sertifikati nusxasi (kamida IELTS 5.5 yoki TOPIK 2)';

  @override
  String get docTypeOther => 'Hujjat';

  @override
  String get docStatusLocked => 'Yopiq';

  @override
  String get notifPushSection => 'So‘nggi bildirishnomalar';

  @override
  String get notifMarkAllRead => 'Hammasi o‘qildi';

  @override
  String get appPendingApprovalNote =>
      'Maslahatchi tasdig‘i kutilmoqda.\nKo‘rib chiqilgach, sizga xabar beramiz.';

  @override
  String get appCountrySouthKorea => 'Janubiy Koreya';

  @override
  String get appRoomNotFound => 'Bu universitetda hali xona yo‘q.';

  @override
  String get appRoomDiscussionNotFound => 'Bu xonada hali muhokama yo‘q.';

  @override
  String get appRoomDiscussionConnectError => 'Muhokamaga ulanib bo‘lmadi.';

  @override
  String get appRoomSendError => 'Xabarni yuborib bo‘lmadi.';

  @override
  String get appRoomNotSignedIn => 'Iltimos, qaytadan kiring.';

  @override
  String get appRoomLoadError => 'Yuklab bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get appRoomAnnouncementFallbackTitle => 'E’lon';

  @override
  String get appRoomEventFallbackTitle => 'Tadbir';

  @override
  String get statusPendingApproval => 'Tasdiq kutilmoqda';

  @override
  String get statusDocumentsCollection => 'Hujjatlar yig\'ilmoqda';

  @override
  String get statusDocumentsTranslation => 'Hujjatlar tarjima qilindi';

  @override
  String get statusApostille => 'Apostil tayyor';

  @override
  String get statusApplicationSubmitted => 'Ariza topshirildi';

  @override
  String get statusUniversityResponse => 'Universitet javob berdi';

  @override
  String get statusVisaDocuments => 'Viza hujjatlari';

  @override
  String get statusCompleted => 'Yakunlandi';

  @override
  String get statusInProgress => 'Jarayonda';

  @override
  String get chatGreeting =>
      'Salom! 👋 Men Hanguk AI yordamchisiman. Hujjatlar, universitetlar va ariza jarayoni haqidagi har qanday savolingizga javob beraman!';

  @override
  String get chatNoResponse => 'Kechirasiz, javob tayyorlay olmadim.';

  @override
  String get chatConnectError =>
      'Hanguk AI bilan bog‘lanib bo‘lmadi. Internet aloqasini tekshiring.';

  @override
  String get chatCleared =>
      'Suhbat tozalandi. Sizga qanday yordam bera olaman?';

  @override
  String get mapLoadFailed =>
      'Xarita yuklanmadi. Internet aloqasini tekshiring.';

  @override
  String get mapTapForDetails => 'Batafsil ma’lumot uchun bosing';

  @override
  String get mapProviderUnavailable => 'Xarita xizmati hozircha ishlamayapti.';

  @override
  String get mapInitError => 'Xaritani ishga tushirib bo‘lmadi.';

  @override
  String get trainingGuideSpTitle => 'Study Plan yozish bo‘yicha qo‘llanma';

  @override
  String get trainingGuideSpIntro =>
      'Study Plan — nega Janubiy Koreyada o‘qimoqchi ekaningiz, oldingizga qo‘ygan maqsadlaringiz va o‘qishni bitirgandan keyingi rejalaringiz haqida batafsil ma’lumot beruvchi muhim hujjat.';

  @override
  String get trainingGuideSp1Title => '1. Maqsad va motivatsiya';

  @override
  String get trainingGuideSp1Body =>
      'Nega aynan shu mutaxassislikni tanladingiz? Nega Janubiy Koreya va siz tanlagan universitet bu maqsadingizga mos keladi?';

  @override
  String get trainingGuideSp2Title => '2. Ta’lim rejasi';

  @override
  String get trainingGuideSp2Body =>
      'O‘qish davomida qaysi fanlar yoki yo‘nalishlarga ko‘proq e’tibor qaratmoqchisiz? Koreys tilini o‘rganish rejangiz qanday?';

  @override
  String get trainingGuideSp3Title => '3. Kelajakdagi rejalar';

  @override
  String get trainingGuideSp3Body =>
      'O‘qishni tamomlagach, qanday ish bilan shug‘ullanmoqchisiz? Vataningizga qanday hissa qo‘shasiz?';

  @override
  String get trainingGuidePsTitle =>
      'Personal Statement yozish bo‘yicha qo‘llanma';

  @override
  String get trainingGuidePsIntro =>
      'Personal Statement — shaxsingiz, yutuqlaringiz, qiziqishlaringiz va nega aynan shu mutaxassislikka munosib ekaningizni ko‘rsatuvchi insho.';

  @override
  String get trainingGuidePs1Title => '1. O‘tmish va tajriba';

  @override
  String get trainingGuidePs1Body =>
      'Maktab yoki litseydagi yutuqlaringiz, qatnashgan olimpiada va loyihalaringiz hamda qiziqishlaringiz haqida yozing.';

  @override
  String get trainingGuidePs2Title => '2. Shaxsiy fazilatlar';

  @override
  String get trainingGuidePs2Body =>
      'Sizni boshqa abituriyentlardan nima ajratib turadi? Qiyinchiliklarni qanday yenggansiz?';

  @override
  String get trainingGuidePs3Title => '3. Nega aynan shu soha?';

  @override
  String get trainingGuidePs3Body =>
      'Bu sohaga qiziqishingiz qachon va qanday paydo bo‘lgan?';

  @override
  String get trainingStatusInProgress => 'Jarayonda';

  @override
  String get trainingStatusCompleted => 'Yakunlangan';

  @override
  String get trainingStatusAbandoned => 'To‘xtatilgan';

  @override
  String get trainingErrorSessionsLoad =>
      'Qoralamalaringizni yuklab bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get trainingErrorCreateDraft =>
      'Qoralamani yaratib bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get trainingErrorLoadDraft =>
      'Qoralamani ochib bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get trainingErrorDraftConflict =>
      'Boshqa qurilmada yangiroq qoralama saqlangan. Birlashtirish uchun sahifani yangilang.';

  @override
  String get trainingErrorTrackUpdate =>
      'Yozish tilini o‘zgartirib bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get trainingErrorGeneric =>
      'Nimadir xato ketdi. Qaytadan urinib ko‘ring.';

  @override
  String get trainingInterviewAiError =>
      'AI suhbatdoshda muammo yuz berdi. Qaytadan urinib ko‘ring.';

  @override
  String get trainingInterviewAnswerError =>
      'Javobingizni qayta ishlab bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get trainingInterviewVoiceError =>
      'Suhbatdosh ovozini ijro etib bo‘lmadi.';

  @override
  String get trainingInterviewAudioLinkWarning =>
      'Yozuv havolasini saqlab bo‘lmadi. Qayta tinglash imkoni bo‘lmasligi mumkin.';

  @override
  String get trainingInterviewFeedbackLoadError =>
      'Fikr-mulohazani yuklab bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get authErrorCodeNotFound =>
      'Bu kod topilmadi. Iltimos, uni maslahatchingiz bilan tekshirib ko‘ring.';

  @override
  String get authErrorServerUnreachable =>
      'Serverga ulanib bo‘lmadi. Internet aloqasini tekshirib, «Kirish»ni qayta bosing.';

  @override
  String get authErrorStaffBlocked =>
      'Xodimlar magic code orqali emas, login va parol bilan kirishi kerak.';

  @override
  String get authErrorAccountSetupBusy =>
      'Server hisobingizni sozlamoqda. 30 soniyadan so‘ng qaytadan urinib ko‘ring.';

  @override
  String get authErrorLoginServer =>
      'Kirish serverida xatolik. Qaytadan urinib ko‘ring yoki maslahatchingizdan hisobingizni tiklashni so‘rang.';

  @override
  String get authErrorUnexpected =>
      'Serverda kutilmagan xatolik. Qaytadan urinib ko‘ring yoki maslahatchingizga murojaat qiling.';

  @override
  String get authErrorCrmAccount =>
      'Bu hisobni maslahatchingiz yaratgan. Iltimos, u bergan Magic Access Code orqali kiring.';

  @override
  String get authErrorAlreadyRegistered =>
      'Bu telefon raqami allaqachon ro‘yxatdan o‘tgan. Iltimos, tizimga kiring.';

  @override
  String get authErrorSignUpDisabled =>
      'Ro‘yxatdan o‘tish hozircha o‘chirilgan. Iltimos, administratorga murojaat qiling.';

  @override
  String get authErrorPhoneFormat =>
      'Telefon raqami noto‘g‘ri formatda. Iltimos, mamlakat kodini ham kiriting.';

  @override
  String get authErrorSignUpFailed =>
      'Hisob yaratib bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get a11yMenu => 'Menyu';

  @override
  String get accountExportShareSubject => 'Hanguk — ma’lumotlaringiz nusxasi';

  @override
  String get accountExportShareText =>
      'Hanguk’dagi ma’lumotlaringiz nusxasi (JSON).';

  @override
  String get accountExportError =>
      'Ma’lumotlaringizni eksport qilib bo‘lmadi. Qaytadan urinib ko‘ring.';

  @override
  String get uniDbEventOther => 'Muhim sana';

  @override
  String get uniDbIeqasNone => 'IEQAS akkreditatsiyasi yo‘q';

  @override
  String get uniDbPdfLinkInvalid =>
      'Havolani ochib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get uniDbFacultyMedicine => 'Tibbiyot';

  @override
  String get uniDbFacultyPharmacy => 'Farmatsiya';

  @override
  String get uniDbFacultyArtsPe => 'San’at va sport';

  @override
  String get uniDbFacultyTheology => 'Ilohiyot';

  @override
  String get uniDbFacultyInterdisciplinary => 'Fanlararo yo‘nalishlar';

  @override
  String get uniDbFacultyAll => 'Barcha fakultetlar';

  @override
  String get uniDbScholarshipScopeUniversity => 'Universitet';

  @override
  String get uniDbScholarshipScopeNational => 'Davlat';

  @override
  String get uniDbScholarshipScopeRegional => 'Hududiy';

  @override
  String get uniDbScholarshipScopeFoundation => 'Jamg‘arma';

  @override
  String get uniDbScholarshipScopeDepartment => 'Kafedra';

  @override
  String uniDbAwardTuitionPct(String pct) {
    return 'Kontraktdan $pct% chegirma';
  }

  @override
  String get uniDbAwardTuition => 'Kontrakt chegirmasi';

  @override
  String uniDbAwardTuitionKrw(String amount) {
    return 'Kontraktdan $amount chegirma';
  }

  @override
  String uniDbAwardStipendMonthly(String amount) {
    return 'Oyiga $amount stipendiya';
  }

  @override
  String get uniDbAwardStipend => 'Oylik stipendiya';

  @override
  String uniDbAwardAirfare(String amount) {
    return '$amount gacha aviachipta';
  }

  @override
  String get uniDbAwardAirfareCovered => 'Aviachipta qoplanadi';

  @override
  String get uniDbAwardOther => 'Boshqa imtiyoz';

  @override
  String uniDbTopikDeferred(String base) {
    return '$base (keyinroq topshirish mumkin)';
  }

  @override
  String get uniDbChangeAdmissionCycle => 'Qabul davri';

  @override
  String get uniDbChangeDates => 'Sanalar';

  @override
  String get uniDbChangeUpdated => 'Yangilandi';

  @override
  String get uniDbDocApostille => 'Apostil';

  @override
  String get uniDbDocConsent => 'Rozilik xati';

  @override
  String get uniDbDocPassport => 'Pasport';

  @override
  String get uniDbDocTopik => 'TOPIK sertifikati';

  @override
  String get uniDbDocLanguage => 'Til sertifikati';

  @override
  String get uniDbDocTranscript => 'Baholar ko‘chirmasi';

  @override
  String get uniDbDocDiploma => 'Diplom yoki attestat';

  @override
  String get uniDbDocEnrollment => 'O‘qish joyidan ma’lumotnoma';

  @override
  String get uniDbDocFamily => 'Oila tarkibi haqida ma’lumotnoma';

  @override
  String get uniDbDocPowerOfAttorney => 'Ishonchnoma';

  @override
  String get uniDbDocFinance => 'Moliyaviy imkoniyat hujjati';

  @override
  String get uniDbDocEntryExit => 'Chegaradan o‘tish ma’lumotnomasi';

  @override
  String get uniDbDocEmployment => 'Ish joyidan ma’lumotnoma';

  @override
  String get uniDbDocRecommendation => 'Tavsiyanoma';

  @override
  String get uniDbDocCitizenship => 'Fuqarolikni tasdiqlovchi hujjat';

  @override
  String get uniDbDocStatement => 'Motivatsion xat va o‘quv reja';

  @override
  String get uniDbDocAlienRegistration => 'Chet el fuqarosi ro‘yxat kartasi';

  @override
  String get uniDbDocIdCard => 'Shaxsiy guvohnoma nusxasi';

  @override
  String get uniDbDocPhoto => 'Fotosurat';

  @override
  String get uniDbDocPortfolio => 'Portfolio';

  @override
  String get uniDbDocHealth => 'Tibbiy ma’lumotnoma';

  @override
  String get uniDbDocCalendar => 'O‘quv taqvimi';

  @override
  String get uniDbDocTax => 'Soliq to‘lovi ma’lumotnomasi';

  @override
  String get uniDbDocBusinessRegistration =>
      'Korxona ro‘yxatdan o‘tganlik guvohnomasi';

  @override
  String get uniDbDocAward => 'Mukofot guvohnomasi';

  @override
  String get uniDbDocApplicationForm => 'Ariza shakli';

  @override
  String get uniDbDocOther => 'Qo‘shimcha hujjat';

  @override
  String get interviewErrorNoGreeting =>
      'Suhbatdosh javob bermadi. Orqaga qaytib, qayta urinib ko‘ring.';

  @override
  String get interviewErrorEndedBeforeGreeting =>
      'Suhbatdosh gapirishga ulgurmay qo‘ng‘iroq tugadi. Qayta urinib ko‘ring.';

  @override
  String get interviewErrorCallFailed =>
      'Qo‘ng‘iroqqa ulanib bo‘lmadi. Internetni tekshirib, qayta urinib ko‘ring.';

  @override
  String get interviewErrorServiceDown =>
      'Ovozli suhbat xizmati hozir ishlamayapti. Birozdan keyin qayta urinib ko‘ring.';

  @override
  String get onbResultRouteLanguageCourse => 'Til kursi';

  @override
  String get onbResultRouteBachelor => 'Bakalavr';

  @override
  String get onbResultRouteMaster => 'Magistratura';

  @override
  String get onbResultRouteCollege => 'Kasbiy kollej';

  @override
  String get onbResultIntakeSpring2027 => '2027 bahor';

  @override
  String get onbResultIntakeFall2027 => '2027 kuz';

  @override
  String get onbResultIntakeLater => 'Keyinroq';

  @override
  String get onbResultBandHigh => 'Yuqori imkoniyat';

  @override
  String get onbResultBandHighNote =>
      'Asosiy talablar bajarilgan — hujjatlarni boshlash mumkin.';

  @override
  String get onbResultBandMid => 'O\'rta imkoniyat';

  @override
  String get onbResultBandMidNote =>
      'Yo\'l ochiq, lekin 1–2 nuqta kuchaytirilishi kerak.';

  @override
  String get onbResultBandLow => 'Hozircha xavf yuqori — lekin yo\'l bor';

  @override
  String get onbResultBandLowNote =>
      'Til va moliyaviy hujjatlar hali yetarli emas.';

  @override
  String get onbResultFactorsTitle => 'Nimaga ta\'sir qildi';

  @override
  String get onbResultFactorKoreanStrong =>
      'TOPIK 3 va yuqori — bakalavr talabi bajarilgan';

  @override
  String get onbResultFactorKoreanTopik2Degree =>
      'TOPIK 2 — bakalavrga elchixona TOPIK 3 talab qiladi, kasbiy kollejga yetadi';

  @override
  String get onbResultFactorKoreanMissingDegree =>
      'Bakalavr uchun elchixona TOPIK 3 talab qiladi';

  @override
  String get onbResultFactorKoreanCollegeStrong => 'TOPIK 3 va yuqori';

  @override
  String get onbResultFactorKoreanCollegeTopik2 =>
      'TOPIK 2 — kasbiy kollej talabi bajarilgan';

  @override
  String get onbResultFactorKoreanCourseCertificate =>
      'Sejong 1A / TOPIK 1 sertifikati bor';

  @override
  String get onbResultFactorKoreanCourseMissing =>
      'Til kursi vizasi uchun TOPIK 1 yoki Sejong sertifikati shart';

  @override
  String get onbResultFactorIncomeYes => 'Ota-ona rasmiy daromadi';

  @override
  String get onbResultFactorIncomeNo => 'Ota-onada rasmiy daromad yo\'q';

  @override
  String get onbResultFactorGradRecent =>
      'Bitiruv yili yaqin — o\'qishda tanaffus yo\'q';

  @override
  String get onbResultFactorGradGapLong =>
      'Bitiruvdan ko\'p vaqt o\'tgan — ta\'lim niyati tushuntirilishi kerak';

  @override
  String get onbResultFactorAgeHigh =>
      'Yoshga ko\'ra ta\'lim niyati tushuntirilishi kerak';

  @override
  String get onbResultUnisTitle => 'Sizga mos universitetlar';

  @override
  String get onbResultAccredited => 'Akkreditatsiyalangan';

  @override
  String get onbResultTuitionLabel => 'Kontrakt/semestr';

  @override
  String get onbResultBankLabel => 'KDB depozit';

  @override
  String get onbResultYearlyCost => 'Yillik taxminiy xarajat';

  @override
  String get onbResultStepsTitle => 'Keyingi 3 qadam';

  @override
  String get onbResultStepSchoolDocs =>
      'Attestat va pasportni tarjima va apostil qilish';

  @override
  String get onbResultStepDiplomaDocs =>
      'Diplom va pasportni tarjima va apostil qilish';

  @override
  String get onbResultStepApplyOnTime => 'OTM muddatigacha hujjat topshirish';

  @override
  String get onbResultPathsTitle => 'Sizga mos yo\'llar';

  @override
  String get onbResultPathLanguageCourse => 'Avval til kursi (D-4)';

  @override
  String get onbResultPathLanguageCourseNote =>
      'Koreyada til o\'rganib, TOPIK olgach asosiy o\'qishga o\'tish. Til kursi vizasi uchun ham TOPIK 1 yoki Sejong sertifikati kerak.';

  @override
  String get onbResultPathCollege => 'Kasbiy kollej';

  @override
  String get onbResultPathCollegeNote =>
      'Sizdagi TOPIK 2 kasbiy kollejga yetadi.';

  @override
  String get onbResultPathNextSeason => 'Keyingi qabulga tayyorgarlik';

  @override
  String onbResultPathNextSeasonNote(String level) {
    return 'TOPIK $level sertifikatini olib, keyingi qabulga hujjat topshirish.';
  }

  @override
  String onbResultTariffWhy(String tariff) {
    return '$tariff — nega? →';
  }

  @override
  String get onbResultCtaOperator => 'Bepul konsultatsiya';

  @override
  String get onbResultCtaTelegram => 'Telegram\'da davom etish';

  @override
  String get onbResultDisclaimer =>
      'Bu dastlabki baho. Viza qarorini elchixona beradi.';

  @override
  String onbResultPlanTariff(String tariff) {
    return 'Tavsiya etilgan tarif: $tariff';
  }

  @override
  String get onbTariffNameStandart => 'Standart';

  @override
  String get onbTariffNamePremium => 'Premium';

  @override
  String get onbTariffNameNoRisk => 'NO RISK';

  @override
  String get onbTariffNameHanbox => 'Hanbox';

  @override
  String get onbTariffsTitle => 'Narxlar va shartlar';

  @override
  String get onbTariffsSubtitle =>
      'Asosiy qismi viza chiqqandan keyin to\'lanadi.';

  @override
  String onbTariffServices(int count) {
    return '$count xizmat';
  }

  @override
  String get onbTariffPriceStandart =>
      '2 mln so\'m hozir + 5 mln vizadan keyin, yoki 5 mln bir yo\'la';

  @override
  String get onbTariffPricePremium =>
      '3 mln hozir + 10 mln vizadan keyin, yoki 10 mln';

  @override
  String get onbTariffPriceNoRisk => '\$5 000 bir yo\'la';

  @override
  String get onbTariffPriceHanbox => '\$2 000 yoki \$400 + oyiga \$200';

  @override
  String get onbTariffMore => 'Batafsil →';

  @override
  String get onbTariffsCompare => 'Tariflarni solishtirish';

  @override
  String get onbTariffExcludedTitle => 'Nima kirmaydi';

  @override
  String get onbTariffExContract => 'Kontrakt';

  @override
  String get onbTariffExApplicationFee => 'Ariza to\'lovi';

  @override
  String get onbTariffExBankStatement => 'Bank spravkasi';

  @override
  String get onbTariffExFlight => 'Parvoz';

  @override
  String get onbTariffExVisaFee => 'Viza to\'lovi';

  @override
  String get onbTariffExLiving => 'Yashash';

  @override
  String get onbTariffExVisa => 'Viza';

  @override
  String get onbTariffDetailEyebrow => 'Tarif tafsiloti';

  @override
  String get onbTariffPayTitle => 'To\'lov vaqti';

  @override
  String get onbTariffPayContract => 'Shartnoma';

  @override
  String get onbTariffPayContractWhen => 'Ish boshlanishida';

  @override
  String get onbTariffPayVisa => 'Viza chiqdi';

  @override
  String get onbTariffPayVisaWhen => 'Viza qo\'lingizda bo\'lganda';

  @override
  String get onbTariffPayVisaDays => 'Viza chiqqanidan keyin 7 ish kuni ichida';

  @override
  String get onbTariffPayStart => 'Boshlanishda';

  @override
  String get onbTariffPayMonthly => 'Har oy';

  @override
  String onbTariffMln(int n) {
    return '$n mln';
  }

  @override
  String get onbTariffOrOnceStandart => 'Yoki 5 mln so\'m bir yo\'la.';

  @override
  String get onbTariffOrOncePremium => 'Yoki 10 mln so\'m bir yo\'la.';

  @override
  String get onbTariffOrOnceHanbox => 'Yoki \$2 000 bir yo\'la, yoki nasiya.';

  @override
  String get onbTariffIncludedTitle => 'Nima kiradi';

  @override
  String get onbTariffIncUniChoice => 'Universitet tanlash';

  @override
  String get onbTariffIncDocsList => 'Hujjatlar ro\'yxati va tekshiruv';

  @override
  String get onbTariffIncTranslation => 'Tarjima va apostil yordami';

  @override
  String get onbTariffIncStudyPlan => 'Study Plan va motivatsion xat';

  @override
  String get onbTariffIncApply => 'Ariza topshirish';

  @override
  String get onbTariffIncInterview => 'Intervyuga tayyorlash';

  @override
  String get onbTariffIncVisaDocs => 'Viza hujjatlari';

  @override
  String get onbTariffIncDorm => 'Yotoqxona joylashuvi';

  @override
  String get onbTariffIncFirstWeek => 'Koreyada birinchi hafta yordami';

  @override
  String get onbTariffIncApplyUpTo3 =>
      '3tagacha universitetga topshirib berish';

  @override
  String get onbTariffIncInterviewQuestions =>
      'Suhbatga tayyorlash (tushishi mumkin bo\'lgan savollar beriladi)';

  @override
  String get onbTariffIncDocsPrep =>
      'Hujjatlarni tayyorlash (tarjima, apostil)';

  @override
  String get onbTariffIncPost => 'Pochta';

  @override
  String get onbTariffIncSimBank => 'Sim karta va bank karta';

  @override
  String get onbTariffIncInterviewAi =>
      'Suhbatga tayyorlash (ai bilan tayyorgarlik)';

  @override
  String get onbTariffIncBankShot1Day => 'Bank shot (1 kunlik oddiy)';

  @override
  String get onbTariffIncBankShot1Month => 'Bank shot (1 oylik)';

  @override
  String get onbTariffIncEmbassyDocs =>
      'Elchixonaga hujjat tayyorlash (tarjima, apostil)';

  @override
  String get onbTariffIncStudyPlanAi =>
      'Studyplan yozishga yordam (ai yordamida tayyorgarlik)';

  @override
  String get onbTariffIncPickup => 'Koreada kutib olish xizmati';

  @override
  String get onbTariffIncContractPaid => 'Kontrakt to\'lovi firma tomonidan';

  @override
  String get onbTariffIncFlightTicket => 'Samalyot bileti olib beriladi';

  @override
  String get onbTariffIncFlatMonth =>
      'Kvartira topib 1 oylik puli to\'lab beriladi';

  @override
  String get onbTariffIncAppFee => 'Ariza to\'lovi (Application fee)';

  @override
  String get onbTariffIncHanboxLessons =>
      '1 yil onlayn jonli darslar (Hanguk Academy ilovasida), 11–15 kishilik guruh, maqsad — TOPIK 2';

  @override
  String get onbTariffIncHanboxLaptop => 'Noutbuk va darsliklar narxga kiradi';

  @override
  String get onbTariffIncHanboxFirstLesson => 'Birinchi dars bepul';

  @override
  String get onbTariffIncHanboxStandart =>
      'Kursdan keyin — Standart konsalting bepul (TOPIK 2, 80% davomat, to\'liq to\'lov)';

  @override
  String get onbTariffFaqTitle => 'Savol-javob';

  @override
  String onbTariffMlnSom(int n) {
    return '$n mln so\'m';
  }

  @override
  String onbTariffFaqNoVisaQ(String amount) {
    return 'Viza chiqmasa $amount to\'laymanmi?';
  }

  @override
  String onbTariffFaqNoVisaA(String amount) {
    return 'Yo\'q. Ikki bosqichli to\'lovda $amount faqat viza chiqqanidan keyin to\'lanadi.';
  }

  @override
  String get onbTariffFaqWhenQ => 'Vizadan keyingi to\'lovni qachon qilaman?';

  @override
  String get onbTariffFaqWhenA => 'Viza chiqqanidan keyin 7 ish kuni ichida.';

  @override
  String get onbTariffFaqContractQ => 'Kontraktni kim to\'laydi?';

  @override
  String get onbTariffFaqContractA =>
      'Universitet kontraktini o\'zingiz to\'laysiz — u tarif narxiga kirmaydi.';

  @override
  String get onbTariffFaqContractANoRisk =>
      'Kontrakt to\'lovini firma qiladi — u NO RISK narxiga kiradi.';

  @override
  String get onbTariffCta => 'Shu tarif bo\'yicha maslahat';

  @override
  String get onbTariffContractPdf => 'Shartnoma namunasi (PDF)';

  @override
  String get onbWelcomeTitle =>
      'Visangiz chiqish ehtimolini [2 daqiqada] bilib oling';

  @override
  String get onbWelcomeBody =>
      'Vaqtingizni tejang, holis bahoni qisqa savollarga javob berib bilib oling';

  @override
  String get onbWelcomeCta => 'Imkoniyatimni bilish';

  @override
  String get onbWelcomeCatalog => 'Universitetlarni ko\'rish';

  @override
  String get onbWelcomeClientCode => 'Mijoz kodim bor';

  @override
  String get onbQuizContinue => 'Davom etish';

  @override
  String get onbQuizBack => 'Orqaga';

  @override
  String get onbQuizQ1 => 'Koreyada nima o\'qimoqchisiz?';

  @override
  String get onbQuizRouteCourse => 'Til kursi — koreys tilini o\'rganish';

  @override
  String get onbQuizRouteBachelor => 'Bakalavr — universitet, 4 yil';

  @override
  String get onbQuizRouteMaster => 'Magistratura — bakalavrdan keyin';

  @override
  String get onbQuizRouteCollege => 'Kasbiy kollej — 2–3 yillik kasb';

  @override
  String onbQuizGradYearOrEarlier(String year) {
    return '$year yoki undan oldin';
  }

  @override
  String get onbQuizStillStudying => 'Hali o\'qiyapman';

  @override
  String get onbQuizQ3 => 'Koreys tili darajangiz qanday?';

  @override
  String get onbQuizQ3Hint =>
      'Rasmiy sertifikatingiz bo\'yicha tanlang. Elchixona sertifikatsiz arizani qabul qilmaydi.';

  @override
  String get onbQuizKoreanNone => 'Koreys tilini bilmayman';

  @override
  String get onbQuizKoreanLearning => 'O\'rganyapman, sertifikat yo\'q';

  @override
  String get onbQuizKoreanTopik1 => 'TOPIK 1 yoki Sejong hakdang sertifikati';

  @override
  String get onbQuizKoreanTopik2 => 'TOPIK 2';

  @override
  String get onbQuizKoreanTopik3 => 'TOPIK 3';

  @override
  String get onbQuizKoreanUnknown => 'Aniq bilmayman';

  @override
  String get onbQuizQ5 => 'Ota-onangizning rasmiy daromadi bormi?';

  @override
  String get onbQuizIncomeYes => 'Ha, bor';

  @override
  String get onbQuizIncomeNo => 'Yo\'q';

  @override
  String get onbQuizIntakeSpring2027 => '2027-yil bahor (mart)';

  @override
  String get onbQuizIntakeFall2027 => '2027-yil kuz (sentabr)';

  @override
  String get onbQuizIntakeLater => 'Keyinroq';

  @override
  String get onbContactTitle => 'Batafsil reja va universitetlar ro\'yxati';

  @override
  String get onbContactSubtitle =>
      'Operator javoblaringizni ko\'rib, 10 daqiqada qo\'ng\'iroq qiladi.';

  @override
  String get onbContactAfterHours =>
      'Hozir ish vaqtidan tashqari. Ertaga 10:00 da qo\'ng\'iroq qilamiz.';

  @override
  String get onbContactName => 'Ismingiz';

  @override
  String get onbContactPhone => 'Telefon';

  @override
  String get onbContactPhoneError => 'Raqamni tekshiring';

  @override
  String get onbContactNameError => 'Ismingizni kiriting';

  @override
  String get onbContactNetworkError =>
      'Yuborilmadi. Internetni tekshirib, qayta urinib ko\'ring.';

  @override
  String get onbContactTelegram => 'Rejani Telegram\'imga ham yuboring';

  @override
  String get onbContactCta => 'Operator qo\'ng\'iroq qilsin';

  @override
  String get onbContactHours =>
      'Ish vaqti Du–Sh 09:40–18:00. Boshqa vaqtda — ertasi 10:00 da qo\'ng\'iroq qilamiz.';

  @override
  String onbContactSuccess(String name) {
    return 'Rahmat, $name! Operator 10 daqiqada qo\'ng\'iroq qiladi.';
  }

  @override
  String get onbContactBackToResult => 'Natijaga qaytish';

  @override
  String get onbContactAfterHoursToday =>
      'Hozir ish vaqtidan tashqari. Bugun 10:00 da qo\'ng\'iroq qilamiz.';

  @override
  String get onbContactAfterHoursMonday =>
      'Hozir ish vaqtidan tashqari. Dushanba kuni 10:00 da qo\'ng\'iroq qilamiz.';

  @override
  String get onbQuizAgeQ => 'Yoshingiz nechada?';

  @override
  String get onbQuizGradQ => 'Oxirgi o\'qishingizni qachon tugatgansiz?';

  @override
  String get onbQuizIeltsQ => 'IELTS natijangiz bormi?';

  @override
  String get onbQuizIeltsNone => 'Yo\'q yoki 5.5 dan past';

  @override
  String get onbQuizIelts55 => 'IELTS 5.5';

  @override
  String get onbQuizIelts60 => 'IELTS 6.0';

  @override
  String get onbQuizIelts65 => 'IELTS 6.5 va undan yuqori';

  @override
  String get onbQuizIeltsUnknown => 'Aniq bilmayman';

  @override
  String get onbQuizPayerQ => 'O\'qish xarajatlarini kim to\'laydi?';

  @override
  String get onbQuizPayerParentsOption => 'Ota-onam';

  @override
  String get onbQuizPayerSelfOption => 'O\'zim';

  @override
  String get onbQuizPayerSponsorOption => 'Homiy yoki qarindosh';

  @override
  String get onbQuizRegionQ => 'Qaysi viloyatda yashaysiz?';

  @override
  String get onbQuizIntakeQ => 'Qachondan o\'qishni boshlamoqchisiz?';

  @override
  String get onbResultFactorEnglishStrong =>
      'IELTS 5.5 va yuqori — ingliz tilidagi dasturlar uchun';

  @override
  String get onbResultPartner => 'Rasmiy hamkor';

  @override
  String get onbResultLanguageLabel => 'Til talabi';

  @override
  String get onbQuizKoreanTopik4 => 'TOPIK 4 va undan yuqori';

  @override
  String get onbQuizKdbQ => 'Talaba nomiga bankda depozit qo\'ya olasizmi?';

  @override
  String onbQuizKdbHint(String low, String high, String months) {
    return 'Viza uchun majburiy: KDB Bank O\'zbekistonda talaba nomidagi hisobda $low (boshqa shaharlar) yoki $high (Seul, Gyeonggi, Incheon) kamida $months oy turishi kerak. Bu to\'lov emas — pul talaba hisobida qoladi.';
  }

  @override
  String get onbQuizKdbReady => 'Ha, pul hozir tayyor';

  @override
  String get onbQuizKdbByIntake => 'Qabulgacha yig\'ib qo\'yamiz';

  @override
  String get onbQuizKdbNo => 'Yo\'q, qo\'ya olmaymiz';

  @override
  String get onbQuizKdbUnknown => 'Aniq bilmayman';

  @override
  String get onbResultFactorKoreanMasterStrong =>
      'TOPIK 4 va yuqori — magistratura talabi bajarilgan';

  @override
  String get onbResultFactorKoreanTopik3Master =>
      'TOPIK 3 — magistraturaga elchixona TOPIK 4 talab qiladi';

  @override
  String get onbResultFactorKoreanMissingMaster =>
      'Magistratura uchun elchixona TOPIK 4 talab qiladi';

  @override
  String get onbResultFactorKoreanCollegeMissing =>
      'Kasbiy kollej uchun elchixona TOPIK 2 talab qiladi';

  @override
  String get onbResultFactorKdbReady => 'KDB depozit talaba nomida tayyor';

  @override
  String get onbResultFactorKdbByIntake =>
      'KDB depozit hali qo\'yilmagan — arizadan oldin kerak';

  @override
  String get onbResultFactorKdbNo =>
      'KDB depozit yo\'q — elchixona uni majburiy talab qiladi';

  @override
  String get onbResultBandLowNoteLanguage =>
      'Til sertifikati elchixona talabidan past — sertifikatsiz ariza suhbatsiz rad etiladi.';

  @override
  String get onbResultBandLowNoteMoney =>
      'Moliyaviy talab (talaba nomida KDB depozit va ota-ona hujjatlari) hali yetarli emas.';

  @override
  String get onbQuizQ1Hint =>
      'Natija shu yo\'nalishning viza talablari bo\'yicha hisoblanadi.';

  @override
  String get onbQuizGradHint =>
      'Maktab, litsey, kollej yoki universitet — qaysi biri oxirgi bo\'lsa.';

  @override
  String get onbQuizGradQMaster => 'Bakalavrni qachon tugatgansiz?';

  @override
  String get onbQuizIeltsHint =>
      'Ingliz tilidagi dasturlar uchun kerak. Faqat oddiy IELTS (Online emas), oxirgi 2 yilda olingan.';

  @override
  String get onbQuizIncomeHint =>
      'Masalan: ish joyidan maosh ma\'lumotnomasi (my.gov.uz) yoki tadbirkorlik va soliq hujjatlari. Elchixona ota-ona hujjatlarini so\'raydi.';

  @override
  String onbWelcomeCallTimer(String minutes) {
    return '$minutes daqiqada operatorimiz bog\'lanadi';
  }

  @override
  String onbResultStepLanguagePrep(String level) {
    return 'TOPIK $level sertifikatiga tayyorgarlik';
  }

  @override
  String onbResultStepLanguagePrepEnglish(String level) {
    return 'TOPIK $level yoki IELTS 5.5 sertifikatiga tayyorgarlik';
  }

  @override
  String onbResultStepDeposit(String low, String high, String months) {
    return 'Talaba nomiga KDB depozit ochish: $low–$high, kamida $months oy';
  }

  @override
  String get onbResultStepParentsDocs =>
      'Ota-onaning daromad yoki mulk hujjatlarini tayyorlash (my.gov.uz)';

  @override
  String get onbResultPathEnglishTrack => 'Ingliz tilidagi dastur';

  @override
  String get onbResultPathEnglishTrackNote =>
      'IELTS 5.5 bilan koreys tili talab qilinmaydigan dasturga hujjat topshirish.';

  @override
  String get onbResultPathDeposit => 'KDB depozitni tayyorlash';

  @override
  String onbResultPathDepositNote(String low, String high, String months) {
    return 'Talaba nomiga $low–$high, kamida $months oy — viza uchun majburiy.';
  }

  @override
  String get onbResultPathParentsDocs => 'Ota-ona hujjatlari';

  @override
  String get onbResultPathParentsDocsNote =>
      'Rasmiy ish, biznes yoki mulk hujjati — elchixona shularni so\'raydi.';

  @override
  String get catalogGuestUniTitle => 'Mehmon universitet';

  @override
  String get catalogGuestUniWhere => 'Hozir O\'zbekistonda';

  @override
  String get catalogGuestUniBadge => 'Delegatsiya Samarqandda';

  @override
  String get catalogAiResultsTitle => 'Natijalar';

  @override
  String get catalogAiSearching => 'Sun\'iy intellekt qidirmoqda…';

  @override
  String catalogAiFields(String fields) {
    return 'Yo\'nalishlar: $fields';
  }

  @override
  String fdIntakeLabel(String season) {
    return '$season qabuli';
  }

  @override
  String get fdSearchHint => 'Universitet qidiring';

  @override
  String get fdCellLanguage => 'Til talabi';

  @override
  String get fdCellDeadline => 'Muddat';

  @override
  String get fdAdmissionUnknown => 'Qabul ?%';

  @override
  String fdCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get fdBannerUniversities => 'universitet';

  @override
  String get fdBannerSubtitle => 'Yo\'nalish · shahar · TOPIK bo\'yicha';

  @override
  String get fdSkip => 'O\'tkazib yuborish';

  @override
  String get fdSave => 'Saqlash';

  @override
  String get fdPrevious => 'Oldingi';

  @override
  String get fdNext => 'Keyingi';

  @override
  String get fdNavUniversities => 'Universitetlar';

  @override
  String get fdNavMap => '360° xarita';

  @override
  String get fdNavPrepare => 'Tayyorgarlik';

  @override
  String get fdPrepareEyebrow => 'Universitetga';

  @override
  String get fdPrepareTitle => 'tayyorgarlik';

  @override
  String fdPrepareStudyPlanSteps(int done, int total) {
    return '$done / $total bosqich';
  }

  @override
  String get fdPrepareStudyPlanTitle => 'Study Plan tayyorlash';

  @override
  String get fdPrepareStudyPlanBody =>
      'O\'quv rejangizni 4 bosqichda yozing, Hanguk AI fikr-mulohaza beradi.';

  @override
  String get fdPrepareNew => 'Yangi';

  @override
  String fdPrepareInterviewDone(int n) {
    return '$n ta mashq';
  }

  @override
  String get fdPrepareInterviewTitle => 'Suhbatga tayyorgarlik';

  @override
  String get fdPrepareInterviewBody =>
      'Hanguk AI intervyuer bilan 8 ta savolni ovozli mashq qiling.';

  @override
  String get fdPrepareAskTitle => 'Hanguk AI ga savol bering';

  @override
  String get fdPrepareAskBody => 'Hujjatlar, viza, yotoqxona haqida';

  @override
  String get fdRecentSearches => 'So\'nggi qidiruvlar';

  @override
  String fdCountTa(int count) {
    return '$count ta';
  }

  @override
  String get fdPopularCities => 'Mashhur shaharlar';

  @override
  String get fdFieldIt => 'IT';

  @override
  String get fdFieldBusiness => 'Biznes';

  @override
  String get fdFieldEngineering => 'Muhandislik';

  @override
  String get fdFieldMedicine => 'Tibbiyot';

  @override
  String get fdFieldDesign => 'Dizayn';

  @override
  String get fdFieldTourism => 'Turizm';

  @override
  String get fdFieldEducation => 'Pedagogika';

  @override
  String get fdRegionSeoul => 'Seul';

  @override
  String get fdOther => 'Boshqa';

  @override
  String get fdFilterTitleLead => 'Qanday universitet';

  @override
  String get fdFilterTitleMark => 'kerak?';

  @override
  String get fdSectionField => 'Yo\'nalish';

  @override
  String get fdSectionCity => 'Shahar';

  @override
  String get fdSectionDegree => 'Daraja';

  @override
  String get fdSectionTopik => 'Qabul uchun TOPIK talabi';

  @override
  String get fdAny => 'Farqi yo\'q';

  @override
  String get fdTopikNone => 'Talab yo\'q';

  @override
  String get fdSectionFee => 'Kontrakt / semestr';

  @override
  String fdFeeUpTo(String amount) {
    return '$amount gacha';
  }

  @override
  String get fdSectionType => 'Turi';

  @override
  String fdShowUniversities(int count) {
    return '$count ta universitetni ko\'rish →';
  }

  @override
  String get fdMatchingUniversities => 'ta mos universitet';

  @override
  String fdOfTotal(int total) {
    return '$total tadan';
  }

  @override
  String get fdSegLow => 'Past';

  @override
  String get fdSegMid => 'O\'rta';

  @override
  String get fdSegGood => 'Yaxshi';

  @override
  String get fdSegHigh => 'Yuqori';

  @override
  String get fdSegVeryHigh => 'Juda yuqori';

  @override
  String get fdAssessTitleLead => 'Koreaga keta olamanmi';

  @override
  String get fdAssessTitleMark => 'o\'zi?';

  @override
  String get fdAssessTopik => 'Koreys tilim (TOPIK)';

  @override
  String get fdAssessGpa => 'Attestat bahosi';

  @override
  String get fdAssessBank => 'Bank hisobi (D-2)';

  @override
  String fdAssessBankNeed(String amount) {
    return '$amount talab';
  }

  @override
  String fdMln(int n) {
    return '₩$n mln';
  }

  @override
  String get fdLanguageCourse => 'Til kursi';

  @override
  String get fdAssessRefused => 'Avval viza rad etilganmi?';

  @override
  String get fdNo => 'Yo\'q';

  @override
  String get fdYes => 'Ha';

  @override
  String get fdAssessSeeReport => 'Hisobotni ko\'rish →';

  @override
  String fdAssessAdmissionCount(int n) {
    return 'Qabul · $n ta universitet';
  }

  @override
  String get fdVisa => 'Viza';

  @override
  String fdAssessTopikHint(int level, String uni, String word) {
    return 'TOPIK $level → $uni qabuli «$word» bo\'ladi';
  }

  @override
  String get fdReportNameError => 'Ismingizni yozing';

  @override
  String get fdReportPhoneError => 'Telefon raqamini to\'liq yozing';

  @override
  String get fdReportNetworkError =>
      'Yuborib bo\'lmadi. Internetni tekshirib, qayta urinib ko\'ring.';

  @override
  String get fdShare => 'Ulashish';

  @override
  String get fdVerdictYes => 'HA';

  @override
  String get fdVerdictMaybe => 'BALKI';

  @override
  String get fdVerdictNotYet => 'HOZIRCHA YO\'Q';

  @override
  String get fdVerdictYesNote =>
      'Ko\'rsatkichlaringiz yetarli — hujjatlarni boshlash mumkin.';

  @override
  String get fdVerdictMaybeNote =>
      'Bir-ikki ko\'rsatkichni ko\'tarsangiz, javob «HA» bo\'ladi.';

  @override
  String get fdVerdictNotYetNote =>
      'Hozircha ko\'rsatkichlar yetmaydi — quyidagilardan boshlang.';

  @override
  String get fdReportFixesTitle => 'Nima qilish kerak';

  @override
  String get fdReportAdmission => 'Universitet qabul';

  @override
  String fdReportOpenOf(int total, int open) {
    return '$total tadan $open tasi ochiq';
  }

  @override
  String get fdReportVisa => 'D-2 viza';

  @override
  String get fdReportStudy => 'Koreada o\'qish';

  @override
  String fdFixBank(String amount) {
    return 'Bank hisobini $amount qilish';
  }

  @override
  String fdFixTopik(int level) {
    return 'TOPIK $level darajaga chiqish';
  }

  @override
  String fdGainVisa(int n) {
    return 'viza +$n%';
  }

  @override
  String fdGainAdmission(int n) {
    return 'qabul +$n%';
  }

  @override
  String get fdReportFormLead => 'Hisobotni';

  @override
  String get fdReportFormFree => 'bepul';

  @override
  String get fdReportFormTail => 'yuboramiz';

  @override
  String get fdReportName => 'Ism va familiya';

  @override
  String get fdReportSend => 'Yuborish';

  @override
  String get fdSentThanks => 'Rahmat';

  @override
  String fdSentBody(String phone) {
    return 'Hisobot $phone raqamiga yuborildi. Konsultantingiz 24 soat ichida qo\'ng\'iroq qiladi.';
  }

  @override
  String get fdSentMeanwhile => 'Shu orada';

  @override
  String get fdSentDocsTitle => 'Hujjatlar ro\'yxati';

  @override
  String fdSentDocsBody(String uni, int count) {
    return '$uni uchun $count ta hujjat';
  }

  @override
  String fdSentTopikTitle(int level) {
    return 'TOPIK $level ga tayyorlanish';
  }

  @override
  String get fdSentBack => 'Universitetlarga qaytish';

  @override
  String get fdSentConsultant => 'Sizning konsultantingiz';

  @override
  String get fdSentCall => 'Qo\'ng\'iroq';

  @override
  String get fdUniTuitionSem => 'Kontrakt / sem';

  @override
  String get fdUniTuitionYear => 'Kontrakt / yil';

  @override
  String get fdUniDeadline => 'Hujjat muddati';

  @override
  String fdUniFacultiesSummary(int faculties, int majors) {
    return '$faculties ta fakultet · $majors yo\'nalish';
  }

  @override
  String fdUniAllMajors(int count) {
    return 'Barcha $count ta yo\'nalish →';
  }

  @override
  String get fdSaved => 'Saqlangan';

  @override
  String get fdUniCta => 'Koreaga keta olamanmi o\'zi?';

  @override
  String fdResultsMatching(int count) {
    return '$count ta mos universitet';
  }

  @override
  String get fdResultsBestFirst => 'eng mosi tepada';

  @override
  String get fdSlotDropHere => 'Shu yerga';

  @override
  String fdSlotNumber(int n) {
    return '$n-slot';
  }

  @override
  String get fdSlotEmpty => 'bo\'sh';

  @override
  String get fdAddToSlot => 'Slotga qo\'shish';

  @override
  String get fdRemoveFromSlot => 'Slotdan olish';

  @override
  String fdInSlot(int n) {
    return '✓ $n-slotda';
  }

  @override
  String get fdSlotsFull => 'Uchala slot band. Avval bittasini bo\'shating.';

  @override
  String get fdBestThreeTitle => 'Eng yaxshi 3 tasini tanlang';

  @override
  String fdBestThreeBody(int count) {
    return '$count tadan — ikkitadan solishtirib';
  }

  @override
  String get fdDuelTitleLead => 'Eng yaxshi';

  @override
  String get fdDuelTitleMark => '3 tasi';

  @override
  String fdDuelCompared(int count) {
    return '$count ta solishtirildi';
  }

  @override
  String get fdOr => 'YOKI';

  @override
  String get fdDuelLegend => '= chempion, slotga tushadi';

  @override
  String get fdDuelPick => 'Shuni tanlash';

  @override
  String get fdChosenTitleMark => 'Ajoyib';

  @override
  String get fdChosenTitleTail => 'tanlov!';

  @override
  String get fdChosenBodyThree =>
      'Uchta universitetingiz tayyor. Qaysi biri sizga ochiq — hozir bilib olamiz.';

  @override
  String fdChosenBody(int count) {
    return '$count ta universitetingiz tayyor. Qaysi biri sizga ochiq — hozir bilib olamiz.';
  }

  @override
  String get fdChosenNext => 'Endi eng muhim savol';

  @override
  String get fdChosenAdmission => 'Shu univerlarga kira olamanmi o\'zi?';

  @override
  String get fdChosenVisa => 'Vizam chiqadimi o\'zi?';

  @override
  String get fdChosenEmpty =>
      'Slotlar hali bo\'sh. Natijalardan universitet qo\'shing.';

  @override
  String get fdCompareTitle => 'Taqqoslash';

  @override
  String fdCompareCount(int count) {
    return '$count ta universitet';
  }

  @override
  String get fdCompareCity => 'Shahar';

  @override
  String get fdCompareType => 'Turi';

  @override
  String get fdCompareAdmission => 'Qabul';

  @override
  String get fdSavedTitle => 'Saqlanganlar';

  @override
  String get fdSavedCompareThree => 'Uchalasini taqqoslash';

  @override
  String get fdSavedCompareTwo => 'Ikkalasini taqqoslash';

  @override
  String get fdSavedCompareBody => 'Narx, til talabi, muddat yonma-yon';

  @override
  String get fdSavedEmpty =>
      'Hali hech narsa saqlanmagan. Bosh oynada kartani o\'ngga suring yoki ♡ ni bosing.';

  @override
  String get fdUnsave => 'Saqlanganlardan olib tashlash';

  @override
  String get fdOddsLead => 'Qabul ehtimolim';

  @override
  String get fdStampSave => 'SAQLASH';

  @override
  String get fdStampSkip => 'O\'TKAZISH';

  @override
  String get fdSwipeHint => 'Surib ko\'ring';

  @override
  String get fdQsRanking => 'jahon reytingi';

  @override
  String get fdPerSemShort => '/ sem';

  @override
  String get fdPerYearShort => '/ yil';

  @override
  String get fdCodeTitleLead => 'Mijoz';

  @override
  String get fdCodeTitleMark => 'kodingiz';

  @override
  String get fdCodeBody =>
      'Konsultantingiz bergan 8 belgili kodni kiriting — arizangiz holati ochiladi.';

  @override
  String get fdCodeSubmit => 'Kirish';

  @override
  String get fdCodeNoCode => 'Kod yo\'qmi? Bepul konsultatsiya:';

  @override
  String fdCodeCell(int n) {
    return 'Kodning $n-belgisi';
  }

  @override
  String fdMapKicker(int count) {
    return 'Koreya bo\'ylab · $count universitet';
  }

  @override
  String get fdMapTitleMark => 'xarita';

  @override
  String get fdMapLabel => 'KOREYA · 대한민국';

  @override
  String fdMapPin(String city, int count) {
    return '$city: $count ta universitet';
  }

  @override
  String get fdMapZoomIn => 'Kattalashtirish';

  @override
  String get fdMapZoomOut => 'Kichiklashtirish';

  @override
  String get fdMapOpen360 => '360° ko\'rinish';

  @override
  String get fdMapEmpty => 'Bu filtr bo\'yicha universitet topilmadi.';

  @override
  String fdMapCardOf(int n, int total) {
    return '$n / $total';
  }

  @override
  String get fdNavApplication => 'Arizam';

  @override
  String get fdNavDocuments => 'Hujjatlar';

  @override
  String get fdJourneyTitle => 'Ariza jarayoni';

  @override
  String get fdJourneyCurrent => 'Hozirgi bosqich';

  @override
  String fdJourneyNext(String stage) {
    return 'Keyingi bosqich: $stage';
  }

  @override
  String get fdJourneyDone => 'Barcha bosqichlar tugadi';

  @override
  String get fdJourneyWaiting =>
      'Konsultant arizangizni tasdiqlashi kutilmoqda';

  @override
  String get fdJourneyEmpty => 'Hali ariza yo\'q';

  @override
  String get fdJourneyEmptyBody =>
      'Konsultant universitetni arizangizga biriktirgach, jarayon shu yerda ko\'rinadi.';

  @override
  String get fdJourneyBrowse => 'Universitetlarni ko\'rish';

  @override
  String get fdJourneyRoom => 'Universitet xonasi';

  @override
  String get fdConsultantRole => 'Konsultant · savollaringizga javob beradi';

  @override
  String get fdDocsTitle => 'Hujjatlarim';

  @override
  String get fdDocsAccepted => 'Qabul qilingan hujjatlar';

  @override
  String fdDocsNeedMore(int n) {
    return 'Yana $n ta kerak';
  }

  @override
  String fdDocsUnderReview(int n) {
    return '$n tasi tekshirilmoqda';
  }

  @override
  String get fdDocsAllAccepted => 'Hammasi qabul qilindi';

  @override
  String get fdDocAccepted => 'Qabul qilindi';

  @override
  String get fdDocNeeded => 'Kerak';

  @override
  String get fdDocReview => 'Tekshirilmoqda';

  @override
  String get fdDocUpload => 'Yuklash';

  @override
  String get fdDocView => 'Ko\'rish';

  @override
  String get fdDocRemove => 'O\'chirish';

  @override
  String get accountMoreLabel => 'Boshqa bo\'limlar';

  @override
  String get fdPlanTitle => 'Study Plan';

  @override
  String get fdPlanStepGoal => 'Maqsad';

  @override
  String get fdPlanStepKorea => 'Nega Koreya';

  @override
  String get fdPlanStepUni => 'Nega bu universitet';

  @override
  String get fdPlanStepFuture => 'Kelajak rejasi';

  @override
  String fdPlanStepOf(int n, int total) {
    return '$n-bosqich · $total tadan';
  }

  @override
  String get fdPlanQ1Head => 'Sizning';

  @override
  String get fdPlanQ1Mark => 'maqsadingiz?';

  @override
  String get fdPlanQ1Hint =>
      '3–5 jumla. Nimani o\'rganmoqchisiz va bu sizga nima uchun kerak? Aniq yozing.';

  @override
  String get fdPlanQ2Head => 'Nega aynan';

  @override
  String get fdPlanQ2Mark => 'Koreya?';

  @override
  String get fdPlanQ2Hint =>
      '3–5 jumla. Shaxsiy sabab yozing: oila, kasb, til, tajriba. Umumiy gaplardan qoching.';

  @override
  String get fdPlanQ3Head => 'Nega aynan bu';

  @override
  String get fdPlanQ3Mark => 'universitet?';

  @override
  String get fdPlanQ3Hint =>
      '3–5 jumla. Universitetning dasturi, laboratoriyasi yoki yo\'nalishi sizga nega mos? Aniq misol keltiring.';

  @override
  String get fdPlanQ4Head => 'O\'qishdan keyingi';

  @override
  String get fdPlanQ4Mark => 'reja?';

  @override
  String get fdPlanQ4Hint =>
      '3–5 jumla. O\'qishdan keyin nima qilasiz: ish, magistratura yoki uyga qaytish? Aniq bosqichlar yozing.';

  @override
  String get fdPlanHintField => 'Shu yerga yozing…';

  @override
  String get fdPlanWarnTitle => 'Muhim: AI yozgan matnni topshirmang';

  @override
  String get fdPlanWarnBody =>
      'Universitetlar AI matnini aniqlaydi. Bu yerda yozganingiz — faqat sizniki. Hanguk AI faqat fikr-mulohaza beradi.';

  @override
  String get fdPlanFeedback => 'Fikr-mulohaza olish';

  @override
  String get fdPlanFeedbackBusy => 'Tahlil qilinmoqda…';

  @override
  String get fdPlanWriteFirst => 'Avval shu bosqichni yozing.';

  @override
  String get fdPlanSheetTitle => 'Hanguk AI fikri';

  @override
  String get fdPlanStrengths => 'Yaxshi tomonlari';

  @override
  String get fdPlanImprove => 'Yaxshilash uchun';

  @override
  String get fdPlanNext => 'Keyingi bosqich';

  @override
  String get fdPlanClose => 'Yopish';

  @override
  String get fdPlanLoadFailed =>
      'Study Plan ochilmadi. Internetni tekshirib, qayta urinib ko\'ring.';

  @override
  String get fdInterviewTitle => 'Suhbat mashqi';

  @override
  String get fdInterviewAi => 'Hanguk AI · intervyuer';

  @override
  String fdInterviewStyle(String university) {
    return '$university qabul komissiyasi uslubida';
  }

  @override
  String get fdInterviewTip =>
      'Aniq va o\'rtacha tezlikda gapiring · 60–90 soniya';

  @override
  String get fdInterviewMute => 'Mikrofonni o\'chirish';

  @override
  String get fdInterviewUnmute => 'Mikrofonni yoqish';

  @override
  String get fdInterviewMuted =>
      'Mikrofon o\'chirilgan — intervyuer sizni eshitmaydi';

  @override
  String get fdCodeScan => 'QR kodni skanerlash';

  @override
  String get fdScanTitle => 'QR kodni skanerlang';

  @override
  String get fdScanHint =>
      'Konsultantingiz bergan QR kodni ramka ichiga keltiring';

  @override
  String get fdScanNoCode =>
      'Bu QR kodda mijoz kodi topilmadi. Kodni qo\'lda kiriting.';

  @override
  String get fdScanNoCamera =>
      'Kameraga ruxsat berilmagan. Telefon sozlamalaridan ruxsat bering yoki kodni qo\'lda kiriting.';

  @override
  String get fdScanFailed => 'Kamera ochilmadi. Kodni qo\'lda kiriting.';

  @override
  String get fdPlanDictate => 'Ovoz bilan yozish';

  @override
  String get fdPlanDictateStop => 'Yozishni to\'xtatish';

  @override
  String get fdPlanListening => 'Tinglayapman… gapiring';

  @override
  String get fdPlanDictateUnavailable =>
      'Bu telefonda ovozni matnga aylantirish ishlamadi. Mikrofon ruxsatini tekshiring.';

  @override
  String get ucTitle => 'Universitet tanlovi';

  @override
  String get ucSubtitle => 'Konsultantingiz siz uchun tanlagan universitetlar';

  @override
  String get ucNeedsAnswerTitle => 'Tasdiqlashingiz kerak';

  @override
  String get ucNeedsAnswerBody =>
      'Har bir universitetni ko\'rib chiqib \"Roziman\" yoki \"O\'zgartirish so\'rayman\" ni bosing.';

  @override
  String ucRank(int rank) {
    return '$rank-TANLOV';
  }

  @override
  String get ucPartner => 'Hamkor';

  @override
  String get ucStatusOffered => 'Javobingiz kutilmoqda';

  @override
  String get ucStatusAccepted => 'Konsultant tasdiqlamoqda';

  @override
  String get ucStatusChangeRequested => 'O\'zgartirish so\'raldi';

  @override
  String get ucStatusPartner => 'Hamkor — javob shart emas';

  @override
  String get ucStatusConfirmed => 'Biriktirildi';

  @override
  String get ucConfirmedNote =>
      'Yakuniy tasdiqlandi — endi ariza tayyorlanmoqda.';

  @override
  String get ucChangeSentNote =>
      'Konsultantingiz tez orada boshqa universitet taklif qiladi.';

  @override
  String get ucFitOk => 'Balingiz mos';

  @override
  String get ucFitGap => 'Bal talabdan past';

  @override
  String ucDeadline(String date) {
    return 'Ariza: $date gacha';
  }

  @override
  String ucContract(String amount) {
    return 'Kontrakt: $amount dan';
  }

  @override
  String get ucAccept => 'Roziman';

  @override
  String get ucRequestChange => 'O\'zgartirish so\'rayman';

  @override
  String get ucChangeQuestion =>
      'Nima uchun bu universitet sizga to\'g\'ri kelmaydi?';

  @override
  String get ucReasonCity => 'Shahar to\'g\'ri kelmaydi';

  @override
  String get ucReasonPrice => 'Kontrakt narxi qimmat';

  @override
  String get ucReasonMajor => 'Boshqa yo\'nalish xohlayman';

  @override
  String get ucReasonOther => 'Boshqa sabab';

  @override
  String get ucChangeNote => 'Izoh (ixtiyoriy)';

  @override
  String get ucChangeSend => 'Konsultantga yuborish';

  @override
  String get ucSendError => 'Yuborib bo\'lmadi. Qayta urinib ko\'ring.';

  @override
  String get ucEmpty => 'Konsultantingiz hali universitet taklif qilmadi.';

  @override
  String ucBannerPending(int count) {
    return '$count ta universitet javobingizni kutmoqda';
  }

  @override
  String get ucResultAccepted => 'Qabul qilindingiz 🎓';

  @override
  String get ucResultRejected => 'Qabul qilinmadi';

  @override
  String get ucCongratsTitle => 'Tabriklaymiz!';

  @override
  String ucCongratsBody(int count) {
    return '$count ta universitetga qabul qilindingiz';
  }

  @override
  String get ucFinalRecommended =>
      'Konsultant tavsiyasi: yakuniy universitet shu';

  @override
  String get ucFinalGo => 'Shu universitetga boraman';

  @override
  String get ucFinalChosen => '✓ Siz shu universitetni tanladingiz';

  @override
  String get fdNavAssess => 'QABUL';

  @override
  String get fdNavNeedsClientCode =>
      'Avval mijoz kodi kerak — konsultant SMS yuboradi';

  @override
  String fdListTitle(int count) {
    return 'Sizga mos $count ta';
  }

  @override
  String get fdModeAdmission => 'Qabul %';

  @override
  String get fdModeVisa => 'Viza %';

  @override
  String get fdModeMap => 'Xarita';

  @override
  String get fdBoardMatchLabel => 'MOS UNIVERSITETLAR';

  @override
  String fdOfTotalShort(int total) {
    return '/ $total ta';
  }

  @override
  String get fdBoardVisaTitle => 'VIZA D-2';

  @override
  String get fdBoardVisaSub => 'viza olish imkoni · ';

  @override
  String get fdBoardVisaAsk => 'baholash uchun bosing';

  @override
  String get fdGaugeLow => 'past';

  @override
  String get fdGaugeMid => 'o\'rta';

  @override
  String get fdGaugeHigh => 'yuqori';

  @override
  String get fdBoardStripTitle => 'Hozir mos kelayotganlar';

  @override
  String get fdBoardStripHint => 'bosing → batafsil';

  @override
  String get fdBoardStripEmpty => 'Hech biri mos emas — filtrni yumshating';

  @override
  String get fdUniAdmissionLabel => 'QABUL';

  @override
  String get fdUniNoteHigh => 'Yuqori imkoniyat';

  @override
  String get fdUniNoteReal => 'Real, ishlash kerak';

  @override
  String get fdUniNoteDream => 'Orzu — tavakkal';

  @override
  String get fdUniVisaNote => 'sizga bog\'liq, universitetga emas';

  @override
  String get fdUniAskAssess => 'Baholash uchun bosing →';

  @override
  String get fdUniBoostTitle => 'FOIZNI KO\'TARISH — bosing, natijani ko\'ring';

  @override
  String get fdUniBoostStart =>
      'Baholashni boshlang — foizlar shu yerda chiqadi';

  @override
  String get fdUniBoostApplied => 'Foizlar yangilandi ↑';

  @override
  String fdUniAddPick(int count) {
    return '♥ Tanlovga qo\'shish · $count/3';
  }

  @override
  String fdUniInPick(int count) {
    return '✓ Tanlovda · $count/3';
  }

  @override
  String fdUniPickAdded(int count) {
    return 'Qo\'shildi · $count/3';
  }

  @override
  String fdPickedHint(int count) {
    return '$count ta chempion — endi eng muhim savol.';
  }

  @override
  String get fdPickedVisaTitle => 'UMUMIY VIZA D-2';

  @override
  String fdPickedWithConsultant(int n) {
    return '· konsultant bilan ~$n%';
  }

  @override
  String get fdPickedCta => 'Koreaga keta olamanmi? →';

  @override
  String get fdPickedRemove => 'Olib tashlash';

  @override
  String get fdReportEyebrow => 'KOREAGA KETA OLAMANMI?';

  @override
  String get fdReportHeadYes => 'Ha, real.';

  @override
  String get fdReportHeadMaybe => 'Balki.';

  @override
  String get fdReportHeadNotYet => 'Hozircha yo\'q.';

  @override
  String fdReportJobsLeft(int n) {
    return '$n ta ish qoldi.';
  }

  @override
  String get fdReportBestAdmission => 'ENG YAXSHI QABUL';

  @override
  String get fdReportVisaCard => 'VIZA D-2';

  @override
  String fdReportWithConsultant(int n) {
    return '→ $n% konsultant bilan';
  }

  @override
  String fdReportJobsTitle(int n) {
    return '$n TA ISH';
  }

  @override
  String get fdReportCta => 'Bepul qo\'ng\'iroq olish →';

  @override
  String get fdLeadTitle => 'Konsultant bog\'lanadi';

  @override
  String fdLeadSub(int n) {
    return 'Hisobot va $n ta ish rejasi — konsultantdan bepul. 10 daqiqada qo\'ng\'iroq qiladi.';
  }

  @override
  String get fdLeadHintA => 'Yuborgach SMS da 8 belgili ';

  @override
  String get fdLeadHintB => 'mijoz kodi';

  @override
  String get fdLeadHintC =>
      ' keladi — u bilan ariza va hujjatlar bo\'limlari ochiladi.';

  @override
  String get fdCodeTitle => 'Mijoz kodim bor';

  @override
  String get fdCodeSub => 'Konsultant SMS da yuborgan 8 belgili kod.';

  @override
  String get fdConsultantWrite => 'Yozish';

  @override
  String fdDocsReadyChip(int ready, int total) {
    return '$ready / $total tayyor';
  }

  @override
  String get fdDocsUploadNext => 'Keyingi hujjatni yuklash';

  @override
  String get fdPrepareStudyKicker => 'STUDY PLAN';

  @override
  String get fdPrepareInterviewKicker => 'SUHBAT MASHQI';

  @override
  String get fdPrepareLocked =>
      'Bu bo\'limlar mijoz kodidan keyin to\'liq ochiladi.';

  @override
  String get fdBoardProfileTitle => 'Viza uchun ma\'lumotlaringiz';

  @override
  String get fdBoardProfileHint =>
      'Yuqoridagi viza foizi va ilovadagi barcha foizlar shu javoblarga qarab o\'zgaradi.';

  @override
  String get fdListReportCta => 'Viza hisobotini olish →';

  @override
  String ajSummary(int count, int done) {
    return '$count universitet · $done / 8 bosqich';
  }

  @override
  String ajNearestInterview(int days) {
    return 'Eng yaqin: suhbat · $days kun qoldi';
  }

  @override
  String ajNearestSubmission(int days) {
    return 'Eng yaqin: topshirish · $days kun qoldi';
  }

  @override
  String get ajNearestInterviewToday => 'Eng yaqin: suhbat · bugun';

  @override
  String get ajNearestSubmissionToday => 'Eng yaqin: topshirish · bugun';

  @override
  String get ajPhaseDocuments => 'Hujjat';

  @override
  String get ajPhaseSubmission => 'Topshirish';

  @override
  String get ajPhaseInterview => 'Suhbat';

  @override
  String get ajPhaseAdmission => 'Qabul';

  @override
  String get ajPhaseVisa => 'Viza';

  @override
  String ajChipInterview(String date) {
    return 'Suhbat $date';
  }

  @override
  String get ajChipActionNeeded => 'Sizdan kerak';

  @override
  String get ajChipWaiting => 'Kutilmoqda';

  @override
  String get ajChipAccepted => 'Qabul qilindi';

  @override
  String get ajChipRejected => 'Kirmadi';

  @override
  String get ajChipDone => 'Yakunlandi';

  @override
  String get ajStateDocuments => 'Hujjatlar yig\'ilmoqda';

  @override
  String get ajStatePreparing => 'Topshirishga tayyorlanmoqda';

  @override
  String get ajStateReviewing => 'Hujjatlar tekshirilmoqda';

  @override
  String get ajStateInterview => 'Suhbat bosqichi';

  @override
  String get ajStateResult => 'Natija kutilmoqda';

  @override
  String get ajStateVisa => 'Viza bosqichi';

  @override
  String get ajStateFlight => 'Parvozga tayyorgarlik';

  @override
  String ajLineInterview(String date, String time) {
    return 'Topshirildi · suhbat $date, $time';
  }

  @override
  String ajLineStudyPlan(String date) {
    return 'Study Plan imzongiz kerak · $date gacha';
  }

  @override
  String get ajLineStudyPlanNoDate => 'Study Plan imzongiz kerak';

  @override
  String ajLineReviewing(String date) {
    return 'Universitet tekshirmoqda · javob ~$date';
  }

  @override
  String get ajLineReviewingNoDate => 'Universitet tekshirmoqda';

  @override
  String ajLineSubmitBy(String date) {
    return 'Topshirishga tayyorlanmoqda · $date gacha';
  }

  @override
  String get ajLineDocuments => 'Hujjatlaringiz tayyorlanmoqda';

  @override
  String get ajLineInterviewDone => 'Suhbat o\'tdi · javob kutilmoqda';

  @override
  String get ajLineAccepted => 'Qabul xati keldi';

  @override
  String get ajLineVisaProcess => 'Viza hujjatlari tayyorlanmoqda';

  @override
  String get ajLineVisaWaiting => 'Viza natijasi kutilmoqda';

  @override
  String get ajLineVisaReceived => 'Viza olindi · parvozga tayyorlaning';

  @override
  String get ajLineRejected => 'Bu universitetga qabul bo\'lmadi';

  @override
  String get ajSign => 'Imzolash';

  @override
  String ajDetailKicker(int index, int total) {
    return 'ARIZA · $index / $total';
  }

  @override
  String ajTicketIntake(int year, String semester) {
    return 'HANGUK AIR · $year $semester';
  }

  @override
  String get ajSpring => 'BAHOR';

  @override
  String get ajAutumn => 'KUZ';

  @override
  String ajTicketVisa(String type) {
    return '$type talaba';
  }

  @override
  String get ajTashkent => 'Toshkent';

  @override
  String get ajTicketUniversity => 'UNIVERSITET';

  @override
  String get ajTicketStatus => 'HOLAT';

  @override
  String get ajTicketCountdown => 'KOREAGACHA';

  @override
  String ajDays(int days) {
    return '$days kun';
  }

  @override
  String get ajStatusSignPending => 'Imzo kutilmoqda';

  @override
  String get ajStampsTitle => 'Pasportingizdagi muhrlar';

  @override
  String ajStampsCount(int done) {
    return '$done / 8 bosildi';
  }

  @override
  String get ajStampContract => 'Shartnoma';

  @override
  String get ajStampDocuments => 'Hujjatlar yig\'ish';

  @override
  String get ajStampTranslation => 'Tarjima va apostil';

  @override
  String get ajStampSubmission => 'Universitetga topshirish';

  @override
  String get ajStampInterview => 'Suhbat';

  @override
  String get ajStampAdmission => 'Qabul xati';

  @override
  String ajStampVisa(String type) {
    return 'Viza $type';
  }

  @override
  String get ajStampFlight => 'Parvoz va turar joy';

  @override
  String ajUntil(String date) {
    return '$date gacha';
  }

  @override
  String get ajActionStudyPlan =>
      'Study Plan imzongiz kerak — shundan keyin topshiramiz';

  @override
  String ajOpenUniversity(String name) {
    return '$name — batafsil';
  }

  @override
  String get ajBack => 'Orqaga';

  @override
  String get btField => 'Yo\'nalishni tanlang';

  @override
  String get btCount => 'Mos universitetlar';

  @override
  String get btVisa => 'Viza imkoningiz';

  @override
  String get btList => 'Ro\'yxatni ko\'rish';

  @override
  String get btStrip => 'Sizga mos universitetlar';

  @override
  String get btCity => 'Qaysi shahar?';

  @override
  String get btDegree => 'Qaysi daraja?';

  @override
  String get btTopik => 'Koreys tili darajangiz';

  @override
  String get btIelts => 'IELTS balingiz';

  @override
  String get btFee => 'Kontrakt narxi';

  @override
  String get btType => 'Davlat yoki xususiy';

  @override
  String get btGrant => 'Grant kerakmi?';

  @override
  String get fdSectionIelts => 'Ingliz tilim (IELTS)';

  @override
  String get fdIeltsNoneHint => 'Ingliz tilida o\'qimayman';

  @override
  String fdIeltsHint(String score) {
    return 'Ingliz tilidagi dasturlar — IELTS $score gacha';
  }

  @override
  String get fdSectionGrant => 'Grant / stipendiya';

  @override
  String get fdGrantHint => 'Kontraktdan chegirma';

  @override
  String get fdGrantNone => 'Shart emas';

  @override
  String fdGrantSummary(int pct) {
    return 'Grant $pct%+';
  }

  @override
  String fdTopikHint(String meaning, int level) {
    return '$meaning — TOPIK $level+ ochiladi';
  }

  @override
  String get fdTopikHintNone => 'Darajangizni tanlang';

  @override
  String get fdTopikLevel1 => 'Salomlashish';

  @override
  String get fdTopikLevel2 => 'Oddiy gaplar';

  @override
  String get fdTopikLevel3 => 'Kundalik suhbat';

  @override
  String get fdTopikLevel4 => 'Erkin suhbat';

  @override
  String get fdTopikLevel5 => 'Ilmiy matnlar';

  @override
  String get fdTopikLevel6 => 'Ona tilidek';

  @override
  String fdCodeSms(String bold) {
    return 'Konsultant SMS da yuborgan $bold kod';
  }

  @override
  String get fdCodeEight => '8 belgili';

  @override
  String get fdCodeUnlocks => 'Kod bilan ochiladi';

  @override
  String get fdCodeChat => 'Konsultant chati';

  @override
  String get fdCodeScanShort => 'QR skanerlash';

  @override
  String get fdCodeNone => 'Kod yo\'q';

  @override
  String get fdCodeFreeConsult => 'Bepul konsultatsiya';

  @override
  String get uaTitle => 'Kirish ehtimoli';

  @override
  String get uaCity => 'Shahar';

  @override
  String get uaAskTitle =>
      'Bu universitetga kirish ehtimolingizni bilmoqchimisiz?';

  @override
  String get uaAskBody =>
      '12 ta savol + Study Plan + test suhbat · taxminan 3 daqiqa. Foiz, aniqlik va oshirish yo\'llari oxirida chiqadi.';

  @override
  String get uaAskStart => 'Baholashni boshlash →';

  @override
  String get uaImpactNone => 'ta\'sir yo\'q';

  @override
  String get uaSecAcademic => 'Akademik';

  @override
  String get uaSecLanguage => 'Til';

  @override
  String get uaSecDocuments => 'Hujjatlar to\'plami';

  @override
  String get uaSecTests => 'Baholash testlari';

  @override
  String get uaTestsCount => 'natija foizga kiradi';

  @override
  String get uaTestsBadge => '+ aniqlik';

  @override
  String get uaTestsHint =>
      'Testlarni topshirsangiz, kirish ehtimolingiz aniqroq hisoblanadi';

  @override
  String get uaNo => 'Yo\'q';

  @override
  String get uaHave => 'Bor';

  @override
  String get uaQDegree => 'Qaysi darajaga topshirasiz';

  @override
  String get uaDegLanguage => 'Til kursi (D-4)';

  @override
  String get uaDegBachelor => 'Bakalavr';

  @override
  String get uaDegMaster => 'Magistr';

  @override
  String get uaQGpa => 'Attestat / diplom o\'rtacha bali';

  @override
  String get uaQGap => 'Bitirgandan keyin o\'tgan vaqt';

  @override
  String get uaGap0 => '0 yil';

  @override
  String get uaGap1 => '1 yil';

  @override
  String get uaGap2 => '2 yil';

  @override
  String get uaGap3 => '3+ yil';

  @override
  String get uaQExperience => 'Tanlagan yo\'nalish bo\'yicha tajriba';

  @override
  String get uaExpCourse => 'Kurs / to\'garak';

  @override
  String get uaExpProject => 'Loyiha';

  @override
  String get uaExpWork => 'Ish tajribasi';

  @override
  String get uaQOlympiad => 'Olimpiada / musobaqa yutuqlari';

  @override
  String get uaOlSchool => 'Maktab';

  @override
  String get uaOlNational => 'Respublika';

  @override
  String get uaOlInternational => 'Xalqaro';

  @override
  String get uaQTopik => 'TOPIK darajasi';

  @override
  String get uaQTopikCert => 'TOPIK sertifikati';

  @override
  String get uaCertOld => '2 yildan eski';

  @override
  String get uaCertFresh => 'Amalda (2 yilgacha)';

  @override
  String get uaQIelts => 'Ingliz tili (IELTS)';

  @override
  String get uaQMotivation => 'Motivatsiya xati';

  @override
  String get uaMotDraft => 'Qoralama';

  @override
  String get uaMotReady => 'Tayyor';

  @override
  String get uaQRecommendation => 'Tavsiyanoma (o\'qituvchidan)';

  @override
  String get uaQPortfolio => 'Portfolio (dizayn, san\'at, loyiha)';

  @override
  String get uaQActivity => 'Qo\'shimcha faoliyat';

  @override
  String get uaActVolunteer => 'Ko\'ngilli ish';

  @override
  String get uaActSportArt => 'Sport / san\'at';

  @override
  String get uaActLeader => 'Tashkilot rahbari';

  @override
  String get uaTestPlan => 'Study Plan testi';

  @override
  String get uaTestTalk => 'Suhbat testi';

  @override
  String get uaTestStart => 'Boshlash';

  @override
  String get uaTestTaken => 'Topshirildi · bir marta topshiriladi';

  @override
  String get uaTestsNeedCode =>
      'Testlar mijoz kodi bilan ochiladi — konsultant SMS yuboradi';

  @override
  String get uaResultTitle => 'Kirish ehtimolingiz';

  @override
  String get uaAccuracyLow => 'Aniqlik: past — testlar hali topshirilmagan';

  @override
  String get uaAccuracyMid => 'Aniqlik: o\'rta — bitta test topshirilgan';

  @override
  String get uaAccuracyHigh => 'Aniqlik: yuqori — ikkala test topshirilgan';

  @override
  String get uaInterviewFailed =>
      'Suhbat 60 balldan past — haqiqiy qabulda ham bu bosqichdan o\'tib bo\'lmaydi.';

  @override
  String get uaWays => 'OSHIRISH YO\'LLARI';

  @override
  String get uaWayMotivation => 'Motivatsiya xatini tayyorlang';

  @override
  String get uaWayRecommendation => 'Tavsiyanoma oling';

  @override
  String get sptQ1 => 'Nega aynan shu universitet va shu yo\'nalish?';

  @override
  String get sptQ2 => 'Koreyada nimani va qanday o\'qiysiz?';

  @override
  String get sptQ3 => 'Bitirgandan keyin nima qilasiz?';

  @override
  String get sptHint => 'Koreys yoki ingliz tilida yozing';

  @override
  String get sptSubmit => 'Tekshirishga yuborish';

  @override
  String get sptChecking => 'Sun\'iy intellekt tekshirmoqda…';

  @override
  String get sptError =>
      'Tekshirib bo\'lmadi. Internetni tekshirib, qayta yuboring.';

  @override
  String get sptResultTitle => 'STUDY PLAN BALI';

  @override
  String get sptMotivation => 'Motivatsiya va yo\'nalishni bilish';

  @override
  String get sptPlan => 'O\'qish rejasi';

  @override
  String get sptCareer => 'Bitirgandan keyingi reja';

  @override
  String get sptLanguage => 'Til va yozuv';

  @override
  String get sptStrengths => 'Kuchli tomonlar';

  @override
  String get sptImprovements => 'Yaxshilash kerak';

  @override
  String get sptDone => 'Tayyor';

  @override
  String uaImpactUp(int n) {
    return 'qabul +$n%';
  }

  @override
  String uaImpactDown(int n) {
    return 'qabul −$n%';
  }

  @override
  String uaGpaValue(String value) {
    return '$value / 5';
  }

  @override
  String uaTestMeta(String name, int questions, int minutes) {
    return '$name uchun · $questions savol · $minutes daqiqa · 1 urinish';
  }

  @override
  String uaTestScore(int n) {
    return '$n/100';
  }

  @override
  String uaWayTopik(int level) {
    return 'TOPIK $level ga chiqing';
  }

  @override
  String sptIntro(String name, int minutes) {
    return '$name uchun 3 ta savolga javob yozing. Vaqt — $minutes daqiqa, test faqat bir marta topshiriladi. Vaqt tugasa, yozilgani yuboriladi.';
  }

  @override
  String get vzTitle => 'Vizam';

  @override
  String get vzTitleMark => 'chiqadimi?';

  @override
  String get vzYes => 'Ha';

  @override
  String get vzOne => 'Bitta';

  @override
  String get vzTwoPlus => 'Ikki va ko\'p';

  @override
  String get vzSecEducation => 'Ta\'lim';

  @override
  String get vzSecMoney => 'Moliya';

  @override
  String get vzSecHistory => 'Tarix';

  @override
  String get vzSecPrep => 'Tayyorgarlik';

  @override
  String get vzQEducation => 'Oxirgi ma\'lumotingiz';

  @override
  String get vzEduSchool => 'Maktab (11-sinf)';

  @override
  String get vzEduCollege => 'Kollej / litsey';

  @override
  String get vzQAge => 'Yosh';

  @override
  String get vzQIncome => 'Ota-onangizning yillik daromadi';

  @override
  String get vzIncome0 => '< \$5 000';

  @override
  String get vzIncome1 => '\$5–10 ming';

  @override
  String get vzIncome2 => '\$10–20 ming';

  @override
  String get vzIncome3 => '\$20 ming+';

  @override
  String get vzQIncomeDocumented =>
      'Daromad rasmiy hujjatlangan (ish haqi, soliq, biznes)';

  @override
  String get vzQSponsor => 'Sponsor kim';

  @override
  String get vzSponsorSelf => 'O\'zim';

  @override
  String get vzSponsorParents => 'Ota-onam';

  @override
  String get vzSponsorRelative => 'Boshqa qarindosh';

  @override
  String get vzQRelationDoc => 'Qarindoshlik hujjati (apostil bilan)';

  @override
  String get vzQStability => 'Daromad necha vaqtdan beri barqaror';

  @override
  String get vzStable0 => '< 6 oy';

  @override
  String get vzStable1 => '6–12 oy';

  @override
  String get vzStable2 => '1–3 yil';

  @override
  String get vzStable3 => '3 yil+';

  @override
  String get vzQProperty =>
      'Ota-onangiz nomida ko\'chmas mulk bormi (uy, kvartira, yer)';

  @override
  String get vzQCar => 'Ota-onangiz nomida avtomobil bormi';

  @override
  String get vzQBusiness =>
      'Ota-onangizning biznesi / ro\'yxatdan o\'tgan kompaniyasi bormi';

  @override
  String get vzBusinessIp => 'Yakka tartibda (IP)';

  @override
  String get vzBusinessLlc => 'Kompaniya (MChJ)';

  @override
  String get vzQRefused => 'Oldin viza rad etilganmi';

  @override
  String get vzQKoreaBefore => 'Koreyada oldin bo\'lganmisiz';

  @override
  String get vzKoreaOnTime => 'Ha, muddatida qaytganman';

  @override
  String get vzKoreaOverstay => 'Muddatdan oshganman';

  @override
  String get vzQIllegalRelatives =>
      'Yaqin qarindoshlaringizdan Janubiy Koreyada noqonuniy (nelegal) bo\'lganlar bormi';

  @override
  String get vzQLegalRelatives =>
      'Koreyada qonuniy yashovchi qarindoshlaringiz bormi';

  @override
  String get vzQStudyPlan => 'Study Plan (o\'qish rejasi)';

  @override
  String get vzQInterview => 'Suhbatga tayyorgarlik';

  @override
  String get vzInterviewSelf => 'O\'zim mashq qildim';

  @override
  String get vzInterviewAi => 'Hanguk AI bilan 3+ marta';

  @override
  String get vzBandHigh => 'Yuqori imkon';

  @override
  String get vzBandHighHint => 'hujjatlarni tayyorlang';

  @override
  String get vzBandMid => 'O\'rtacha imkon';

  @override
  String get vzBandMidHint => 'ishlash kerak';

  @override
  String get vzBandLow => 'Past imkon';

  @override
  String get vzBandLowHint => 'ko\'p ishlash kerak';

  @override
  String get vzTourGauge =>
      'Viza ehtimolingiz — javoblaringizga qarab o\'zgaradi';

  @override
  String get vzTourEducation => 'Ta\'lim: daraja, ball, yosh';

  @override
  String get vzTourLanguage => 'Til: TOPIK va IELTS';

  @override
  String get vzTourMoney => 'Moliya: elchixona eng ko\'p shuni tekshiradi';

  @override
  String get vzTourHistory => 'Tarix: oldingi vizalar va qarindoshlar';

  @override
  String get vzTourPrep => 'Tayyorgarlik: Study Plan, suhbat, xatlar';

  @override
  String get vzTourReplay => 'Yo\'riqnomani qayta ko\'rish';

  @override
  String uaVisaUp(int n) {
    return 'viza +$n%';
  }

  @override
  String uaVisaDown(int n) {
    return 'viza −$n%';
  }

  @override
  String vzAgeValue(int n) {
    return '$n yosh';
  }

  @override
  String vzWithConsultant(int n) {
    return 'konsultant bilan ~$n%';
  }

  @override
  String get tuHero => 'Universitet: nomi, shahri va narxi';

  @override
  String get tuFacts => 'Shahar, kontrakt, til talabi va hujjat muddati';

  @override
  String get tuAsk => 'Bu yerdan kirish ehtimolingizni bilasiz';

  @override
  String get tuPick => 'Yoqsa — tanlovga qo\'shing, 3 tagacha';

  @override
  String get taAcademic => 'Akademik: har javob qabulga ta\'sirini ko\'rsatadi';

  @override
  String get taLanguage => 'Til: TOPIK va IELTS';

  @override
  String get taDocuments => 'Hujjatlar: xat, tavsiyanoma, portfolio';

  @override
  String get taTests => 'Testlar: Study Plan va suhbat — bir marta';

  @override
  String get taResult => 'Natija: foiz va uni oshirish yo\'llari';

  @override
  String get fdCodeBannerTitle => 'Bu bo\'lim Hanguk ichki talabalari uchun';

  @override
  String get fdCodeBannerBody =>
      'Bizning talabamizga aylaning va barcha imkoniyatlardan foydalaning: Tayyorgarlik, Arizam va Hujjatlar bo\'limlari to\'liq ochiladi.';

  @override
  String get fdCodeTelegram => 'Telegramda admin bilan yozishish';

  @override
  String get fdCodeSmsFrom => 'SMS · Hanguk';

  @override
  String get fdCodeYours => 'Mijoz kodingiz:';

  @override
  String get fdCodePaste => 'qo\'yish →';

  @override
  String get fdPrepareNeedsCode =>
      'Tayyorgarlik — Premium va No-Risk mijozlar uchun. Kodingiz bo\'lsa kiriting';

  @override
  String get fdGrantOrder => 'avval ball → keyin grant';

  @override
  String get fdGrantStepScores => '1 · BALLARINGIZ';

  @override
  String get fdGrantStepWanted => '2 · KERAKLI GRANT';

  @override
  String get fdGrantAny => 'Shart emas';

  @override
  String get fdSectionCityMap => 'Shahar · xaritadan tanlang';

  @override
  String get fdAllRegions => 'Hammasi';

  @override
  String get fdRegionGangwonPlus => 'Gangwon+';

  @override
  String fdGrantAtLeast(int n) {
    return 'Kamida $n%';
  }

  @override
  String get ulTitle => 'Universitetlar';

  @override
  String get ulSearchHint => 'Nom, yo\'nalish, shahar';

  @override
  String get ulPrivate => 'Xususiy universitet';

  @override
  String get ulState => 'Davlat universiteti';

  @override
  String get ulNoRequirement => 'Talab yo\'q';

  @override
  String get fltTitle => 'Filtr';

  @override
  String get fltAllFields => 'Barchasi';

  @override
  String get fltFeeSem => 'Kontrakt / semestr';

  @override
  String ulCount(int n) {
    return '$n ta';
  }

  @override
  String ulSubtitle(int n) {
    return '$n ta universitet · kartani bosing';
  }

  @override
  String fltCount(int n) {
    return 'MOS UNIVERSITETLAR · $n TADAN';
  }

  @override
  String get vzReport => 'Hisobotni ko\'rish →';

  @override
  String get uaTestsUnavailable =>
      'Test hozircha ochilmadi — internetni tekshirib, qayta urinib ko\'ring';

  @override
  String get tuGrants => 'TOPIK yoki IELTS natijangizga qarab grant';

  @override
  String get ugTitle => 'Grant';

  @override
  String get ugSubtitle =>
      'Kirishda kontraktdan chegirma — TOPIK / IELTS ga qarab';

  @override
  String get ugNoCertificate => 'Sertifikatsiz';

  @override
  String ugEither(String topik, String english) {
    return '$topik yoki $english';
  }

  @override
  String ugBoth(String topik, String english) {
    return '$topik va $english';
  }

  @override
  String get ugNone =>
      'Bu universitet qo\'llanmasida TOPIK / IELTS granti yo\'q';

  @override
  String get ugYours => 'SIZGA';

  @override
  String get fltOnePercent => '1% universitetlar';

  @override
  String get fltOnePercentOnly => 'Faqat 1%';

  @override
  String get deviceCodeTitle => 'Qurilma kodi';

  @override
  String get deviceCodeBody =>
      'Xodim bu kodni CRM\'da (Ilova analitikasi → Sozlamalar) kiritib, telefonni test qurilma deb belgilaydi.';

  @override
  String get deviceCodeNone =>
      'Kod hali tayyor emas: birozdan keyin qayta urinib ko\'ring.';

  @override
  String deviceCodeVersion(String version) {
    return 'Versiya $version';
  }

  @override
  String get leadForWhomQ => 'Kim uchun?';

  @override
  String get leadForWhomSelf => 'O\'zim uchun';

  @override
  String get leadForWhomChild => 'Farzandim uchun';

  @override
  String get leadForWhomRelative => 'Qarindoshim uchun';

  @override
  String get leadHowHeardQ => 'Bizni qayerdan topdingiz?';

  @override
  String contactTelegramMessage(String code) {
    return 'Ilovadan · $code';
  }

  @override
  String get leadHeardInstagram => 'Instagram';

  @override
  String get leadHeardTelegram => 'Telegram';

  @override
  String get leadHeardFriend => 'Do\'st yoki qarindosh tavsiyasi';

  @override
  String get leadHeardKoreaFriend => 'Koreyada o\'qiyotgan tanish';

  @override
  String get leadHeardLearningCenter => 'O\'quv markazi';

  @override
  String get leadHeardEvent => 'Tadbir';

  @override
  String get leadHeardStore => 'Play Market yoki App Store';

  @override
  String get leadHeardOther => 'Boshqa';

  @override
  String get leadConsent =>
      'Konsultant tanlagan universitetlaringizni va test javoblaringizni ko\'radi va shu asosda maslahat beradi.';

  @override
  String get guestPushTitle => 'Muddatlarni o\'tkazib yubormang';

  @override
  String get guestPushBody =>
      'Qabul muddatlari va yangi grantlar haqida bildirishnoma yuboraylikmi? Telefon raqamingiz kerak emas.';

  @override
  String get guestPushYes => 'Ha, yuboring';

  @override
  String get guestPushLater => 'Keyinroq';

  @override
  String get guestPushHeartTitle => 'Shu universitet muddatini eslataylikmi?';

  @override
  String get guestPushHeartBody =>
      'Saqlagan universitetlaringizda onlayn ariza muddati tugashidan oldin xabar beramiz. Telefon raqamingiz kerak emas.';

  @override
  String get guestRemindersTitle => 'Muddat eslatmalari';

  @override
  String get guestRemindersOn => 'Yoqilgan';

  @override
  String get guestRemindersOff => 'O\'chirilgan';

  @override
  String get guestRemindersBody =>
      'Saqlagan universitetlaringizda onlayn ariza muddati tugashidan oldin xabar beramiz. Kuniga ko\'pi bilan 1 ta, haftasiga 2 ta; 22:00–08:00 da yubormaymiz.';

  @override
  String get guestTelegramTitle => 'Bildirishnomalar o\'chiq';

  @override
  String get guestTelegramBody =>
      'Muddat eslatmasini Telegram\'da olishingiz mumkin. Telefon raqamingiz kerak emas — botda bir marta «Start» bosasiz.';

  @override
  String get guestTelegramButton => 'Telegram\'da olish';

  @override
  String get guestPathTitle => 'Ariza yo\'li';

  @override
  String get guestPathBachelor => 'Bakalavr';

  @override
  String get guestPathMaster => 'Magistratura';

  @override
  String get guestPathNoDates =>
      'Bu mavsum sanalari hali e\'lon qilinmagan. Universitet e\'lon qilishi bilan qo\'shamiz.';

  @override
  String get guestPathDays => 'kun';

  @override
  String get guestPathDeadline => 'Muddat';

  @override
  String get guestPathDocuments => 'Hujjatlar ro\'yxati';

  @override
  String get guestPathApply => 'Konsultant bilan topshirish';

  @override
  String get guestPathEmpty =>
      'Universitetni ♥ bilan saqlang — bosqichlari, sanalari va hujjatlari shu yerda chiqadi.';

  @override
  String get guestPathPick => 'Universitet tanlash';

  @override
  String get guestDocsTitle => 'Hujjatlar ro\'yxati';

  @override
  String get guestDocsReady => 'tayyor · belgilar faqat telefoningizda';

  @override
  String get guestDocsNone =>
      'Bu universitet yo\'riqnomasida hujjatlar ro\'yxati hali yo\'q.';

  @override
  String get guestDocsApostille => 'apostil';

  @override
  String get guestDocsNote =>
      'Ro\'yxat universitet yo\'riqnomasidan. Hujjatlarni tayyorlash va tarjimada konsultant yordam beradi.';

  @override
  String get continueEyebrow => 'DAVOM ETISH';

  @override
  String get continueTitle => 'Baholashingiz saqlangan';

  @override
  String get continueNearest => 'Eng yaqin muddat';

  @override
  String get continuePath => 'Ariza yo\'lini ko\'rish';

  @override
  String get continueReport => 'Hisobotni ochish';

  @override
  String get prepGuestIntro =>
      'Mehmon sifatida ham sinab ko\'rishingiz mumkin. Cheklovsiz foydalanish — mijoz kodi bilan.';

  @override
  String get prepGuestAi => 'Hanguk AI';

  @override
  String get prepGuestAiLimit => 'Kuniga 10 ta savol';

  @override
  String get prepGuestInterviewLimit => 'Haftasiga 1 ta';

  @override
  String get prepGuestStudyLocked => 'Mijoz kodi bilan ochiladi';

  @override
  String get prepGuestSignIn => 'Mijoz kodi bilan kirish';

  @override
  String get nextStepBadge => 'KEYINGI QADAM';

  @override
  String get nextStepUploadTitle => 'Yuklanadigan hujjatlar';

  @override
  String get nextStepUploadBody =>
      'Ular tayyor bo\'lsa, konsultant online arizani topshiradi.';

  @override
  String get nextStepUploadButton => 'Hujjatlarni yuklash';

  @override
  String continueTitleCount(String count) {
    return 'Baholashingiz saqlangan: $count ta universitet';
  }

  @override
  String continueNearestLine(String university, String date) {
    return 'Eng yaqin muddat: $university — online ariza ${date}gacha';
  }

  @override
  String nextStepUploadCount(String count) {
    return '$count ta hujjatni yuklang';
  }

  @override
  String nextStepUploadNeeded(String names) {
    return '$names kerak.';
  }

  @override
  String get nextStepAnd => 'va';

  @override
  String get nextStepOrder => 'TARTIB';

  @override
  String get nextStepStageContract => 'Shartnoma';

  @override
  String get nextStepStageDocuments => 'Hujjatlar';

  @override
  String get nextStepStageUniversity => 'Universitet tanlash';

  @override
  String get nextStepStageOnline => 'Online ariza';

  @override
  String get nextStepStageResult => 'Natija va viza';

  @override
  String prepGuestAiLeft(String limit, String left) {
    return 'Bugun $limit ta savoldan $left tasi qoldi';
  }

  @override
  String get prepGuestInterviewFree => 'Haftasiga 1 ta · bu hafta bo\'sh';

  @override
  String get prepGuestInterviewUsed => 'Haftasiga 1 ta · bu hafta ishlatilgan';

  @override
  String get continueWelcomeBack => 'Xush kelibsiz qaytib!';

  @override
  String get nextStepOfferBody =>
      'Konsultant taklif qilgan universitetlarni ko\'rib chiqing va javob bering.';

  @override
  String get nextStepOfferButton => 'Takliflarni ko\'rish';

  @override
  String get nextStepSubmissionTitle => 'Online ariza muddati yaqin';

  @override
  String nextStepSubmissionBody(String university) {
    return '$university: online ariza muddati. Ariza sahifasida sana va holatni ko\'ring.';
  }

  @override
  String get nextStepInterviewTitle => 'Suhbatga tayyorlaning';

  @override
  String nextStepInterviewBody(String university) {
    return '$university: suhbat. Sana va vaqtni ariza sahifasida ko\'ring.';
  }

  @override
  String get nextStepOpenButton => 'Arizani ochish';

  @override
  String get vzAnswersCleared => 'Javoblar tozalandi';

  @override
  String get countryScreenTitle => 'Mamlakatni tanlang';

  @override
  String get countryScreenTitleAccent => 'tanlang';

  @override
  String get countryScreenSubtitle =>
      'Telefon kodi, narxlar va viza qoidalari shunga qarab ko\'rsatiladi';

  @override
  String get countryScreenGuessHint => 'Telefon sozlamasiga qarab belgilandi';

  @override
  String get countryUzbekistan => 'O‘zbekiston';

  @override
  String get countryKyrgyzstan => 'Qirg‘iziston';

  @override
  String get countryUzCaption => '+998 · so\'m';

  @override
  String get countryKgCaption => '+996 · som';

  @override
  String get countryLabel => 'Mamlakat';

  @override
  String get countrySheetTitle => 'Mamlakatni tanlang';

  @override
  String get ajBishkek => 'Bishkek';

  @override
  String get leadKgConsent =>
      'Shaxsiy ma\'lumotlarim (ism, telefon, javoblar) maslahat uchun Hanguk Consulting\'ga yuborilishi va Koreya Respublikasidagi serverda saqlanishiga roziman.';

  @override
  String get fdReportFillFirst => 'Avval testni to\'ldiring.';

  @override
  String get fdReportFillFirstBody =>
      'Kirish va viza foizlari javoblaringizdan hisoblanadi: yosh, attestat, til darajasi, bank.';

  @override
  String get fdReportFillFirstCta => 'Testni to\'ldirish';

  @override
  String get fdNavProfile => 'Profil';

  @override
  String get profileStudent => 'Hanguk talabasi';

  @override
  String get profileGuestTitle => 'Siz mehmon sifatida kirgansiz';

  @override
  String get profileGuestBody =>
      'Konsultantingiz bergan mijoz kodi bilan kiring: arizangiz va hujjatlaringiz shu yerda bo\'ladi.';

  @override
  String get profileSectionStudy => 'Mening qabulim';

  @override
  String get profileSectionSettings => 'Sozlamalar';

  @override
  String get profileApplicationHint => 'Holati va keyingi qadamlar';

  @override
  String get profileDocumentsHint => 'Nima yuklangan, nima yetishmaydi';

  @override
  String get mapScreenTitle => 'Universitetlar xaritada';

  @override
  String get mapPickHint =>
      'Universitetni ko\'rish va kampusini aylanish uchun belgini bosing';

  @override
  String get mapWalkCampus => 'Kampusni 360° da aylanish';

  @override
  String get mapOpenUniversity => 'Universitet sahifasi';

  @override
  String vzStepOf(int step, int total) {
    return '$step/$total-qadam';
  }

  @override
  String get vzStepHint =>
      'Rostini belgilang: har bir javob foizni darhol o\'zgartiradi.';

  @override
  String vzNextGroup(String group) {
    return 'Keyingisi: $group';
  }

  @override
  String get vzPrevGroup => 'Orqaga';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get trainingTabTitle => 'Training Center';

  @override
  String get trainingTabSubtitle =>
      'Prepare for your university applications with AI-guided training modules.';

  @override
  String get studyPlanCardTitle => 'Study Plan Builder';

  @override
  String get studyPlanCardDesc =>
      'Craft a compelling roadmap for your academic journey.';

  @override
  String get personalStatementCardTitle => 'Personal Statement';

  @override
  String get personalStatementCardDesc =>
      'Write effective and engaging personal essays.';

  @override
  String get interviewCardTitle => 'Interview Preparation';

  @override
  String get interviewCardDesc =>
      'Practice mock questions and improve your confidence.';

  @override
  String get applyCta => 'Apply to a university';

  @override
  String get noApplicationsTitle => 'No applications yet';

  @override
  String get noApplicationsBody =>
      'Add a target university first — drafting starts from a target school.';

  @override
  String get startInterview => 'Start Interview';

  @override
  String get cancel => 'Cancel';

  @override
  String get endInterview => 'End Interview';

  @override
  String get endSession => 'End Session';

  @override
  String get practiceAgain => 'Practice Again';

  @override
  String get connecting => 'Connecting...';

  @override
  String get greetWait =>
      'Connecting — your interviewer will greet you shortly...';

  @override
  String get yourTurn => 'Your turn to speak';

  @override
  String get aiSpeaking => 'Interviewer is speaking...';

  @override
  String get wrappingUp => 'Wrapping up the interview...';

  @override
  String get micRequired => 'Microphone access is required for the interview.';

  @override
  String get walkaroundLoadingTitle => 'Loading campus walkaround';

  @override
  String get walkaroundLoadingSubtitle => 'Fetching street view near campus.';

  @override
  String get walkaroundNoPanoTitle => 'No street view here';

  @override
  String get walkaroundNoPanoSubtitle =>
      'This campus doesn\'t have a walkable street view nearby.';

  @override
  String get walkaroundBlockedTitle => 'Street view unavailable';

  @override
  String get walkaroundBlockedSubtitle =>
      'The map provider blocked this request. Try again on a different network.';

  @override
  String get walkaroundNetworkTitle => 'Couldn\'t reach the map provider';

  @override
  String get walkaroundNetworkSubtitle =>
      'Check your connection and try again.';

  @override
  String get walkaroundInitErrorTitle => 'Street view couldn\'t start';

  @override
  String get walkaroundInitErrorSubtitle =>
      'Something went wrong starting the walkaround. Please try again.';

  @override
  String get virtualTourTitle => 'Virtual Tour';

  @override
  String get virtualWalkaroundTitle => 'Virtual Walkaround';

  @override
  String get visitUniversityWebsite => 'Visit University Website';

  @override
  String universityTier(int tier) {
    return 'Tier $tier';
  }

  @override
  String get universityVerified => 'Verified';

  @override
  String get universityNextEvent => 'Next event';

  @override
  String get navApplications => 'Applications';

  @override
  String get navMap => 'Map';

  @override
  String get navDocs => 'Docs';

  @override
  String get navTraining => 'Training';

  @override
  String get applicationsTabTitle => 'My Applications';

  @override
  String get mapTabTitle => 'Universities';

  @override
  String get documentsTabTitle => 'My Documents';

  @override
  String get documentUploadInfo =>
      'Upload valid PDF or JPEG scans of your original documents. Max 10MB per file.';

  @override
  String get documentsRequiredHeading => 'Required Documents';

  @override
  String get documentUploadFailed =>
      'Couldn\'t upload your document. Please try again.';

  @override
  String get documentPreviewFailed =>
      'Couldn\'t open the document. Please try again.';

  @override
  String get documentLoadError => 'Couldn\'t load your documents.';

  @override
  String get commonRetry => 'Retry';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get Started';

  @override
  String get onboardingStep1Title => 'Track your applications';

  @override
  String get onboardingStep1Body =>
      'Follow every university application from documents to decision, all in one place.';

  @override
  String get onboardingStep2Title => 'Explore universities & upload documents';

  @override
  String get onboardingStep2Body =>
      'Find universities on the map and securely upload the documents each one needs.';

  @override
  String get onboardingStep3Title => 'Practice interviews with AI';

  @override
  String get onboardingStep3Body =>
      'Rehearse Korean admission interviews with the AI coach and get instant feedback.';

  @override
  String get appsEmptyTitle => 'No applications yet';

  @override
  String get appsEmptyBody =>
      'Your applications will appear here once you apply to a university.';

  @override
  String get appsLoadError => 'Couldn\'t load your applications.';

  @override
  String get appsPendingHeading => 'Pending Applications';

  @override
  String get appsActiveHeading => 'Active Applications';

  @override
  String get searchHint => 'Search...';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get filterAll => 'All';

  @override
  String get filterPartner => 'Partner';

  @override
  String get filterTop => 'Top';

  @override
  String get noUniversitiesMatch => 'No universities match this filter';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get universitiesLoadError => 'Couldn\'t load universities';

  @override
  String get checkConnectionRetry => 'Check your connection and try again';

  @override
  String get switchToListView => 'Switch to list view';

  @override
  String get switchToMapView => 'Switch to map view';

  @override
  String get chatInputHint => 'Ask anything about South Korea...';

  @override
  String get accountTooltip => 'Account';

  @override
  String get ok => 'OK';

  @override
  String get loadingLabel => 'Loading...';

  @override
  String get accountBackTooltip => 'Back';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountSignedInAs => 'Signed in as';

  @override
  String get accountUnknownAccount => '(unknown account)';

  @override
  String get accountSessionLabel => 'Session';

  @override
  String get accountSigningOut => 'Signing out…';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountYourDataLabel => 'Your data';

  @override
  String get accountYourDataBody =>
      'Download a JSON copy of everything Hanguk holds about your account — profile, applications, study plans, drafts, interview sessions and feedback.';

  @override
  String get accountPreparingExport => 'Preparing export…';

  @override
  String get accountDownloadMyData => 'Download my data';

  @override
  String get accountDangerZoneLabel => 'Danger zone';

  @override
  String get accountDangerZoneBody =>
      'Deleting your account is permanent. We will erase your profile, applications, study plans, personal-statement drafts, interview sessions, and transcripts. Documents in storage are removed within 30 days; backups age out within 90 days.';

  @override
  String get accountDeleteAccount => 'Delete account';

  @override
  String get accountPrivacyPolicy => 'Privacy Policy';

  @override
  String get accountTermsOfService => 'Terms of Service';

  @override
  String get accountDeleteErrorTitle => 'Could not delete account';

  @override
  String accountDeleteErrorBody(Object error) {
    return 'We hit an error while deleting your data:\n\n$error\n\nPlease email privacy@hanguk.uz so we can finish the deletion for you.';
  }

  @override
  String accountExportFailed(Object error) {
    return 'Export failed: $error';
  }

  @override
  String get accountDeleteDialogTitle => 'Delete your account?';

  @override
  String get accountDeleteDialogBody =>
      'This will permanently delete your account, applications, study plans, personal-statement drafts, interview sessions, and transcripts.\n\nType DELETE to confirm.';

  @override
  String get accountDeleteDialogConfirm => 'Delete forever';

  @override
  String get accountDeleteProgress => 'Deleting your account…';

  @override
  String get loginStudentPortal => 'Student Portal';

  @override
  String get loginAccessCodeHelp =>
      'Enter the 8-character code from your consultant or university representative.';

  @override
  String get loginAccessCodeButton => 'Login manually with Access Code';

  @override
  String get loginSwitchToPhone =>
      '← I actually want to Log in via Phone Number';

  @override
  String get loginComingSoonTitle => 'Coming Soon';

  @override
  String get loginComingSoonBody =>
      'Public sign up and phone login are currently under maintenance as we upgrade our systems.\n\nStudents: Please use your Magic Access Code to log in for now.';

  @override
  String get loginSwitchToMagicCode => 'Switch to Magic Code Login';

  @override
  String get loginErrorInvalidPhone =>
      'Please enter a valid phone number (e.g. +12345678).';

  @override
  String get loginErrorPasswordTooShort =>
      'Password must be at least 6 characters.';

  @override
  String get loginErrorInvalidCredentials =>
      'Invalid phone number or password.';

  @override
  String get loginErrorInvalidAccessCode =>
      'Please enter a valid access code (min 6 characters).';

  @override
  String get signUpErrorNameRequired => 'Full Name is required.';

  @override
  String get signUpErrorPhoneRequired =>
      'A valid phone number is required (e.g. +12345678).';

  @override
  String get signUpErrorPasswordMismatch => 'Passwords do not match.';

  @override
  String get signUpSuccess => 'Account created successfully! Please log in.';

  @override
  String get notifSettingsTitle => 'Notification settings';

  @override
  String get notifSettingsEmptyTitle => 'No tracked universities yet';

  @override
  String get notifSettingsEmptyBody =>
      'Tap \"Track this institution\" on a university page to follow it. Notification preferences appear here once you have at least one tracked institution.';

  @override
  String get notifSettingsCalendar => 'Calendar changes';

  @override
  String get notifSettingsCalendarDesc => 'Deadline dates move';

  @override
  String get notifSettingsCorrection => 'Correction notices';

  @override
  String get notifSettingsCorrectionDesc => '정정공고 published — highest priority';

  @override
  String get notifSettingsRequirement => 'Requirement changes';

  @override
  String get notifSettingsRequirementDesc =>
      'TOPIK / GPA / language test rules change';

  @override
  String get notifSettingsScholarship => 'Scholarship updates';

  @override
  String get notifSettingsScholarshipDesc => 'Off by default — high volume';

  @override
  String notifSettingsLoadError(Object error) {
    return 'Error: $error';
  }

  @override
  String notifSettingsPushLanguage(String lang) {
    return 'Push payload language: $lang';
  }

  @override
  String notifSettingsUpdateError(Object error) {
    return 'Could not update preference: $error';
  }

  @override
  String get interviewDialogStepUniversity => '1. Select Target University';

  @override
  String get interviewDialogStepTrack => '2. Select Interview Track';

  @override
  String get interviewDialogStepPersona => '3. Interviewer Persona';

  @override
  String get interviewNoAppsBody =>
      'Add a target university first — interview practice tailors questions to that school.';

  @override
  String get trackKorean => 'Korean';

  @override
  String get trackEnglish => 'English';

  @override
  String get personaFriendly => 'Friendly admissions officer';

  @override
  String get personaStrict => 'Strict professor';

  @override
  String get personaImpatient => 'Impatient visa officer';

  @override
  String get personaFriendlyCaps => 'Friendly Admissions Officer';

  @override
  String get personaStrictCaps => 'Strict Professor';

  @override
  String get personaImpatientCaps => 'Impatient Visa Officer';

  @override
  String get micBlockedInSettings =>
      'Microphone is blocked in system settings.';

  @override
  String get openSettings => 'Open settings';

  @override
  String genericError(Object error) {
    return 'Error: $error';
  }

  @override
  String errorLoadingApplications(Object error) {
    return 'Error loading applications: $error';
  }

  @override
  String get noAppsInlineHint =>
      'No applications yet — go to the Applications tab to add one.';

  @override
  String get aiStatusWaiting => 'Waiting for input...';

  @override
  String get aiStatusCoolingDown => 'AI cooling down…';

  @override
  String get aiStatusAnalyzing => 'AI analyzing...';

  @override
  String get aiStatusReady => 'Ready';

  @override
  String get aiStatusPredicting => 'AI Predicting...';

  @override
  String get aiStatusSupervisionActive => 'AI Supervision Active';

  @override
  String get aiStatusSpellCheckUnavailable => 'Device dictionary unavailable';

  @override
  String get workspaceTitle => 'Workspace';

  @override
  String get workspaceAnalyzeButton => 'Analyze';

  @override
  String get aiSupervisionWarningsTitle => 'AI Supervision Warnings:';

  @override
  String grammarReplaceWith(String original, String suggestion) {
    return 'Replace \"$original\" with \"$suggestion\"';
  }

  @override
  String draftingHint(String documentTitle) {
    return 'Type your $documentTitle here...';
  }

  @override
  String get ghostSuggestionSemantics => 'AI suggestion — tap to insert';

  @override
  String get ghostAccept => 'Accept';

  @override
  String get ghostDismiss => 'Dismiss suggestion';

  @override
  String get pastDraftsTooltip => 'Past drafts';

  @override
  String get sessionSettingsTooltip => 'Session settings';

  @override
  String get switchTrackEnglish => 'Switch track → English';

  @override
  String get switchTrackKorean => 'Switch track → Korean';

  @override
  String get createNewSession => 'Create New Session';

  @override
  String get yourSavedDrafts => 'Your Saved Drafts';

  @override
  String get noPreviousDrafts => 'No previous drafts found.';

  @override
  String get generalDraftLabel => 'General';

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
    return 'Status: $status';
  }

  @override
  String get deleteSessionTitle => 'Delete Session';

  @override
  String get deleteSessionBody =>
      'Are you sure you want to delete this session? This action cannot be undone.';

  @override
  String get deleteLabel => 'Delete';

  @override
  String get stepperLabelGuide => 'Guide';

  @override
  String get stepperLabelExample => 'Example';

  @override
  String get stepperLabelDraft => 'Draft';

  @override
  String get stepperLabelFeedback => 'Feedback';

  @override
  String get readExamplesButton => 'Read Examples';

  @override
  String get targetUniversityLabel => 'Target University';

  @override
  String get startDraftingButton => 'Start Drafting';

  @override
  String get newStudyPlanDialogTitle => 'Start New Study Plan';

  @override
  String get newPersonalStatementDialogTitle => 'Start New Personal Statement';

  @override
  String get selectTargetUniversityStep => '1. Select Target University';

  @override
  String get selectLanguageTrackStep => '2. Select Language Track';

  @override
  String get createSession => 'Create Session';

  @override
  String get aiExampleEmbassyTitle => 'Embassy Example';

  @override
  String aiExampleUniversityTitle(String universityName) {
    return 'Example for $universityName';
  }

  @override
  String get aiExampleEmbassyLabel => 'Embassy of the Republic of Korea (Visa)';

  @override
  String get aiExampleWritingPlaceholder => 'AI is writing an example...';

  @override
  String get copyButton => 'Copy';

  @override
  String get copiedSnackbar => 'Text copied!';

  @override
  String get analysisFeedbackTitle => 'Analysis & Feedback';

  @override
  String get noAnalysisYet => 'No analysis generated yet.';

  @override
  String get analysisErrorPlanRequired =>
      'Analysis is part of the Premium and No Risk plans. Your current plan does not include it.';

  @override
  String get analysisErrorRateLimited =>
      'Too many analyses just now. Wait a minute and try again.';

  @override
  String get analysisErrorServiceDown =>
      'The analysis service is temporarily unavailable. Your draft is saved — try again shortly.';

  @override
  String get analysisErrorFailed =>
      'The analysis could not be completed. Your draft is saved — check your connection and try again.';

  @override
  String get analysisRetryButton => 'Try again';

  @override
  String get aiReviewedDraft => 'AI successfully reviewed your draft.';

  @override
  String get returnToDrafting => 'Return to Drafting';

  @override
  String get studyPlanHistoryTitle => 'Study Plan history';

  @override
  String get personalStatementHistoryTitle => 'Personal Statement history';

  @override
  String get draftingHistoryTitle => 'Drafting history';

  @override
  String get noPastDraftsYet => 'No past drafts yet';

  @override
  String get noPastDraftsBody =>
      'Start a new session and your drafts will appear here, ordered by most recently edited.';

  @override
  String get noTargetUniversity => 'No target university';

  @override
  String sessionStepLabel(int step) {
    return 'Step $step';
  }

  @override
  String get metricWords => 'Words';

  @override
  String get metricCharacters => 'Characters';

  @override
  String get saveStatusUnsaved => 'Unsaved';

  @override
  String get saveStatusSaving => 'Saving...';

  @override
  String get saveStatusSaved => 'Saved';

  @override
  String get saveStatusError => 'Save failed';

  @override
  String get interviewPracticeTitle => 'Interview Practice';

  @override
  String get interviewSettingUp => 'Setting up your interview...';

  @override
  String get interviewSetupTitle => 'AI Interview Setup';

  @override
  String get interviewSetupSubtitle =>
      'Configure your AI interviewer settings before starting.';

  @override
  String get interviewTypeLabel => 'Interview Type';

  @override
  String get interviewTypeGeneral => 'General Introduction';

  @override
  String get interviewTypeUniversitySpecific => 'University Specific';

  @override
  String get interviewTypeVisa => 'Visa / Embassy Check';

  @override
  String get targetUniversityFieldLabel => 'Target university';

  @override
  String get languageLabel => 'Language';

  @override
  String get interviewerPersonaLabel => 'Interviewer Persona';

  @override
  String get focusTopicLabel => 'Focus Topic (Optional)';

  @override
  String get focusTopicHint => 'e.g. Discussing my computer science major...';

  @override
  String get timedModeTitle => 'Timed Mode';

  @override
  String get timedModeSubtitle => '5 minute strict limit';

  @override
  String get startPracticeButton => 'Start Practice';

  @override
  String get pickUniversityFirstHint =>
      'Pick a target university above to enable.';

  @override
  String get coachingFiller => 'Avoid using filler words!';

  @override
  String get lifelineHintsTitle => '💡 Lifeline Hints:';

  @override
  String get speakerAi => 'AI';

  @override
  String get speakerYou => 'You';

  @override
  String connectionInterrupted(String detail) {
    return 'Connection interrupted: $detail';
  }

  @override
  String get interviewAnalyticsTitle => 'Interview Analytics';

  @override
  String get analyzingTranscript => 'Analyzing transcript with AI...';

  @override
  String get noFeedbackAvailable => 'No feedback available.';

  @override
  String get overallScoreLabel => 'Overall Score';

  @override
  String get metricCommunication => 'Communication';

  @override
  String get metricConfidence => 'Confidence';

  @override
  String get metricContent => 'Content';

  @override
  String get metricLanguage => 'Language';

  @override
  String get detailedFeedbackTitle => 'Detailed Feedback';

  @override
  String get detailedFeedbackFallback => 'Great job.';

  @override
  String get strengthsLabel => 'Strengths';

  @override
  String get areasToImproveLabel => 'Areas to Improve';

  @override
  String get startAnotherInterview => 'Start another interview';

  @override
  String get sessionRecording => 'Session Recording';

  @override
  String get audioRecordingNotFound => 'Audio recording not found.';

  @override
  String get interviewHistoryTitle => 'Interview History';

  @override
  String get noPastInterviews => 'No past interviews found.';

  @override
  String get unknownTarget => 'Unknown Target';

  @override
  String get unknownUniversity => 'Unknown University';

  @override
  String get abandonedSessionNote =>
      'This session ended without feedback — no replay available.';

  @override
  String get activeSessionNote =>
      'This session is still active. Finish it to see feedback.';

  @override
  String get deleteSessionTooltip => 'Delete session';

  @override
  String get deleteInterviewDialogTitle => 'Delete this session?';

  @override
  String get deleteInterviewDialogBody =>
      'The feedback and recording link will be permanently removed.';

  @override
  String deleteFailed(Object error) {
    return 'Delete failed: $error';
  }

  @override
  String get a11yTooltipAskAi => 'Ask Hanguk AI';

  @override
  String get a11yTooltipClearChat => 'Clear chat history';

  @override
  String get a11yTooltipSendMessage => 'Send message';

  @override
  String get a11yTooltipClose => 'Close';

  @override
  String get a11yTooltipPreviewDocument => 'Preview document';

  @override
  String get a11yTooltipDeleteDocument => 'Delete document';

  @override
  String get a11yTooltipInterviewHistory => 'Interview history';

  @override
  String get a11yTooltipCloseSession => 'Close session';

  @override
  String get a11yTooltipDeleteSession => 'Delete session';

  @override
  String get a11yTooltipBack => 'Back';

  @override
  String get a11yTooltipPlayRecording => 'Play recording';

  @override
  String get a11yTooltipPauseRecording => 'Pause recording';

  @override
  String get trackMismatchWarning =>
      'Your draft\'s language doesn\'t match the track you chose. Please rewrite it in the selected language.';

  @override
  String get interviewStartError =>
      'Couldn\'t start the interview. Please check your connection and try again.';

  @override
  String get perAnswerReviewTitle => 'Answer-by-answer review';

  @override
  String get betterAnswerLabel => 'A STRONGER ANSWER';

  @override
  String get navHome => 'Home';

  @override
  String get navMenu => 'Menu';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get welcomeHeadline => 'Welcome to\nyour journey';

  @override
  String get welcomeSubtitle =>
      'Your path to a South Korean university starts here.';

  @override
  String get welcomeMagicCodeCta => 'I have a magic code';

  @override
  String get welcomeExploreCta => 'Explore Universities';

  @override
  String get magicCodeTitle => 'Magic code';

  @override
  String get homeJourneyEyebrow => 'Your journey';

  @override
  String get homeContinueJourney => 'Continue journey';

  @override
  String get homeViewAll => 'View all';

  @override
  String documentsCollected(int collected, int total) {
    return '$collected of $total collected';
  }

  @override
  String get documentActionUpload => 'Upload';

  @override
  String get documentStatusApproved => 'Approved';

  @override
  String get documentStatusPendingReview => 'Pending review';

  @override
  String get statusDocs => 'Documents';

  @override
  String get statusSubmitted => 'Submitted';

  @override
  String get statusInReview => 'In review';

  @override
  String get statusWaiting => 'Waiting';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get journeyStageDocumentPrep => 'Document preparation';

  @override
  String get journeyStageOnlineApplication => 'Online application';

  @override
  String get journeyStageOfflineApplication => 'Offline application';

  @override
  String get journeyStageInterview => 'Interview';

  @override
  String get journeyStageWaitingInvoice => 'Waiting for invoice';

  @override
  String get journeyStageTuitionPayment => 'Tuition fee payment';

  @override
  String get journeyStageWaitingAdmission => 'Waiting for admission letter';

  @override
  String get journeyStageVisaPreparation => 'Preparing for visa application';

  @override
  String get journeyStageWaitingVisa => 'Waiting for visa issue';

  @override
  String mapUniversitiesMapped(int count) {
    return '$count universities mapped';
  }

  @override
  String get updateAvailableTitle => 'Update Available';

  @override
  String updateVersionReady(String version) {
    return 'Version $version is ready to install.';
  }

  @override
  String updateSizeMb(String size) {
    return 'Size: $size MB';
  }

  @override
  String get updateSigningKeyWarning =>
      'This update changes the app signing key. After installing you will need to log in again with your magic code.';

  @override
  String get updateNow => 'Update Now';

  @override
  String get updateLater => 'Later';

  @override
  String get updateDownloadingTitle => 'Downloading Update';

  @override
  String updateDownloadProgress(String downloaded, String total) {
    return '$downloaded MB / $total MB';
  }

  @override
  String get updateInstallingLabel => 'Verifying and installing…';

  @override
  String get updateFailedTitle => 'Update Failed';

  @override
  String get updateErrorNetwork =>
      'Could not download the update. Please check your internet connection and try again.';

  @override
  String get updateErrorHashMismatch =>
      'The downloaded file failed integrity verification. Please try again — if the problem repeats, contact your counsellor.';

  @override
  String get updateErrorInstallDenied =>
      'Installation was blocked by your device. Please grant \"Install unknown apps\" permission for Hanguk in your phone settings, then try again.';

  @override
  String get updateErrorStorage =>
      'Not enough storage to download the update. Please free up some space and try again.';

  @override
  String get updateErrorUnsupportedPlatform =>
      'Updates are not available on this platform yet.';

  @override
  String get updateErrorUnknown =>
      'Update failed. Please try again, or contact your counsellor.';

  @override
  String get guestModeEyebrow => 'Guest Explorer';

  @override
  String get guestJoinCta => 'Join Hanguk';

  @override
  String get guestExploreTitle => 'Find Your University';

  @override
  String guestUniversitiesCount(int count) {
    return '$count universities';
  }

  @override
  String get guestNavExplore => 'Explore';

  @override
  String get guestNavCompare => 'Compare';

  @override
  String guestCompareCount(int count) {
    return 'Compare $count/2';
  }

  @override
  String get guestCompareEmptySlot => 'Add from Explore';

  @override
  String get guestCompareApplyCta => 'Apply with Hanguk';

  @override
  String get guestCompareReassurance =>
      'Get a magic code and our team will guide your application from documents to visa.';

  @override
  String get guestRowCity => 'City';

  @override
  String get guestRowTier => 'Tier';

  @override
  String get guestRowIeqas => 'IEQAS status';

  @override
  String get ieqasOutstanding => 'IEQAS outstanding';

  @override
  String get ieqasAccredited => 'IEQAS accredited';

  @override
  String get guestRowPartner => 'Hanguk partner';

  @override
  String get guestRowNextEvent => 'Next event';

  @override
  String get guestRowWebsite => 'Website';

  @override
  String get guestRowTuition => 'Tuition';

  @override
  String get guestRowApplication => 'Application';

  @override
  String get guestRowDocDeadline => 'Document deadline';

  @override
  String get guestRowTopik => 'TOPIK';

  @override
  String get guestRowEnglish => 'English';

  @override
  String get guestRowInterview => 'Interview';

  @override
  String get guestRowDocuments => 'Documents';

  @override
  String guestTuitionYearNote(int year) {
    return '$year figure';
  }

  @override
  String guestDocumentsCount(int count) {
    return '$count types';
  }

  @override
  String get guestApostilleShort => 'apostille needed';

  @override
  String get guestValueYes => 'Yes';

  @override
  String get guestValueNo => 'No';

  @override
  String get roomTabStatus => 'Status';

  @override
  String get roomTabDiscussion => 'Discussion';

  @override
  String get roomTabNews => 'News';

  @override
  String get roomTabCalendar => 'Calendar';

  @override
  String get roomApplicationProgress => 'Application Progress';

  @override
  String get roomChatEmpty => 'No messages yet. Start the conversation!';

  @override
  String get roomChatHint => 'Message room...';

  @override
  String get roomChatSenderFallback => 'User';

  @override
  String get roomNewsEmpty => 'No active announcements.';

  @override
  String get roomEventsEmpty => 'No events to display on this date.';

  @override
  String get uniDbPhaseBadge => 'University DB · Phase 0 scaffolded';

  @override
  String get uniDbRecentChangesTitle =>
      'Updates from your tracked universities';

  @override
  String get timeJustNow => 'just now';

  @override
  String timeMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String timeHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String timeDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String get uniDbVerifiedDeadlinesTitle => 'Verified upcoming deadlines';

  @override
  String get deadlineClosed => 'Closed';

  @override
  String deadlineInDays(int days) {
    return 'in ${days}d';
  }

  @override
  String deadlineInHours(int hours) {
    return 'in ${hours}h';
  }

  @override
  String deadlineInMinutes(int minutes) {
    return 'in ${minutes}m';
  }

  @override
  String get eventApplyOpen => 'Application opens';

  @override
  String get eventApplyClose => 'Application closes';

  @override
  String get eventDocumentsDue => 'Documents due';

  @override
  String get eventFirstStageResults => '1st stage results';

  @override
  String get eventInterviewLabel => 'Interview';

  @override
  String get eventPracticalExam => 'Practical exam';

  @override
  String get eventFinalResults => 'Final results';

  @override
  String get eventAdditionalAdmit => 'Additional admit';

  @override
  String get eventRegistrationOpen => 'Registration opens';

  @override
  String get eventRegistrationClose => 'Registration closes';

  @override
  String get cycleForeign => 'Foreign track';

  @override
  String get cycleOverseasKoreanFull => 'Overseas Korean (full)';

  @override
  String get cycleOverseasKoreanPartial => 'Overseas Korean (partial)';

  @override
  String get cycleSusi => 'Susi';

  @override
  String get cycleJeongsi => 'Jeongsi';

  @override
  String get cycleTransfer => 'Transfer';

  @override
  String get cycleGradGeneral => 'Graduate';

  @override
  String get cycleGradForeign => 'Graduate (foreign)';

  @override
  String get uniSpecificHeader => 'University-specific interview';

  @override
  String get uniSpecificPickPrompt =>
      'Pick a university above to seed the interviewer with its recruitment unit, requirements, and key deadlines.';

  @override
  String uniSpecificLoadError(Object error) {
    return 'Could not load recruitment data: $error\nYou can still run a general interview.';
  }

  @override
  String get uniSpecificNoData =>
      'No verified recruitment data for this university yet. The interviewer will fall back to general questions until we ingest its 모집요강.';

  @override
  String get uniSpecificFallbackButton => 'Try a general interview instead';

  @override
  String uniSpecificTrackLabel(String category) {
    return 'Track: $category';
  }

  @override
  String get uniSpecificSeedNote =>
      'The interviewer will draw on this recruitment data when asking questions.';

  @override
  String get uniSpecificRecruitmentUnitFallback => 'Recruitment unit';

  @override
  String get uniDbInstitutionTitle => 'Institution';

  @override
  String get uniDbNotFoundTitle => 'Institution not found';

  @override
  String get uniDbNotFoundBody =>
      'This university isn\'t in our catalog yet. Please check back soon.';

  @override
  String get uniDbUpcomingDeadlines => 'Upcoming deadlines';

  @override
  String get uniDbNoDeadlines => 'No upcoming deadlines announced yet.';

  @override
  String get uniDbTuitionHeading => 'Tuition';

  @override
  String get uniDbTuitionEmpty => 'Tuition details aren\'t available yet.';

  @override
  String get uniDbRequirementsHeading => 'Requirements';

  @override
  String get uniDbRequirementsEmpty =>
      'Admission requirements aren\'t available yet.';

  @override
  String get uniDbScholarshipsHeading => 'Scholarships';

  @override
  String get uniDbScholarshipsEmpty =>
      'No scholarships listed for this university yet.';

  @override
  String get uniDbDocumentChecklistHeading => 'Document checklist';

  @override
  String get uniDbDocumentsEmpty =>
      'The document checklist isn\'t available yet.';

  @override
  String get uniDbTrackTitle => 'Track this institution';

  @override
  String get uniDbTrackOnDesc =>
      'You\'ll see deadlines on the home banner and get push notifications when something changes.';

  @override
  String get uniDbTrackOffDesc =>
      'Turn on to follow deadlines, correction notices, and requirement changes.';

  @override
  String uniDbTrackError(Object error) {
    return 'Could not update tracking: $error';
  }

  @override
  String get uniDbOpenGuidePdf => 'Open admission guide PDF';

  @override
  String get uniDbNoGuidePdf => 'No admission guide PDF available yet.';

  @override
  String get uniDbPdfNoApp =>
      'Could not open the PDF — no app available to handle it.';

  @override
  String uniDbPdfError(Object error) {
    return 'Could not open PDF: $error';
  }

  @override
  String uniDbAcademicYear(int year) {
    return '$year academic year';
  }

  @override
  String uniDbSemesterLabel(int number) {
    return 'Semester $number';
  }

  @override
  String get uniDbFirstSemester => 'first semester';

  @override
  String uniDbAdmissionFee(String amount) {
    return '+ $amount fee';
  }

  @override
  String uniDbGpaChip(String pct) {
    return 'GPA ≥ $pct%';
  }

  @override
  String get uniDbTopikTierTable => 'TOPIK tier table';

  @override
  String uniDbDocumentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documents',
      one: '1 document',
    );
    return '$_temp0';
  }

  @override
  String get uniDbApostilleRequired => 'Apostille required';

  @override
  String uniDbLastVerified(String date) {
    return 'Last verified: $date';
  }

  @override
  String get eventOrientation => 'Orientation';

  @override
  String get eventSemesterStart => 'Semester starts';

  @override
  String get facultyHumanities => 'Humanities';

  @override
  String get facultySocialScience => 'Social Science';

  @override
  String get facultyNaturalScience => 'Natural Science';

  @override
  String get facultyEngineering => 'Engineering';

  @override
  String get facultyMedical => 'Medical / Pharma';

  @override
  String get facultyArts => 'Arts';

  @override
  String get facultyPhysicalEducation => 'Physical Education';

  @override
  String get uniDbCompareTitle => 'Compare';

  @override
  String get uniDbCompareEmptyTitle => 'Compare universities';

  @override
  String get uniDbCompareEmptyBody =>
      'Track at least two institutions, then return here to compare them.';

  @override
  String get uniDbCompareNeedSecond =>
      'Need a second university to compare against.';

  @override
  String uniDbCompareSelected(String name) {
    return 'Currently selected: $name';
  }

  @override
  String get uniDbColEnglishName => 'English name';

  @override
  String get uniDbColUzbekName => 'Uzbek name';

  @override
  String get uniDbColLastVerified => 'Last verified';

  @override
  String get uniDbTrackerTitle => 'Application tracker';

  @override
  String get uniDbTrackerEmptyTitle => 'No tracked universities yet';

  @override
  String get uniDbTrackerEmptyBody =>
      'Track a university on its page and its deadlines will appear here.';

  @override
  String get uniDbLoadFailed => 'Couldn\'t load the university list.';

  @override
  String get loginSubmitButton => 'Login to System';

  @override
  String get welcomeGuestCaption => 'No code needed to browse and compare.';

  @override
  String get welcomeClientsDivider => 'Hanguk clients';

  @override
  String get loginNoCodePrompt => 'No code?';

  @override
  String get loginAskConsultant => 'Ask your consultant';

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get notifApplicationUpdates => 'Application updates';

  @override
  String get notifToUpload => 'To upload';

  @override
  String get notifAllCaughtUp => 'You\'re all caught up';

  @override
  String get notifAllCaughtUpBody =>
      'Reminders about your documents and applications will appear here.';

  @override
  String get guestContactEyebrow => 'Hanguk Consulting';

  @override
  String get guestContactTitle => 'Get in touch';

  @override
  String get guestContactSubtitle =>
      'Pick a channel — we answer on all of them.';

  @override
  String get guestContactTelegramChannel => 'Telegram channel';

  @override
  String get guestContactTelegramChannelHint =>
      'News, deadlines and open intakes';

  @override
  String get guestContactTelegramDirect => 'Message us on Telegram';

  @override
  String get guestContactTelegramDirectHint => 'Ask a consultant directly';

  @override
  String get guestContactInstagram => 'Instagram';

  @override
  String get guestContactInstagramHint => 'Students, campuses, daily life';

  @override
  String get guestContactCall => 'Call us';

  @override
  String get guestContactJoinHint => 'Already have a magic code?';

  @override
  String get guestContactLaunchFailed =>
      'Couldn\'t open that link on this device.';

  @override
  String get guestContactCta => 'Contact us';

  @override
  String get aiReportAction => 'Report';

  @override
  String get aiReportTitle => 'Report this response';

  @override
  String get aiReportBody =>
      'Tell us what is wrong with this AI response. Our team reviews every report.';

  @override
  String get aiReportReasonHint => 'What is wrong with it? (optional)';

  @override
  String get aiReportSubmit => 'Send report';

  @override
  String get aiReportThanks => 'Thank you. Our team will review this response.';

  @override
  String get aiReportFailed => 'Could not send the report. Please try again.';

  @override
  String get catalogSearchHint => 'Type a name, city or field';

  @override
  String get catalogListTitle => 'Universities';

  @override
  String catalogCityUniversities(String city) {
    return '$city universities';
  }

  @override
  String get catalogEmptyTitle => 'No universities found';

  @override
  String get catalogEmptyBody => 'Try another city or filter.';

  @override
  String get catalogTypeState => 'State university';

  @override
  String get catalogTypePrivate => 'Private university';

  @override
  String get catalogTypeSpecialized => 'Specialized institute';

  @override
  String get catalogTypeStateShort => 'State';

  @override
  String get catalogTypePrivateShort => 'Private';

  @override
  String get catalogTypeSpecializedShort => 'Specialized';

  @override
  String get catalogFilterTitle => 'Filter';

  @override
  String get catalogFilterClear => 'Clear';

  @override
  String get catalogFilterCity => 'City';

  @override
  String catalogFilterCityPicked(int count) {
    return '$count selected';
  }

  @override
  String get catalogFilterDegree => 'Degree';

  @override
  String get catalogDegreeBachelor => 'Bachelor';

  @override
  String get catalogDegreeMaster => 'Master';

  @override
  String get catalogFilterEnglish => 'English requirement';

  @override
  String get catalogFilterEnglishHint => 'your IELTS score';

  @override
  String get catalogIeltsNone => 'Not needed';

  @override
  String get catalogIeltsNoteAll => 'All programmes (Korean and English)';

  @override
  String catalogIeltsNote(String score) {
    return 'Only English-taught programmes you can enter with IELTS $score';
  }

  @override
  String get catalogFilterPrice => 'Tuition';

  @override
  String get catalogPricePerSemester => 'per semester';

  @override
  String get catalogPriceFrom => 'From';

  @override
  String get catalogPriceTo => 'To';

  @override
  String catalogPriceUpTo(String amount) {
    return 'up to $amount';
  }

  @override
  String catalogApply(int count) {
    return 'Show $count universities';
  }

  @override
  String get catalogFaculties => 'Faculties';

  @override
  String catalogFacultyCount(int count) {
    return '$count faculties';
  }

  @override
  String catalogProgramCount(int count) {
    return '$count programmes';
  }

  @override
  String catalogTuitionTitle(String name) {
    return 'Tuition · $name';
  }

  @override
  String get catalogPerSemester => '/ semester';

  @override
  String get catalogPerYear => '/ year';

  @override
  String get catalogSemSuffix => '/sem';

  @override
  String get catalogYearSuffix => '/yr';

  @override
  String get catalogYearlyTuition => 'Yearly tuition';

  @override
  String get catalogApplicationFee => 'Application fee';

  @override
  String get catalogEntranceFee => 'Entrance fee';

  @override
  String get catalogRequirements => 'Admission requirements';

  @override
  String get catalogReqKorean => 'Korean language';

  @override
  String get catalogReqEnglish => 'For English programmes';

  @override
  String get catalogReqRecommendation => 'Recommendation letter';

  @override
  String get catalogRecYes => 'Required';

  @override
  String get catalogRecNo => 'Not needed';

  @override
  String get catalogRecOptional => 'Optional';

  @override
  String get catalogReqDocuments => 'Documents';

  @override
  String catalogDocsRequired(int count) {
    return '$count required';
  }

  @override
  String get catalogReqApostille => 'Apostille';

  @override
  String catalogApostilleDocs(int count) {
    return 'on $count documents';
  }

  @override
  String get catalogReqBank => 'Bank balance (D-2)';

  @override
  String catalogTimeline(String season) {
    return 'Deadlines · $season';
  }

  @override
  String get catalogRoundLater => 'Announced later';

  @override
  String get catalogRoundEstimated => 'estimated';

  @override
  String get catalogRoundRelative => 'No fixed date';

  @override
  String get catalogWindowLabel => 'Document submission';

  @override
  String catalogDaysLeft(int days) {
    return '$days days left';
  }

  @override
  String catalogWindowOpens(String date) {
    return 'Opens $date';
  }

  @override
  String get catalogWindowClosed => 'Deadline passed';

  @override
  String get catalogContact => 'Contact us';

  @override
  String get catalogSeasonSpring => 'Spring';

  @override
  String get catalogSeasonAutumn => 'Autumn';

  @override
  String catalogSeasonLabel(String year, String term) {
    return '$year $term';
  }

  @override
  String get catalogFavorite => 'Add to compare';

  @override
  String get catalogNoDegreeData => 'No data for this degree yet';

  @override
  String get catalogCompareChip => 'Compare';

  @override
  String catalogCompareChipCount(int count) {
    return 'Compare · $count/2';
  }

  @override
  String get catalogComparePickTwo => 'Choose 2 universities';

  @override
  String get compareTraySlotEmpty => 'Choose';

  @override
  String get compareTrayCta => 'Compare';

  @override
  String get compareTitle => 'Compare';

  @override
  String get compareOnlyDiff => 'Only differences';

  @override
  String get compareAddSlot => 'Choose a university';

  @override
  String get compareNeedTwo => 'Choose 2 universities to compare.';

  @override
  String get compareMainInfo => 'Key facts';

  @override
  String get compareDetails => 'Details';

  @override
  String get compareRowTuition => 'Tuition (semester)';

  @override
  String get compareRowTopik => 'TOPIK requirement';

  @override
  String get compareRowIelts => 'IELTS requirement';

  @override
  String get compareRowDeadline => 'Application deadline';

  @override
  String get compareRowCity => 'City';

  @override
  String get compareRowRequirements => 'Admission requirements';

  @override
  String get compareBestCheaper => 'Cheaper';

  @override
  String get compareBestLower => 'Lower';

  @override
  String get entryRegisterTitle => 'Sign up';

  @override
  String get entryRegisterSubtitle =>
      'Create an account with your phone number and a password.';

  @override
  String get entryPhoneLabel => 'Phone number';

  @override
  String get entryPasswordLabel => 'Password';

  @override
  String get entryPasswordConfirmLabel => 'Repeat password';

  @override
  String get entryPasswordHint => 'At least 6 characters';

  @override
  String get entryRegisterSubmit => 'Sign up';

  @override
  String get entryHaveAccount => 'Already have an account?';

  @override
  String get entrySignInLink => 'Sign in';

  @override
  String get entrySignInTitle => 'Sign in';

  @override
  String get entrySignInSubtitle =>
      'Enter the phone number and password you signed up with.';

  @override
  String get entrySignInSubmit => 'Sign in';

  @override
  String get entryNoAccount => 'No account yet?';

  @override
  String get entryRegisterLink => 'Sign up';

  @override
  String get entryErrorPhone => 'Enter the full number: 9 digits after +998.';

  @override
  String get entryErrorPasswordShort =>
      'The password must be at least 6 characters.';

  @override
  String get entryErrorPasswordMismatch => 'The passwords do not match.';

  @override
  String get entryErrorExists =>
      'This number is already signed up. Sign in with your password.';

  @override
  String get entryStudentNotice =>
      'You are a Hanguk student — sign in with the Magic Code your consultant gave you.';

  @override
  String get entryErrorNotFound => 'This number is not signed up yet.';

  @override
  String get entryErrorWrongPassword => 'Wrong password.';

  @override
  String get entryErrorLocked => 'Too many attempts. Try again in 15 minutes.';

  @override
  String get entryErrorNetwork =>
      'Could not reach the server. Check your connection and try again.';

  @override
  String get entryShowPassword => 'Show password';

  @override
  String get entryHidePassword => 'Hide password';

  @override
  String get entryLanguageLabel => 'Language';

  @override
  String get entryLanguageSheetTitle => 'Choose a language';

  @override
  String get catalogStep1 => 'Online application';

  @override
  String get catalogStep2 => 'Application fee payment';

  @override
  String get catalogStep3 => 'Offline document submission';

  @override
  String get catalogStep4 => 'Bank statement (for the university)';

  @override
  String get catalogStep5 => 'Interview';

  @override
  String get catalogStep6 => 'Results announced';

  @override
  String get catalogStep7 => 'Tuition payment';

  @override
  String get catalogStep8 => 'Certificate of Admission issued';

  @override
  String get catalogStep9 => 'Bank statement for the visa';

  @override
  String get catalogStep10 => 'Translation and apostille for the visa';

  @override
  String get catalogStep11 => 'Visa application';

  @override
  String get surveysTitle => 'Surveys';

  @override
  String get surveysLoadError => 'Couldn\'t load surveys';

  @override
  String get surveysEmptyTitle => 'No surveys yet';

  @override
  String get surveysEmptyBody => 'New surveys will appear here';

  @override
  String get surveyCompletedChip => 'Completed';

  @override
  String get surveyNewChip => 'New';

  @override
  String surveyQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$_temp0';
  }

  @override
  String get surveyFillCta => 'Fill in →';

  @override
  String surveyPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count surveys',
      one: '1 survey',
    );
    return '$_temp0';
  }

  @override
  String get surveyPendingSubtitle => 'Waiting for your answers';

  @override
  String get surveyTitleFallback => 'Survey';

  @override
  String get surveyAnswerAllRequired => 'Please answer all required questions';

  @override
  String get surveySubmitError =>
      'Couldn\'t send your answers. Please try again.';

  @override
  String get surveyThanksTitle => 'Thank you!';

  @override
  String get surveyThanksBody => 'Your answers have been received';

  @override
  String get surveyQuestionsLoadError => 'Couldn\'t load the questions';

  @override
  String get surveyNoQuestions => 'No questions found';

  @override
  String get surveyAlreadyCompleted => 'You\'ve already completed this survey';

  @override
  String get surveySubmit => 'Submit';

  @override
  String get surveyRequired => 'Required';

  @override
  String get surveyEmailHint => 'example@mail.com';

  @override
  String get surveyNumberHint => 'Enter a number';

  @override
  String get surveyLongTextHint => 'Write in detail...';

  @override
  String get surveyTextHint => 'Write your answer...';

  @override
  String get surveyPickDate => 'Pick a date';

  @override
  String get docTypeIdCard => 'Applicant\'s ID card (passport) copy';

  @override
  String get docTypeForeignPassport => 'Applicant\'s foreign passport copy';

  @override
  String get docTypePhoto => 'Photo (3.5x4.5 cm)';

  @override
  String get docTypeDiploma => 'Diploma or school certificate copy';

  @override
  String get docTypeLanguageCertificate =>
      'Language certificate copy (at least IELTS 5.5 or TOPIK 2)';

  @override
  String get docTypeOther => 'Document';

  @override
  String get docStatusLocked => 'Locked';

  @override
  String get notifPushSection => 'Recent notifications';

  @override
  String get notifMarkAllRead => 'Mark all read';

  @override
  String get appPendingApprovalNote =>
      'Awaiting counselor approval.\nWe will notify you once it\'s reviewed.';

  @override
  String get appCountrySouthKorea => 'South Korea';

  @override
  String get appRoomNotFound => 'This university doesn\'t have a room yet.';

  @override
  String get appRoomDiscussionNotFound => 'This room has no discussion yet.';

  @override
  String get appRoomDiscussionConnectError =>
      'Couldn\'t connect to the discussion.';

  @override
  String get appRoomSendError => 'Couldn\'t send the message.';

  @override
  String get appRoomNotSignedIn => 'Please sign in again.';

  @override
  String get appRoomLoadError => 'Couldn\'t load this. Please try again.';

  @override
  String get appRoomAnnouncementFallbackTitle => 'Announcement';

  @override
  String get appRoomEventFallbackTitle => 'Event';

  @override
  String get statusPendingApproval => 'Awaiting approval';

  @override
  String get statusDocumentsCollection => 'Documents being gathered';

  @override
  String get statusDocumentsTranslation => 'Documents translated';

  @override
  String get statusApostille => 'Apostille ready';

  @override
  String get statusApplicationSubmitted => 'Application submitted';

  @override
  String get statusUniversityResponse => 'University replied';

  @override
  String get statusVisaDocuments => 'Visa documents';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get chatGreeting =>
      'Hi! 👋 I\'m the Hanguk AI assistant. Ask me anything about documents, universities or the application process!';

  @override
  String get chatNoResponse => 'Sorry, I couldn\'t generate a response.';

  @override
  String get chatConnectError =>
      'Couldn\'t reach Hanguk AI. Check your connection.';

  @override
  String get chatCleared => 'Chat cleared. How can I help you?';

  @override
  String get mapLoadFailed =>
      'The map didn\'t load. Check your internet connection.';

  @override
  String get mapTapForDetails => 'Tap for details';

  @override
  String get mapProviderUnavailable =>
      'The map service is unavailable right now.';

  @override
  String get mapInitError => 'Couldn\'t start the map.';

  @override
  String get trainingGuideSpTitle => 'Study Plan writing guide';

  @override
  String get trainingGuideSpIntro =>
      'A Study Plan explains why you want to study in South Korea, the goals you have set for yourself, and what you plan to do after graduation.';

  @override
  String get trainingGuideSp1Title => '1. Purpose & motivation';

  @override
  String get trainingGuideSp1Body =>
      'Why did you choose this major? Why does South Korea — and the specific university you applied to — fit that goal?';

  @override
  String get trainingGuideSp2Title => '2. Academic plan';

  @override
  String get trainingGuideSp2Body =>
      'Which courses or research areas will you focus on? What is your Korean-language learning plan?';

  @override
  String get trainingGuideSp3Title => '3. Future plans';

  @override
  String get trainingGuideSp3Body =>
      'What do you intend to do after graduation? How will you contribute back home?';

  @override
  String get trainingGuidePsTitle => 'Personal Statement writing guide';

  @override
  String get trainingGuidePsIntro =>
      'A Personal Statement is an essay that shows who you are, what you have achieved, what interests you, and why you fit this major.';

  @override
  String get trainingGuidePs1Title => '1. Past & experience';

  @override
  String get trainingGuidePs1Body =>
      'Write about your school achievements, the olympiads or projects you joined, and the interests you developed.';

  @override
  String get trainingGuidePs2Title => '2. Personal strengths';

  @override
  String get trainingGuidePs2Body =>
      'What sets you apart from other applicants? How did you handle setbacks?';

  @override
  String get trainingGuidePs3Title => '3. Why this field?';

  @override
  String get trainingGuidePs3Body =>
      'When and how did your interest in this field start?';

  @override
  String get trainingStatusInProgress => 'In progress';

  @override
  String get trainingStatusCompleted => 'Completed';

  @override
  String get trainingStatusAbandoned => 'Stopped';

  @override
  String get trainingErrorSessionsLoad =>
      'Couldn\'t load your drafts. Please try again.';

  @override
  String get trainingErrorCreateDraft =>
      'Couldn\'t create the draft. Please try again.';

  @override
  String get trainingErrorLoadDraft =>
      'Couldn\'t open the draft. Please try again.';

  @override
  String get trainingErrorDraftConflict =>
      'Another device saved a newer draft. Please refresh to merge.';

  @override
  String get trainingErrorTrackUpdate =>
      'Couldn\'t change the writing language. Please try again.';

  @override
  String get trainingErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String get trainingInterviewAiError =>
      'The AI interviewer ran into a problem. Please try again.';

  @override
  String get trainingInterviewAnswerError =>
      'Couldn\'t process your answer. Please try again.';

  @override
  String get trainingInterviewVoiceError =>
      'Couldn\'t play the interviewer\'s voice.';

  @override
  String get trainingInterviewAudioLinkWarning =>
      'Couldn\'t save the recording link. Replay may be unavailable.';

  @override
  String get trainingInterviewFeedbackLoadError =>
      'Couldn\'t load the feedback. Please try again.';

  @override
  String get authErrorCodeNotFound =>
      'We don\'t recognise this code. Please double-check it with your counsellor.';

  @override
  String get authErrorServerUnreachable =>
      'We could not reach the server. Please check your connection and tap sign in again.';

  @override
  String get authErrorStaffBlocked =>
      'Staff members must use username/password sign-in, not a magic code.';

  @override
  String get authErrorAccountSetupBusy =>
      'The server is busy setting up your account. Please try again in 30 seconds.';

  @override
  String get authErrorLoginServer =>
      'Login server error. Please try again, or ask your counsellor to reset your account.';

  @override
  String get authErrorUnexpected =>
      'Unexpected server error. Please try again, or contact your counsellor.';

  @override
  String get authErrorCrmAccount =>
      'This account was created by your counsellor. Please use the Magic Access Code they gave you.';

  @override
  String get authErrorAlreadyRegistered =>
      'This phone number is already registered. Please sign in.';

  @override
  String get authErrorSignUpDisabled =>
      'Registration is currently disabled. Please contact an administrator.';

  @override
  String get authErrorPhoneFormat =>
      'Invalid phone number format. Please include the country code.';

  @override
  String get authErrorSignUpFailed =>
      'Couldn\'t create your account. Please try again.';

  @override
  String get a11yMenu => 'Menu';

  @override
  String get accountExportShareSubject => 'Hanguk — your data export';

  @override
  String get accountExportShareText => 'Your Hanguk data export (JSON).';

  @override
  String get accountExportError =>
      'Couldn\'t export your data. Please try again.';

  @override
  String get uniDbEventOther => 'Key date';

  @override
  String get uniDbIeqasNone => 'No IEQAS accreditation';

  @override
  String get uniDbPdfLinkInvalid =>
      'Couldn\'t open the link. Please try again.';

  @override
  String get uniDbFacultyMedicine => 'Medicine';

  @override
  String get uniDbFacultyPharmacy => 'Pharmacy';

  @override
  String get uniDbFacultyArtsPe => 'Arts & Sports';

  @override
  String get uniDbFacultyTheology => 'Theology';

  @override
  String get uniDbFacultyInterdisciplinary => 'Interdisciplinary';

  @override
  String get uniDbFacultyAll => 'All faculties';

  @override
  String get uniDbScholarshipScopeUniversity => 'University';

  @override
  String get uniDbScholarshipScopeNational => 'Government';

  @override
  String get uniDbScholarshipScopeRegional => 'Regional';

  @override
  String get uniDbScholarshipScopeFoundation => 'Foundation';

  @override
  String get uniDbScholarshipScopeDepartment => 'Department';

  @override
  String uniDbAwardTuitionPct(String pct) {
    return '$pct% tuition waiver';
  }

  @override
  String get uniDbAwardTuition => 'Tuition waiver';

  @override
  String uniDbAwardTuitionKrw(String amount) {
    return '$amount off tuition';
  }

  @override
  String uniDbAwardStipendMonthly(String amount) {
    return '$amount monthly stipend';
  }

  @override
  String get uniDbAwardStipend => 'Monthly stipend';

  @override
  String uniDbAwardAirfare(String amount) {
    return 'Airfare up to $amount';
  }

  @override
  String get uniDbAwardAirfareCovered => 'Airfare covered';

  @override
  String get uniDbAwardOther => 'Other benefit';

  @override
  String uniDbTopikDeferred(String base) {
    return '$base (can be submitted later)';
  }

  @override
  String get uniDbChangeAdmissionCycle => 'Admission cycle';

  @override
  String get uniDbChangeDates => 'Dates';

  @override
  String get uniDbChangeUpdated => 'Updated';

  @override
  String get uniDbDocApostille => 'Apostille';

  @override
  String get uniDbDocConsent => 'Consent form';

  @override
  String get uniDbDocPassport => 'Passport';

  @override
  String get uniDbDocTopik => 'TOPIK certificate';

  @override
  String get uniDbDocLanguage => 'Language certificate';

  @override
  String get uniDbDocTranscript => 'Transcript';

  @override
  String get uniDbDocDiploma => 'Diploma';

  @override
  String get uniDbDocEnrollment => 'Certificate of enrollment';

  @override
  String get uniDbDocFamily => 'Family relationship certificate';

  @override
  String get uniDbDocPowerOfAttorney => 'Power of attorney';

  @override
  String get uniDbDocFinance => 'Proof of funds';

  @override
  String get uniDbDocEntryExit => 'Entry and exit record';

  @override
  String get uniDbDocEmployment => 'Employment certificate';

  @override
  String get uniDbDocRecommendation => 'Recommendation letter';

  @override
  String get uniDbDocCitizenship => 'Proof of citizenship';

  @override
  String get uniDbDocStatement => 'Personal statement & study plan';

  @override
  String get uniDbDocAlienRegistration => 'Alien registration card';

  @override
  String get uniDbDocIdCard => 'ID card copy';

  @override
  String get uniDbDocPhoto => 'Photo';

  @override
  String get uniDbDocPortfolio => 'Portfolio';

  @override
  String get uniDbDocHealth => 'Medical certificate';

  @override
  String get uniDbDocCalendar => 'School calendar';

  @override
  String get uniDbDocTax => 'Tax payment certificate';

  @override
  String get uniDbDocBusinessRegistration =>
      'Business registration certificate';

  @override
  String get uniDbDocAward => 'Award certificate';

  @override
  String get uniDbDocApplicationForm => 'Application form';

  @override
  String get uniDbDocOther => 'Additional document';

  @override
  String get interviewErrorNoGreeting =>
      'The interviewer did not respond. Please go back and try again.';

  @override
  String get interviewErrorEndedBeforeGreeting =>
      'The call ended before the interviewer could speak. Please try again.';

  @override
  String get interviewErrorCallFailed =>
      'The call could not be connected. Please check your internet and try again.';

  @override
  String get interviewErrorServiceDown =>
      'The voice interview service is unavailable right now. Please try again a little later.';

  @override
  String get onbResultRouteLanguageCourse => 'Language course';

  @override
  String get onbResultRouteBachelor => 'Bachelor\'s';

  @override
  String get onbResultRouteMaster => 'Master\'s';

  @override
  String get onbResultRouteCollege => 'Vocational college';

  @override
  String get onbResultIntakeSpring2027 => 'Spring 2027';

  @override
  String get onbResultIntakeFall2027 => 'Fall 2027';

  @override
  String get onbResultIntakeLater => 'Later';

  @override
  String get onbResultBandHigh => 'High chance';

  @override
  String get onbResultBandHighNote =>
      'The main requirements are met — you can start on the documents.';

  @override
  String get onbResultBandMid => 'Medium chance';

  @override
  String get onbResultBandMidNote =>
      'The way is open, but 1–2 points need strengthening.';

  @override
  String get onbResultBandLow => 'High risk for now — but there is a way';

  @override
  String get onbResultBandLowNote =>
      'Language and financial documents are not enough yet.';

  @override
  String get onbResultFactorsTitle => 'What affected it';

  @override
  String get onbResultFactorKoreanStrong =>
      'TOPIK 3 or higher — the bachelor\'s requirement is met';

  @override
  String get onbResultFactorKoreanTopik2Degree =>
      'TOPIK 2 — the embassy asks for TOPIK 3 for a bachelor\'s; enough for a college';

  @override
  String get onbResultFactorKoreanMissingDegree =>
      'The embassy asks for TOPIK 3 for a bachelor\'s';

  @override
  String get onbResultFactorKoreanCollegeStrong => 'TOPIK 3 or higher';

  @override
  String get onbResultFactorKoreanCollegeTopik2 =>
      'TOPIK 2 — the college requirement is met';

  @override
  String get onbResultFactorKoreanCourseCertificate =>
      'Sejong 1A / TOPIK 1 certificate';

  @override
  String get onbResultFactorKoreanCourseMissing =>
      'A language-course visa needs TOPIK 1 or a Sejong certificate';

  @override
  String get onbResultFactorIncomeYes => 'Parents\' official income';

  @override
  String get onbResultFactorIncomeNo => 'Parents have no official income';

  @override
  String get onbResultFactorGradRecent =>
      'Graduated recently — no gap in studies';

  @override
  String get onbResultFactorGradGapLong =>
      'A long time since graduation — the study intent must be explained';

  @override
  String get onbResultFactorAgeHigh =>
      'Because of age, the study intent must be explained';

  @override
  String get onbResultUnisTitle => 'Universities that fit you';

  @override
  String get onbResultAccredited => 'Accredited';

  @override
  String get onbResultTuitionLabel => 'Tuition/semester';

  @override
  String get onbResultBankLabel => 'KDB deposit';

  @override
  String get onbResultYearlyCost => 'Estimated yearly cost';

  @override
  String get onbResultStepsTitle => 'Next 3 steps';

  @override
  String get onbResultStepSchoolDocs =>
      'Translate and apostille the school certificate and passport';

  @override
  String get onbResultStepDiplomaDocs =>
      'Translate and apostille the diploma and passport';

  @override
  String get onbResultStepApplyOnTime =>
      'Submit the documents before the university deadline';

  @override
  String get onbResultPathsTitle => 'Paths that fit you';

  @override
  String get onbResultPathLanguageCourse => 'A language course first (D-4)';

  @override
  String get onbResultPathLanguageCourseNote =>
      'Learn Korean in Korea, then move on once you have TOPIK. The language-course visa also needs TOPIK 1 or a Sejong certificate.';

  @override
  String get onbResultPathCollege => 'Vocational college';

  @override
  String get onbResultPathCollegeNote =>
      'Your TOPIK 2 is enough for a vocational college.';

  @override
  String get onbResultPathNextSeason => 'Get ready for the next intake';

  @override
  String onbResultPathNextSeasonNote(String level) {
    return 'Get the TOPIK $level certificate and apply for the next intake.';
  }

  @override
  String onbResultTariffWhy(String tariff) {
    return '$tariff — why? →';
  }

  @override
  String get onbResultCtaOperator => 'Free consultation';

  @override
  String get onbResultCtaTelegram => 'Continue in Telegram';

  @override
  String get onbResultDisclaimer =>
      'This is a preliminary assessment. The visa decision is made by the embassy.';

  @override
  String onbResultPlanTariff(String tariff) {
    return 'Recommended tariff: $tariff';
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
  String get onbTariffsTitle => 'Prices and terms';

  @override
  String get onbTariffsSubtitle =>
      'Most of it is paid after the visa is issued.';

  @override
  String onbTariffServices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services',
      one: '1 service',
    );
    return '$_temp0';
  }

  @override
  String get onbTariffPriceStandart =>
      '2 mln so\'m now + 5 mln after the visa, or 5 mln in one go';

  @override
  String get onbTariffPricePremium =>
      '3 mln now + 10 mln after the visa, or 10 mln';

  @override
  String get onbTariffPriceNoRisk => '\$5 000 in one go';

  @override
  String get onbTariffPriceHanbox => '\$2 000 or \$400 + \$200 a month';

  @override
  String get onbTariffMore => 'Details →';

  @override
  String get onbTariffsCompare => 'Compare tariffs';

  @override
  String get onbTariffExcludedTitle => 'Not included';

  @override
  String get onbTariffExContract => 'Tuition';

  @override
  String get onbTariffExApplicationFee => 'Application fee';

  @override
  String get onbTariffExBankStatement => 'Bank statement';

  @override
  String get onbTariffExFlight => 'Flight';

  @override
  String get onbTariffExVisaFee => 'Visa fee';

  @override
  String get onbTariffExLiving => 'Living costs';

  @override
  String get onbTariffExVisa => 'Visa';

  @override
  String get onbTariffDetailEyebrow => 'Tariff details';

  @override
  String get onbTariffPayTitle => 'When you pay';

  @override
  String get onbTariffPayContract => 'Contract';

  @override
  String get onbTariffPayContractWhen => 'When the work starts';

  @override
  String get onbTariffPayVisa => 'Visa issued';

  @override
  String get onbTariffPayVisaWhen => 'When the visa is in your hands';

  @override
  String get onbTariffPayVisaDays =>
      'Within 7 working days after the visa is issued';

  @override
  String get onbTariffPayStart => 'At the start';

  @override
  String get onbTariffPayMonthly => 'Every month';

  @override
  String onbTariffMln(int n) {
    return '$n mln';
  }

  @override
  String get onbTariffOrOnceStandart => 'Or 5 mln so\'m in one go.';

  @override
  String get onbTariffOrOncePremium => 'Or 10 mln so\'m in one go.';

  @override
  String get onbTariffOrOnceHanbox =>
      'Or \$2 000 in one go, or in instalments.';

  @override
  String get onbTariffIncludedTitle => 'What\'s included';

  @override
  String get onbTariffIncUniChoice => 'Choosing a university';

  @override
  String get onbTariffIncDocsList => 'Document list and check';

  @override
  String get onbTariffIncTranslation => 'Help with translation and apostille';

  @override
  String get onbTariffIncStudyPlan => 'Study plan and motivation letter';

  @override
  String get onbTariffIncApply => 'Submitting the application';

  @override
  String get onbTariffIncInterview => 'Interview preparation';

  @override
  String get onbTariffIncVisaDocs => 'Visa documents';

  @override
  String get onbTariffIncDorm => 'Dormitory placement';

  @override
  String get onbTariffIncFirstWeek => 'Help in the first week in Korea';

  @override
  String get onbTariffIncApplyUpTo3 =>
      'Applying to up to 3 universities for you';

  @override
  String get onbTariffIncInterviewQuestions =>
      'Interview preparation (you get the questions that may come up)';

  @override
  String get onbTariffIncDocsPrep =>
      'Preparing documents (translation, apostille)';

  @override
  String get onbTariffIncPost => 'Postage';

  @override
  String get onbTariffIncSimBank => 'SIM card and bank card';

  @override
  String get onbTariffIncInterviewAi =>
      'Interview preparation (practice with AI)';

  @override
  String get onbTariffIncBankShot1Day => 'Bank account (simple, 1 day)';

  @override
  String get onbTariffIncBankShot1Month => 'Bank account (1 month)';

  @override
  String get onbTariffIncEmbassyDocs =>
      'Preparing embassy documents (translation, apostille)';

  @override
  String get onbTariffIncStudyPlanAi =>
      'Help writing the study plan (prepared with AI)';

  @override
  String get onbTariffIncPickup => 'Meeting you in Korea';

  @override
  String get onbTariffIncContractPaid => 'Tuition paid by the company';

  @override
  String get onbTariffIncFlightTicket => 'Plane ticket bought for you';

  @override
  String get onbTariffIncFlatMonth => 'A flat found and its first month paid';

  @override
  String get onbTariffIncAppFee => 'Application fee';

  @override
  String get onbTariffIncHanboxLessons =>
      '1 year of live online lessons (in the Hanguk Academy app), groups of 11–15, goal — TOPIK 2';

  @override
  String get onbTariffIncHanboxLaptop =>
      'A laptop and textbooks are included in the price';

  @override
  String get onbTariffIncHanboxFirstLesson => 'The first lesson is free';

  @override
  String get onbTariffIncHanboxStandart =>
      'After the course — Standart consulting free (TOPIK 2, 80% attendance, full payment)';

  @override
  String get onbTariffFaqTitle => 'Questions and answers';

  @override
  String onbTariffMlnSom(int n) {
    return '$n mln so\'m';
  }

  @override
  String onbTariffFaqNoVisaQ(String amount) {
    return 'If the visa is not issued, do I pay $amount?';
  }

  @override
  String onbTariffFaqNoVisaA(String amount) {
    return 'No. With the two-step payment, $amount is paid only after the visa is issued.';
  }

  @override
  String get onbTariffFaqWhenQ => 'When do I make the payment after the visa?';

  @override
  String get onbTariffFaqWhenA =>
      'Within 7 working days after the visa is issued.';

  @override
  String get onbTariffFaqContractQ => 'Who pays the tuition?';

  @override
  String get onbTariffFaqContractA =>
      'You pay the university tuition yourself — it is not included in the tariff price.';

  @override
  String get onbTariffFaqContractANoRisk =>
      'The company pays the tuition — it is included in the NO RISK price.';

  @override
  String get onbTariffCta => 'Get advice on this tariff';

  @override
  String get onbTariffContractPdf => 'Sample contract (PDF)';

  @override
  String get onbWelcomeTitle => 'Find out your visa chances [in 2 minutes]';

  @override
  String get onbWelcomeBody =>
      'Save time: answer a few short questions and get an honest assessment';

  @override
  String get onbWelcomeCta => 'Check my chances';

  @override
  String get onbWelcomeCatalog => 'Browse universities';

  @override
  String get onbWelcomeClientCode => 'I have a client code';

  @override
  String get onbQuizContinue => 'Continue';

  @override
  String get onbQuizBack => 'Back';

  @override
  String get onbQuizQ1 => 'What do you want to study in Korea?';

  @override
  String get onbQuizRouteCourse => 'Language course — learn Korean';

  @override
  String get onbQuizRouteBachelor => 'Bachelor\'s — university, 4 years';

  @override
  String get onbQuizRouteMaster => 'Master\'s — after a bachelor\'s';

  @override
  String get onbQuizRouteCollege => 'Vocational college — a 2–3 year trade';

  @override
  String onbQuizGradYearOrEarlier(String year) {
    return '$year or earlier';
  }

  @override
  String get onbQuizStillStudying => 'Still studying';

  @override
  String get onbQuizQ3 => 'What is your Korean level?';

  @override
  String get onbQuizQ3Hint =>
      'Pick by your official certificate. The embassy does not accept an application without one.';

  @override
  String get onbQuizKoreanNone => 'I don\'t speak Korean';

  @override
  String get onbQuizKoreanLearning => 'Learning, no certificate';

  @override
  String get onbQuizKoreanTopik1 => 'TOPIK 1 or a Sejong Hakdang certificate';

  @override
  String get onbQuizKoreanTopik2 => 'TOPIK 2';

  @override
  String get onbQuizKoreanTopik3 => 'TOPIK 3';

  @override
  String get onbQuizKoreanUnknown => 'Not sure';

  @override
  String get onbQuizQ5 => 'Do your parents have an official income?';

  @override
  String get onbQuizIncomeYes => 'Yes';

  @override
  String get onbQuizIncomeNo => 'No';

  @override
  String get onbQuizIntakeSpring2027 => 'Spring 2027 (March)';

  @override
  String get onbQuizIntakeFall2027 => 'Fall 2027 (September)';

  @override
  String get onbQuizIntakeLater => 'Later';

  @override
  String get onbContactTitle => 'Detailed plan and list of universities';

  @override
  String get onbContactSubtitle =>
      'An operator will review your answers and call you within 10 minutes.';

  @override
  String get onbContactAfterHours =>
      'We\'re outside working hours now. We\'ll call you tomorrow at 10:00.';

  @override
  String get onbContactName => 'Your name';

  @override
  String get onbContactPhone => 'Phone';

  @override
  String get onbContactPhoneError => 'Check the number';

  @override
  String get onbContactNameError => 'Enter your name';

  @override
  String get onbContactNetworkError =>
      'Couldn\'t send. Check your connection and try again.';

  @override
  String get onbContactTelegram => 'Also send the plan to my Telegram';

  @override
  String get onbContactCta => 'Have an operator call me';

  @override
  String get onbContactHours =>
      'Working hours Mon–Sat 09:40–18:00. At other times we\'ll call the next day at 10:00.';

  @override
  String onbContactSuccess(String name) {
    return 'Thank you, $name! An operator will call you within 10 minutes.';
  }

  @override
  String get onbContactBackToResult => 'Back to the result';

  @override
  String get onbContactAfterHoursToday =>
      'We\'re outside working hours now. We\'ll call you today at 10:00.';

  @override
  String get onbContactAfterHoursMonday =>
      'We\'re outside working hours now. We\'ll call you on Monday at 10:00.';

  @override
  String get onbQuizAgeQ => 'How old are you?';

  @override
  String get onbQuizGradQ => 'When did you finish your last school?';

  @override
  String get onbQuizIeltsQ => 'Do you have an IELTS score?';

  @override
  String get onbQuizIeltsNone => 'None, or below 5.5';

  @override
  String get onbQuizIelts55 => 'IELTS 5.5';

  @override
  String get onbQuizIelts60 => 'IELTS 6.0';

  @override
  String get onbQuizIelts65 => 'IELTS 6.5 or higher';

  @override
  String get onbQuizIeltsUnknown => 'Not sure';

  @override
  String get onbQuizPayerQ => 'Who pays for the studies?';

  @override
  String get onbQuizPayerParentsOption => 'My parents';

  @override
  String get onbQuizPayerSelfOption => 'Myself';

  @override
  String get onbQuizPayerSponsorOption => 'A sponsor or relative';

  @override
  String get onbQuizRegionQ => 'Which region do you live in?';

  @override
  String get onbQuizIntakeQ => 'When do you want to start?';

  @override
  String get onbResultFactorEnglishStrong =>
      'IELTS 5.5 or higher — for English-taught programmes';

  @override
  String get onbResultPartner => 'Official partner';

  @override
  String get onbResultLanguageLabel => 'Language';

  @override
  String get onbQuizKoreanTopik4 => 'TOPIK 4 or higher';

  @override
  String get onbQuizKdbQ => 'Can you put a deposit in the student\'s name?';

  @override
  String onbQuizKdbHint(String low, String high, String months) {
    return 'Required for the visa: $low (other cities) or $high (Seoul, Gyeonggi, Incheon) in a KDB Bank Uzbekistan account in the student\'s name, for at least $months month(s). It is not a payment — the money stays in the student\'s account.';
  }

  @override
  String get onbQuizKdbReady => 'Yes, the money is ready now';

  @override
  String get onbQuizKdbByIntake => 'We will have it before the intake';

  @override
  String get onbQuizKdbNo => 'No, we can\'t';

  @override
  String get onbQuizKdbUnknown => 'Not sure';

  @override
  String get onbResultFactorKoreanMasterStrong =>
      'TOPIK 4 or higher — the master\'s requirement is met';

  @override
  String get onbResultFactorKoreanTopik3Master =>
      'TOPIK 3 — the embassy asks for TOPIK 4 for a master\'s';

  @override
  String get onbResultFactorKoreanMissingMaster =>
      'The embassy asks for TOPIK 4 for a master\'s';

  @override
  String get onbResultFactorKoreanCollegeMissing =>
      'The embassy asks for TOPIK 2 for a college';

  @override
  String get onbResultFactorKdbReady =>
      'The KDB deposit is ready in the student\'s name';

  @override
  String get onbResultFactorKdbByIntake =>
      'The KDB deposit is not there yet — needed before applying';

  @override
  String get onbResultFactorKdbNo => 'No KDB deposit — the embassy requires it';

  @override
  String get onbResultBandLowNoteLanguage =>
      'The language certificate is below the embassy\'s requirement — without it the application is refused without an interview.';

  @override
  String get onbResultBandLowNoteMoney =>
      'The financial requirement (a KDB deposit in the student\'s name and the parents\' papers) is not met yet.';

  @override
  String get onbQuizQ1Hint =>
      'The result follows the visa rules for this route.';

  @override
  String get onbQuizGradHint =>
      'School, lyceum, college or university — whichever was last.';

  @override
  String get onbQuizGradQMaster => 'When did you finish your bachelor\'s?';

  @override
  String get onbQuizIeltsHint =>
      'Needed for English-taught programmes. Only the regular IELTS (not Online), taken in the last 2 years.';

  @override
  String get onbQuizIncomeHint =>
      'For example a salary certificate from work (my.gov.uz) or business and tax papers. The embassy asks for the parents\' papers.';

  @override
  String onbWelcomeCallTimer(String minutes) {
    return 'Our operator will contact you within $minutes minutes';
  }

  @override
  String onbResultStepLanguagePrep(String level) {
    return 'Prepare for the TOPIK $level certificate';
  }

  @override
  String onbResultStepLanguagePrepEnglish(String level) {
    return 'Prepare for TOPIK $level or IELTS 5.5';
  }

  @override
  String onbResultStepDeposit(String low, String high, String months) {
    return 'Open the KDB deposit in the student\'s name: $low–$high, for at least $months month(s)';
  }

  @override
  String get onbResultStepParentsDocs =>
      'Prepare the parents\' income or property papers (my.gov.uz)';

  @override
  String get onbResultPathEnglishTrack => 'An English-taught programme';

  @override
  String get onbResultPathEnglishTrackNote =>
      'With IELTS 5.5, apply to a programme that does not ask for Korean.';

  @override
  String get onbResultPathDeposit => 'Prepare the KDB deposit';

  @override
  String onbResultPathDepositNote(String low, String high, String months) {
    return '$low–$high in the student\'s name for at least $months month(s) — required for the visa.';
  }

  @override
  String get onbResultPathParentsDocs => 'The parents\' papers';

  @override
  String get onbResultPathParentsDocsNote =>
      'Official work, business or property papers — the embassy asks for these.';

  @override
  String get catalogGuestUniTitle => 'Guest University';

  @override
  String get catalogGuestUniWhere => 'In Uzbekistan now';

  @override
  String get catalogGuestUniBadge => 'Delegation visiting Samarkand';

  @override
  String get catalogAiResultsTitle => 'Results';

  @override
  String get catalogAiSearching => 'AI is searching…';

  @override
  String catalogAiFields(String fields) {
    return 'Programs: $fields';
  }

  @override
  String fdIntakeLabel(String season) {
    return '$season intake';
  }

  @override
  String get fdSearchHint => 'Search universities';

  @override
  String get fdCellLanguage => 'Language';

  @override
  String get fdCellDeadline => 'Deadline';

  @override
  String get fdAdmissionUnknown => 'Admission ?%';

  @override
  String fdCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get fdBannerUniversities => 'universities';

  @override
  String get fdBannerSubtitle => 'By field · city · TOPIK';

  @override
  String get fdSkip => 'Skip';

  @override
  String get fdSave => 'Save';

  @override
  String get fdPrevious => 'Previous';

  @override
  String get fdNext => 'Next';

  @override
  String get fdNavUniversities => 'Universities';

  @override
  String get fdNavMap => '360° map';

  @override
  String get fdNavPrepare => 'Preparation';

  @override
  String get fdPrepareEyebrow => 'Getting ready for';

  @override
  String get fdPrepareTitle => 'university';

  @override
  String fdPrepareStudyPlanSteps(int done, int total) {
    return '$done / $total steps';
  }

  @override
  String get fdPrepareStudyPlanTitle => 'Write your Study Plan';

  @override
  String get fdPrepareStudyPlanBody =>
      'Write your study plan in 4 steps; Hanguk AI gives feedback.';

  @override
  String get fdPrepareNew => 'New';

  @override
  String fdPrepareInterviewDone(int n) {
    return 'Practices: $n';
  }

  @override
  String get fdPrepareInterviewTitle => 'Interview practice';

  @override
  String get fdPrepareInterviewBody =>
      'Practise 8 questions out loud with the Hanguk AI interviewer.';

  @override
  String get fdPrepareAskTitle => 'Ask Hanguk AI';

  @override
  String get fdPrepareAskBody => 'About documents, visas, dormitories';

  @override
  String get fdRecentSearches => 'Recent searches';

  @override
  String fdCountTa(int count) {
    return '$count';
  }

  @override
  String get fdPopularCities => 'Popular cities';

  @override
  String get fdFieldIt => 'IT';

  @override
  String get fdFieldBusiness => 'Business';

  @override
  String get fdFieldEngineering => 'Engineering';

  @override
  String get fdFieldMedicine => 'Medicine';

  @override
  String get fdFieldDesign => 'Design';

  @override
  String get fdFieldTourism => 'Tourism';

  @override
  String get fdFieldEducation => 'Education';

  @override
  String get fdRegionSeoul => 'Seoul';

  @override
  String get fdOther => 'Other';

  @override
  String get fdFilterTitleLead => 'What university';

  @override
  String get fdFilterTitleMark => 'do you need?';

  @override
  String get fdSectionField => 'Field';

  @override
  String get fdSectionCity => 'City';

  @override
  String get fdSectionDegree => 'Degree';

  @override
  String get fdSectionTopik => 'TOPIK required for admission';

  @override
  String get fdAny => 'Any';

  @override
  String get fdTopikNone => 'Not required';

  @override
  String get fdSectionFee => 'Tuition / semester';

  @override
  String fdFeeUpTo(String amount) {
    return 'Up to $amount';
  }

  @override
  String get fdSectionType => 'Type';

  @override
  String fdShowUniversities(int count) {
    return 'Show $count universities →';
  }

  @override
  String get fdMatchingUniversities => 'matching universities';

  @override
  String fdOfTotal(int total) {
    return 'of $total';
  }

  @override
  String get fdSegLow => 'Low';

  @override
  String get fdSegMid => 'Fair';

  @override
  String get fdSegGood => 'Good';

  @override
  String get fdSegHigh => 'High';

  @override
  String get fdSegVeryHigh => 'Very high';

  @override
  String get fdAssessTitleLead => 'Can I really go';

  @override
  String get fdAssessTitleMark => 'to Korea?';

  @override
  String get fdAssessTopik => 'My Korean (TOPIK)';

  @override
  String get fdAssessGpa => 'School certificate average';

  @override
  String get fdAssessBank => 'Bank balance (D-2)';

  @override
  String fdAssessBankNeed(String amount) {
    return '$amount required';
  }

  @override
  String fdMln(int n) {
    return '₩${n}M';
  }

  @override
  String get fdLanguageCourse => 'Language course';

  @override
  String get fdAssessRefused => 'Has a visa been refused before?';

  @override
  String get fdNo => 'No';

  @override
  String get fdYes => 'Yes';

  @override
  String get fdAssessSeeReport => 'See the report →';

  @override
  String fdAssessAdmissionCount(int n) {
    return 'Admission · $n universities';
  }

  @override
  String get fdVisa => 'Visa';

  @override
  String fdAssessTopikHint(int level, String uni, String word) {
    return 'TOPIK $level → $uni admission becomes «$word»';
  }

  @override
  String get fdReportNameError => 'Enter your name';

  @override
  String get fdReportPhoneError => 'Enter the full phone number';

  @override
  String get fdReportNetworkError =>
      'Couldn\'t send. Check the connection and try again.';

  @override
  String get fdShare => 'Share';

  @override
  String get fdVerdictYes => 'YES';

  @override
  String get fdVerdictMaybe => 'MAYBE';

  @override
  String get fdVerdictNotYet => 'NOT YET';

  @override
  String get fdVerdictYesNote =>
      'Your figures are enough — you can start the documents.';

  @override
  String get fdVerdictMaybeNote =>
      'Raise one or two figures and the answer becomes «YES».';

  @override
  String get fdVerdictNotYetNote =>
      'The figures aren\'t there yet — start with the steps below.';

  @override
  String get fdReportFixesTitle => 'What to do';

  @override
  String get fdReportAdmission => 'University admission';

  @override
  String fdReportOpenOf(int total, int open) {
    return '$open of $total open';
  }

  @override
  String get fdReportVisa => 'D-2 visa';

  @override
  String get fdReportStudy => 'Studying in Korea';

  @override
  String fdFixBank(String amount) {
    return 'Bring the bank balance to $amount';
  }

  @override
  String fdFixTopik(int level) {
    return 'Reach TOPIK $level';
  }

  @override
  String fdGainVisa(int n) {
    return 'visa +$n%';
  }

  @override
  String fdGainAdmission(int n) {
    return 'admission +$n%';
  }

  @override
  String get fdReportFormLead => 'We\'ll send the report';

  @override
  String get fdReportFormFree => 'free';

  @override
  String get fdReportFormTail => '';

  @override
  String get fdReportName => 'First and last name';

  @override
  String get fdReportSend => 'Send';

  @override
  String get fdSentThanks => 'Thank you';

  @override
  String fdSentBody(String phone) {
    return 'The report was sent to $phone. Your consultant will call within 24 hours.';
  }

  @override
  String get fdSentMeanwhile => 'Meanwhile';

  @override
  String get fdSentDocsTitle => 'Document list';

  @override
  String fdSentDocsBody(String uni, int count) {
    return '$count documents for $uni';
  }

  @override
  String fdSentTopikTitle(int level) {
    return 'Prepare for TOPIK $level';
  }

  @override
  String get fdSentBack => 'Back to universities';

  @override
  String get fdSentConsultant => 'Your consultant';

  @override
  String get fdSentCall => 'Call';

  @override
  String get fdUniTuitionSem => 'Tuition / sem';

  @override
  String get fdUniTuitionYear => 'Tuition / year';

  @override
  String get fdUniDeadline => 'Document deadline';

  @override
  String fdUniFacultiesSummary(int faculties, int majors) {
    return '$faculties faculties · $majors programmes';
  }

  @override
  String fdUniAllMajors(int count) {
    return 'All $count programmes →';
  }

  @override
  String get fdSaved => 'Saved';

  @override
  String get fdUniCta => 'Can I really go to Korea?';

  @override
  String fdResultsMatching(int count) {
    return '$count matching universities';
  }

  @override
  String get fdResultsBestFirst => 'best match first';

  @override
  String get fdSlotDropHere => 'Drop here';

  @override
  String fdSlotNumber(int n) {
    return 'Slot $n';
  }

  @override
  String get fdSlotEmpty => 'empty';

  @override
  String get fdAddToSlot => 'Add to a slot';

  @override
  String get fdRemoveFromSlot => 'Remove from the slot';

  @override
  String fdInSlot(int n) {
    return '✓ In slot $n';
  }

  @override
  String get fdSlotsFull => 'All three slots are taken. Free one first.';

  @override
  String get fdBestThreeTitle => 'Pick your best 3';

  @override
  String fdBestThreeBody(int count) {
    return 'from $count — two at a time';
  }

  @override
  String get fdDuelTitleLead => 'Your best';

  @override
  String get fdDuelTitleMark => '3';

  @override
  String fdDuelCompared(int count) {
    return '$count compared';
  }

  @override
  String get fdOr => 'OR';

  @override
  String get fdDuelLegend => '= champion, goes into a slot';

  @override
  String get fdDuelPick => 'Pick this one';

  @override
  String get fdChosenTitleMark => 'Great';

  @override
  String get fdChosenTitleTail => 'choice!';

  @override
  String get fdChosenBodyThree =>
      'Your three universities are ready. Let\'s find out which are open to you.';

  @override
  String fdChosenBody(int count) {
    return 'Your $count universities are ready. Let\'s find out which are open to you.';
  }

  @override
  String get fdChosenNext => 'Now the big question';

  @override
  String get fdChosenAdmission => 'Can I get into these?';

  @override
  String get fdChosenVisa => 'Will I get the visa?';

  @override
  String get fdChosenEmpty =>
      'The slots are still empty. Add universities from the results.';

  @override
  String get fdCompareTitle => 'Compare';

  @override
  String fdCompareCount(int count) {
    return '$count universities';
  }

  @override
  String get fdCompareCity => 'City';

  @override
  String get fdCompareType => 'Type';

  @override
  String get fdCompareAdmission => 'Admission';

  @override
  String get fdSavedTitle => 'Saved';

  @override
  String get fdSavedCompareThree => 'Compare all three';

  @override
  String get fdSavedCompareTwo => 'Compare both';

  @override
  String get fdSavedCompareBody => 'Fee, language and deadline side by side';

  @override
  String get fdSavedEmpty =>
      'Nothing saved yet. On the home screen, swipe a card right or tap ♡.';

  @override
  String get fdUnsave => 'Remove from saved';

  @override
  String get fdOddsLead => 'My admission chance';

  @override
  String get fdStampSave => 'SAVE';

  @override
  String get fdStampSkip => 'SKIP';

  @override
  String get fdSwipeHint => 'Try swiping';

  @override
  String get fdQsRanking => 'world ranking';

  @override
  String get fdPerSemShort => '/ sem';

  @override
  String get fdPerYearShort => '/ year';

  @override
  String get fdCodeTitleLead => 'Your client';

  @override
  String get fdCodeTitleMark => 'code';

  @override
  String get fdCodeBody =>
      'Enter the 8-character code your consultant gave you — your application status opens.';

  @override
  String get fdCodeSubmit => 'Sign in';

  @override
  String get fdCodeNoCode => 'No code? Free consultation:';

  @override
  String fdCodeCell(int n) {
    return 'Code character $n';
  }

  @override
  String fdMapKicker(int count) {
    return 'Across Korea · $count universities';
  }

  @override
  String get fdMapTitleMark => 'map';

  @override
  String get fdMapLabel => 'KOREA · 대한민국';

  @override
  String fdMapPin(String city, int count) {
    return '$city: $count universities';
  }

  @override
  String get fdMapZoomIn => 'Zoom in';

  @override
  String get fdMapZoomOut => 'Zoom out';

  @override
  String get fdMapOpen360 => 'Open the 360° view';

  @override
  String get fdMapEmpty => 'No university matches this filter.';

  @override
  String fdMapCardOf(int n, int total) {
    return '$n / $total';
  }

  @override
  String get fdNavApplication => 'Application';

  @override
  String get fdNavDocuments => 'Documents';

  @override
  String get fdJourneyTitle => 'Application progress';

  @override
  String get fdJourneyCurrent => 'Current stage';

  @override
  String fdJourneyNext(String stage) {
    return 'Next stage: $stage';
  }

  @override
  String get fdJourneyDone => 'Every stage is done';

  @override
  String get fdJourneyWaiting =>
      'Waiting for the consultant to confirm your application';

  @override
  String get fdJourneyEmpty => 'No application yet';

  @override
  String get fdJourneyEmptyBody =>
      'Once your consultant attaches a university, its progress shows here.';

  @override
  String get fdJourneyBrowse => 'Browse universities';

  @override
  String get fdJourneyRoom => 'University room';

  @override
  String get fdConsultantRole => 'Consultant · answers your questions';

  @override
  String get fdDocsTitle => 'My documents';

  @override
  String get fdDocsAccepted => 'Accepted documents';

  @override
  String fdDocsNeedMore(int n) {
    return '$n more needed';
  }

  @override
  String fdDocsUnderReview(int n) {
    return '$n under review';
  }

  @override
  String get fdDocsAllAccepted => 'Everything is accepted';

  @override
  String get fdDocAccepted => 'Accepted';

  @override
  String get fdDocNeeded => 'Needed';

  @override
  String get fdDocReview => 'Under review';

  @override
  String get fdDocUpload => 'Upload';

  @override
  String get fdDocView => 'View';

  @override
  String get fdDocRemove => 'Remove';

  @override
  String get accountMoreLabel => 'More';

  @override
  String get fdPlanTitle => 'Study Plan';

  @override
  String get fdPlanStepGoal => 'Goal';

  @override
  String get fdPlanStepKorea => 'Why Korea';

  @override
  String get fdPlanStepUni => 'Why this university';

  @override
  String get fdPlanStepFuture => 'Future plan';

  @override
  String fdPlanStepOf(int n, int total) {
    return 'Step $n · of $total';
  }

  @override
  String get fdPlanQ1Head => 'Your';

  @override
  String get fdPlanQ1Mark => 'goal?';

  @override
  String get fdPlanQ1Hint =>
      '3–5 sentences. What do you want to study and why do you need it? Be specific.';

  @override
  String get fdPlanQ2Head => 'Why';

  @override
  String get fdPlanQ2Mark => 'Korea?';

  @override
  String get fdPlanQ2Hint =>
      '3–5 sentences. Write a personal reason: family, career, language, experience. Avoid generalities.';

  @override
  String get fdPlanQ3Head => 'Why this';

  @override
  String get fdPlanQ3Mark => 'university?';

  @override
  String get fdPlanQ3Hint =>
      '3–5 sentences. Why do this university\'s programme, lab or major suit you? Give a concrete example.';

  @override
  String get fdPlanQ4Head => 'Your plan after';

  @override
  String get fdPlanQ4Mark => 'graduation?';

  @override
  String get fdPlanQ4Hint =>
      '3–5 sentences. What will you do after your studies: work, a master\'s or going home? Write concrete steps.';

  @override
  String get fdPlanHintField => 'Write here…';

  @override
  String get fdPlanWarnTitle => 'Important: do not submit AI-written text';

  @override
  String get fdPlanWarnBody =>
      'Universities detect AI text. What you write here is yours alone. Hanguk AI only gives feedback.';

  @override
  String get fdPlanFeedback => 'Get feedback';

  @override
  String get fdPlanFeedbackBusy => 'Analysing…';

  @override
  String get fdPlanWriteFirst => 'Write this step first.';

  @override
  String get fdPlanSheetTitle => 'Hanguk AI feedback';

  @override
  String get fdPlanStrengths => 'Strengths';

  @override
  String get fdPlanImprove => 'To improve';

  @override
  String get fdPlanNext => 'Next step';

  @override
  String get fdPlanClose => 'Close';

  @override
  String get fdPlanLoadFailed =>
      'Study Plan did not open. Check your connection and try again.';

  @override
  String get fdInterviewTitle => 'Interview practice';

  @override
  String get fdInterviewAi => 'Hanguk AI · interviewer';

  @override
  String fdInterviewStyle(String university) {
    return 'In the style of $university\'s admissions panel';
  }

  @override
  String get fdInterviewTip =>
      'Speak clearly at a moderate pace · 60–90 seconds';

  @override
  String get fdInterviewMute => 'Mute microphone';

  @override
  String get fdInterviewUnmute => 'Unmute microphone';

  @override
  String get fdInterviewMuted =>
      'Microphone off — the interviewer cannot hear you';

  @override
  String get fdCodeScan => 'Scan QR code';

  @override
  String get fdScanTitle => 'Scan the QR code';

  @override
  String get fdScanHint =>
      'Hold the QR code your consultant gave you inside the frame';

  @override
  String get fdScanNoCode =>
      'This QR code has no client code. Type the code instead.';

  @override
  String get fdScanNoCamera =>
      'Camera access is off. Allow it in the phone\'s settings, or type the code instead.';

  @override
  String get fdScanFailed => 'The camera did not open. Type the code instead.';

  @override
  String get fdPlanDictate => 'Dictate';

  @override
  String get fdPlanDictateStop => 'Stop dictation';

  @override
  String get fdPlanListening => 'Listening… speak now';

  @override
  String get fdPlanDictateUnavailable =>
      'Speech-to-text did not work on this phone. Check the microphone permission.';

  @override
  String get ucTitle => 'University choice';

  @override
  String get ucSubtitle => 'Universities your consultant picked for you';

  @override
  String get ucNeedsAnswerTitle => 'Your answer is needed';

  @override
  String get ucNeedsAnswerBody =>
      'Look at each university and tap \"I agree\" or \"Ask for a change\".';

  @override
  String ucRank(int rank) {
    return 'CHOICE $rank';
  }

  @override
  String get ucPartner => 'Partner';

  @override
  String get ucStatusOffered => 'Waiting for your answer';

  @override
  String get ucStatusAccepted => 'Consultant is confirming';

  @override
  String get ucStatusChangeRequested => 'Change requested';

  @override
  String get ucStatusPartner => 'Partner — no answer needed';

  @override
  String get ucStatusConfirmed => 'Confirmed';

  @override
  String get ucConfirmedNote =>
      'Confirmed — your application is being prepared.';

  @override
  String get ucChangeSentNote =>
      'Your consultant will offer another university soon.';

  @override
  String get ucFitOk => 'Your score fits';

  @override
  String get ucFitGap => 'Score below the minimum';

  @override
  String ucDeadline(String date) {
    return 'Apply by $date';
  }

  @override
  String ucContract(String amount) {
    return 'Tuition from $amount';
  }

  @override
  String get ucAccept => 'I agree';

  @override
  String get ucRequestChange => 'Ask for a change';

  @override
  String get ucChangeQuestion => 'Why doesn\'t this university suit you?';

  @override
  String get ucReasonCity => 'The city doesn\'t suit me';

  @override
  String get ucReasonPrice => 'Tuition is too high';

  @override
  String get ucReasonMajor => 'I want a different major';

  @override
  String get ucReasonOther => 'Another reason';

  @override
  String get ucChangeNote => 'Comment (optional)';

  @override
  String get ucChangeSend => 'Send to consultant';

  @override
  String get ucSendError => 'Couldn\'t send. Please try again.';

  @override
  String get ucEmpty => 'Your consultant hasn\'t offered any universities yet.';

  @override
  String ucBannerPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count universities are waiting for your answer',
      one: '1 university is waiting for your answer',
    );
    return '$_temp0';
  }

  @override
  String get ucResultAccepted => 'Admitted 🎓';

  @override
  String get ucResultRejected => 'Not admitted';

  @override
  String get ucCongratsTitle => 'Congratulations!';

  @override
  String ucCongratsBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You were admitted to $count universities',
      one: 'You were admitted to 1 university',
    );
    return '$_temp0';
  }

  @override
  String get ucFinalRecommended =>
      'Your consultant recommends this as your final university';

  @override
  String get ucFinalGo => 'I\'ll go to this university';

  @override
  String get ucFinalChosen => '✓ You chose this university';

  @override
  String get fdNavAssess => 'ADMISSION';

  @override
  String get fdNavNeedsClientCode =>
      'A client code is needed first — the consultant sends it by SMS';

  @override
  String fdListTitle(int count) {
    return '$count match you';
  }

  @override
  String get fdModeAdmission => 'Admission %';

  @override
  String get fdModeVisa => 'Visa %';

  @override
  String get fdModeMap => 'Map';

  @override
  String get fdBoardMatchLabel => 'MATCHING UNIVERSITIES';

  @override
  String fdOfTotalShort(int total) {
    return '/ $total';
  }

  @override
  String get fdBoardVisaTitle => 'D-2 VISA';

  @override
  String get fdBoardVisaSub => 'visa chance · ';

  @override
  String get fdBoardVisaAsk => 'tap to assess';

  @override
  String get fdGaugeLow => 'low';

  @override
  String get fdGaugeMid => 'medium';

  @override
  String get fdGaugeHigh => 'high';

  @override
  String get fdBoardStripTitle => 'Matching now';

  @override
  String get fdBoardStripHint => 'tap → details';

  @override
  String get fdBoardStripEmpty => 'None match — loosen the filter';

  @override
  String get fdUniAdmissionLabel => 'ADMISSION';

  @override
  String get fdUniNoteHigh => 'High chance';

  @override
  String get fdUniNoteReal => 'Real, needs work';

  @override
  String get fdUniNoteDream => 'A dream — a gamble';

  @override
  String get fdUniVisaNote => 'depends on you, not on the university';

  @override
  String get fdUniAskAssess => 'Tap to assess →';

  @override
  String get fdUniBoostTitle => 'RAISE THE CHANCE — tap, see the result';

  @override
  String get fdUniBoostStart =>
      'Start the assessment — the chances appear here';

  @override
  String get fdUniBoostApplied => 'Chances updated ↑';

  @override
  String fdUniAddPick(int count) {
    return '♥ Add to my picks · $count/3';
  }

  @override
  String fdUniInPick(int count) {
    return '✓ In my picks · $count/3';
  }

  @override
  String fdUniPickAdded(int count) {
    return 'Added · $count/3';
  }

  @override
  String fdPickedHint(int count) {
    return '$count champions — now the most important question.';
  }

  @override
  String get fdPickedVisaTitle => 'OVERALL D-2 VISA';

  @override
  String fdPickedWithConsultant(int n) {
    return '· with a consultant ~$n%';
  }

  @override
  String get fdPickedCta => 'Can I go to Korea? →';

  @override
  String get fdPickedRemove => 'Remove';

  @override
  String get fdReportEyebrow => 'CAN I GO TO KOREA?';

  @override
  String get fdReportHeadYes => 'Yes, for real.';

  @override
  String get fdReportHeadMaybe => 'Maybe.';

  @override
  String get fdReportHeadNotYet => 'Not yet.';

  @override
  String fdReportJobsLeft(int n) {
    return '$n tasks left.';
  }

  @override
  String get fdReportBestAdmission => 'BEST ADMISSION';

  @override
  String get fdReportVisaCard => 'D-2 VISA';

  @override
  String fdReportWithConsultant(int n) {
    return '→ $n% with a consultant';
  }

  @override
  String fdReportJobsTitle(int n) {
    return '$n TASKS';
  }

  @override
  String get fdReportCta => 'Get a free call →';

  @override
  String get fdLeadTitle => 'A consultant will call';

  @override
  String fdLeadSub(int n) {
    return 'The report and a $n-task plan — free from a consultant. They call within 10 minutes.';
  }

  @override
  String get fdLeadHintA => 'After sending, an SMS brings your 8-character ';

  @override
  String get fdLeadHintB => 'client code';

  @override
  String get fdLeadHintC =>
      ' — it opens the application and documents sections.';

  @override
  String get fdCodeTitle => 'I have a client code';

  @override
  String get fdCodeSub => 'The 8-character code the consultant sent by SMS.';

  @override
  String get fdConsultantWrite => 'Write';

  @override
  String fdDocsReadyChip(int ready, int total) {
    return '$ready / $total ready';
  }

  @override
  String get fdDocsUploadNext => 'Upload the next document';

  @override
  String get fdPrepareStudyKicker => 'STUDY PLAN';

  @override
  String get fdPrepareInterviewKicker => 'INTERVIEW PRACTICE';

  @override
  String get fdPrepareLocked =>
      'These sections open fully after the client code.';

  @override
  String get fdBoardProfileTitle => 'Your details for the visa';

  @override
  String get fdBoardProfileHint =>
      'The D-2 visa chance above and every percent in the app follow these answers.';

  @override
  String get fdListReportCta => 'Get the visa report →';

  @override
  String ajSummary(int count, int done) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count universities',
      one: '$count university',
    );
    return '$_temp0 · $done / 8 stages';
  }

  @override
  String ajNearestInterview(int days) {
    return 'Next: interview · $days days left';
  }

  @override
  String ajNearestSubmission(int days) {
    return 'Next: submission · $days days left';
  }

  @override
  String get ajNearestInterviewToday => 'Next: interview · today';

  @override
  String get ajNearestSubmissionToday => 'Next: submission · today';

  @override
  String get ajPhaseDocuments => 'Documents';

  @override
  String get ajPhaseSubmission => 'Submission';

  @override
  String get ajPhaseInterview => 'Interview';

  @override
  String get ajPhaseAdmission => 'Admission';

  @override
  String get ajPhaseVisa => 'Visa';

  @override
  String ajChipInterview(String date) {
    return 'Interview $date';
  }

  @override
  String get ajChipActionNeeded => 'Needs you';

  @override
  String get ajChipWaiting => 'Waiting';

  @override
  String get ajChipAccepted => 'Admitted';

  @override
  String get ajChipRejected => 'Not admitted';

  @override
  String get ajChipDone => 'Done';

  @override
  String get ajStateDocuments => 'Documents being gathered';

  @override
  String get ajStatePreparing => 'Getting ready to submit';

  @override
  String get ajStateReviewing => 'Documents under review';

  @override
  String get ajStateInterview => 'Interview stage';

  @override
  String get ajStateResult => 'Waiting for the result';

  @override
  String get ajStateVisa => 'Visa stage';

  @override
  String get ajStateFlight => 'Getting ready to fly';

  @override
  String ajLineInterview(String date, String time) {
    return 'Submitted · interview $date, $time';
  }

  @override
  String ajLineStudyPlan(String date) {
    return 'Your Study Plan signature is needed · by $date';
  }

  @override
  String get ajLineStudyPlanNoDate => 'Your Study Plan signature is needed';

  @override
  String ajLineReviewing(String date) {
    return 'The university is reviewing · answer ~$date';
  }

  @override
  String get ajLineReviewingNoDate => 'The university is reviewing';

  @override
  String ajLineSubmitBy(String date) {
    return 'Getting ready to submit · by $date';
  }

  @override
  String get ajLineDocuments => 'Your documents are being prepared';

  @override
  String get ajLineInterviewDone => 'Interview done · waiting for the answer';

  @override
  String get ajLineAccepted => 'Your admission letter has arrived';

  @override
  String get ajLineVisaProcess => 'Visa documents are being prepared';

  @override
  String get ajLineVisaWaiting => 'Waiting for the visa decision';

  @override
  String get ajLineVisaReceived => 'Visa received · get ready to fly';

  @override
  String get ajLineRejected => 'Not admitted to this university';

  @override
  String get ajSign => 'Sign';

  @override
  String ajDetailKicker(int index, int total) {
    return 'APPLICATION · $index / $total';
  }

  @override
  String ajTicketIntake(int year, String semester) {
    return 'HANGUK AIR · $year $semester';
  }

  @override
  String get ajSpring => 'SPRING';

  @override
  String get ajAutumn => 'AUTUMN';

  @override
  String ajTicketVisa(String type) {
    return '$type student';
  }

  @override
  String get ajTashkent => 'Tashkent';

  @override
  String get ajTicketUniversity => 'UNIVERSITY';

  @override
  String get ajTicketStatus => 'STATUS';

  @override
  String get ajTicketCountdown => 'TO KOREA';

  @override
  String ajDays(int days) {
    return '$days days';
  }

  @override
  String get ajStatusSignPending => 'Awaiting signature';

  @override
  String get ajStampsTitle => 'Stamps in your passport';

  @override
  String ajStampsCount(int done) {
    return '$done / 8 stamped';
  }

  @override
  String get ajStampContract => 'Contract';

  @override
  String get ajStampDocuments => 'Documents gathered';

  @override
  String get ajStampTranslation => 'Translation and apostille';

  @override
  String get ajStampSubmission => 'Submitted to the university';

  @override
  String get ajStampInterview => 'Interview';

  @override
  String get ajStampAdmission => 'Admission letter';

  @override
  String ajStampVisa(String type) {
    return 'Visa $type';
  }

  @override
  String get ajStampFlight => 'Flight and housing';

  @override
  String ajUntil(String date) {
    return 'by $date';
  }

  @override
  String get ajActionStudyPlan =>
      'Your Study Plan signature is needed — then we submit';

  @override
  String ajOpenUniversity(String name) {
    return 'Open $name';
  }

  @override
  String get ajBack => 'Back';

  @override
  String get btField => 'Pick your field';

  @override
  String get btCount => 'Matching universities';

  @override
  String get btVisa => 'Your visa chances';

  @override
  String get btList => 'See the list';

  @override
  String get btStrip => 'Your best matches';

  @override
  String get btCity => 'Which city?';

  @override
  String get btDegree => 'Which degree?';

  @override
  String get btTopik => 'Your Korean level';

  @override
  String get btIelts => 'Your IELTS score';

  @override
  String get btFee => 'Tuition';

  @override
  String get btType => 'State or private';

  @override
  String get btGrant => 'Need a grant?';

  @override
  String get fdSectionIelts => 'My English (IELTS)';

  @override
  String get fdIeltsNoneHint => 'I won\'t study in English';

  @override
  String fdIeltsHint(String score) {
    return 'English programmes up to IELTS $score';
  }

  @override
  String get fdSectionGrant => 'Grant / scholarship';

  @override
  String get fdGrantHint => 'Tuition discount';

  @override
  String get fdGrantNone => 'Not needed';

  @override
  String fdGrantSummary(int pct) {
    return 'Grant $pct%+';
  }

  @override
  String fdTopikHint(String meaning, int level) {
    return '$meaning — TOPIK $level+ opens';
  }

  @override
  String get fdTopikHintNone => 'Pick your level';

  @override
  String get fdTopikLevel1 => 'Greetings';

  @override
  String get fdTopikLevel2 => 'Simple sentences';

  @override
  String get fdTopikLevel3 => 'Everyday talk';

  @override
  String get fdTopikLevel4 => 'Free conversation';

  @override
  String get fdTopikLevel5 => 'Academic texts';

  @override
  String get fdTopikLevel6 => 'Near native';

  @override
  String fdCodeSms(String bold) {
    return 'The $bold code your consultant sent by SMS';
  }

  @override
  String get fdCodeEight => '8-character';

  @override
  String get fdCodeUnlocks => 'The code opens';

  @override
  String get fdCodeChat => 'Consultant chat';

  @override
  String get fdCodeScanShort => 'Scan QR';

  @override
  String get fdCodeNone => 'No code';

  @override
  String get fdCodeFreeConsult => 'Free consultation';

  @override
  String get uaTitle => 'Admission chance';

  @override
  String get uaCity => 'City';

  @override
  String get uaAskTitle =>
      'Want to know your chance of getting into this university?';

  @override
  String get uaAskBody =>
      '12 questions + Study Plan + a test interview · about 3 minutes. The percentage, its accuracy and ways to raise it come at the end.';

  @override
  String get uaAskStart => 'Start the assessment →';

  @override
  String get uaImpactNone => 'no effect';

  @override
  String get uaSecAcademic => 'Academic';

  @override
  String get uaSecLanguage => 'Language';

  @override
  String get uaSecDocuments => 'Documents';

  @override
  String get uaSecTests => 'Assessment tests';

  @override
  String get uaTestsCount => 'counts toward the %';

  @override
  String get uaTestsBadge => '+ accuracy';

  @override
  String get uaTestsHint =>
      'Take the tests and your admission chance gets more accurate';

  @override
  String get uaNo => 'No';

  @override
  String get uaHave => 'Yes';

  @override
  String get uaQDegree => 'Which level are you applying for';

  @override
  String get uaDegLanguage => 'Language course (D-4)';

  @override
  String get uaDegBachelor => 'Bachelor';

  @override
  String get uaDegMaster => 'Master';

  @override
  String get uaQGpa => 'Certificate / diploma average';

  @override
  String get uaQGap => 'Time since graduating';

  @override
  String get uaGap0 => '0 yrs';

  @override
  String get uaGap1 => '1 yr';

  @override
  String get uaGap2 => '2 yrs';

  @override
  String get uaGap3 => '3+ yrs';

  @override
  String get uaQExperience => 'Experience in your chosen field';

  @override
  String get uaExpCourse => 'Course / club';

  @override
  String get uaExpProject => 'Project';

  @override
  String get uaExpWork => 'Work experience';

  @override
  String get uaQOlympiad => 'Olympiad / contest results';

  @override
  String get uaOlSchool => 'School';

  @override
  String get uaOlNational => 'National';

  @override
  String get uaOlInternational => 'International';

  @override
  String get uaQTopik => 'TOPIK level';

  @override
  String get uaQTopikCert => 'TOPIK certificate';

  @override
  String get uaCertOld => 'Over 2 years old';

  @override
  String get uaCertFresh => 'Valid (under 2 years)';

  @override
  String get uaQIelts => 'English (IELTS)';

  @override
  String get uaQMotivation => 'Motivation letter';

  @override
  String get uaMotDraft => 'Draft';

  @override
  String get uaMotReady => 'Ready';

  @override
  String get uaQRecommendation => 'Recommendation (from a teacher)';

  @override
  String get uaQPortfolio => 'Portfolio (design, art, projects)';

  @override
  String get uaQActivity => 'Extra activities';

  @override
  String get uaActVolunteer => 'Volunteering';

  @override
  String get uaActSportArt => 'Sport / art';

  @override
  String get uaActLeader => 'Led an organisation';

  @override
  String get uaTestPlan => 'Study Plan test';

  @override
  String get uaTestTalk => 'Interview test';

  @override
  String get uaTestStart => 'Start';

  @override
  String get uaTestTaken => 'Taken · one attempt only';

  @override
  String get uaTestsNeedCode =>
      'The tests open with your client code — your consultant sends it by SMS';

  @override
  String get uaResultTitle => 'Your admission chance';

  @override
  String get uaAccuracyLow => 'Accuracy: low — no tests taken yet';

  @override
  String get uaAccuracyMid => 'Accuracy: medium — one test taken';

  @override
  String get uaAccuracyHigh => 'Accuracy: high — both tests taken';

  @override
  String get uaInterviewFailed =>
      'The interview scored under 60 — in a real admission this stage would not be passed.';

  @override
  String get uaWays => 'WAYS TO RAISE IT';

  @override
  String get uaWayMotivation => 'Finish your motivation letter';

  @override
  String get uaWayRecommendation => 'Get a recommendation';

  @override
  String get sptQ1 => 'Why this university and this major?';

  @override
  String get sptQ2 => 'What will you study in Korea, and how?';

  @override
  String get sptQ3 => 'What will you do after graduating?';

  @override
  String get sptHint => 'Write in Korean or English';

  @override
  String get sptSubmit => 'Send for checking';

  @override
  String get sptChecking => 'The AI is checking…';

  @override
  String get sptError =>
      'Couldn\'t check it. Check your connection and send again.';

  @override
  String get sptResultTitle => 'STUDY PLAN SCORE';

  @override
  String get sptMotivation => 'Motivation and knowing the major';

  @override
  String get sptPlan => 'Study plan';

  @override
  String get sptCareer => 'Plan after graduating';

  @override
  String get sptLanguage => 'Language and writing';

  @override
  String get sptStrengths => 'Strengths';

  @override
  String get sptImprovements => 'To improve';

  @override
  String get sptDone => 'Done';

  @override
  String uaImpactUp(int n) {
    return 'admission +$n%';
  }

  @override
  String uaImpactDown(int n) {
    return 'admission −$n%';
  }

  @override
  String uaGpaValue(String value) {
    return '$value / 5';
  }

  @override
  String uaTestMeta(String name, int questions, int minutes) {
    return 'For $name · $questions questions · $minutes min · 1 attempt';
  }

  @override
  String uaTestScore(int n) {
    return '$n/100';
  }

  @override
  String uaWayTopik(int level) {
    return 'Reach TOPIK $level';
  }

  @override
  String sptIntro(String name, int minutes) {
    return 'Answer 3 questions for $name. You have $minutes minutes and one attempt; when time runs out, what you wrote is sent.';
  }

  @override
  String get vzTitle => 'Will I get';

  @override
  String get vzTitleMark => 'the visa?';

  @override
  String get vzYes => 'Yes';

  @override
  String get vzOne => 'One';

  @override
  String get vzTwoPlus => 'Two or more';

  @override
  String get vzSecEducation => 'Education';

  @override
  String get vzSecMoney => 'Finances';

  @override
  String get vzSecHistory => 'History';

  @override
  String get vzSecPrep => 'Preparation';

  @override
  String get vzQEducation => 'Your last education';

  @override
  String get vzEduSchool => 'School (11th grade)';

  @override
  String get vzEduCollege => 'College / lyceum';

  @override
  String get vzQAge => 'Age';

  @override
  String get vzQIncome => 'Your parents\' yearly income';

  @override
  String get vzIncome0 => '< \$5,000';

  @override
  String get vzIncome1 => '\$5–10k';

  @override
  String get vzIncome2 => '\$10–20k';

  @override
  String get vzIncome3 => '\$20k+';

  @override
  String get vzQIncomeDocumented =>
      'Income is officially documented (salary, tax, business)';

  @override
  String get vzQSponsor => 'Who is the sponsor';

  @override
  String get vzSponsorSelf => 'Myself';

  @override
  String get vzSponsorParents => 'My parents';

  @override
  String get vzSponsorRelative => 'Another relative';

  @override
  String get vzQRelationDoc => 'Kinship certificate (apostilled)';

  @override
  String get vzQStability => 'How long the income has been steady';

  @override
  String get vzStable0 => '< 6 months';

  @override
  String get vzStable1 => '6–12 months';

  @override
  String get vzStable2 => '1–3 years';

  @override
  String get vzStable3 => '3+ years';

  @override
  String get vzQProperty =>
      'Property in your parents\' name (house, flat, land)';

  @override
  String get vzQCar => 'A car in your parents\' name';

  @override
  String get vzQBusiness => 'Your parents\' business / registered company';

  @override
  String get vzBusinessIp => 'Sole trader (IP)';

  @override
  String get vzBusinessLlc => 'Company (LLC)';

  @override
  String get vzQRefused => 'Has a visa been refused before';

  @override
  String get vzQKoreaBefore => 'Have you been to Korea before';

  @override
  String get vzKoreaOnTime => 'Yes, left on time';

  @override
  String get vzKoreaOverstay => 'I overstayed';

  @override
  String get vzQIllegalRelatives =>
      'Any close relatives staying illegally in South Korea';

  @override
  String get vzQLegalRelatives => 'Relatives living legally in Korea';

  @override
  String get vzQStudyPlan => 'Study Plan';

  @override
  String get vzQInterview => 'Interview practice';

  @override
  String get vzInterviewSelf => 'Practised on my own';

  @override
  String get vzInterviewAi => 'Hanguk AI 3+ times';

  @override
  String get vzBandHigh => 'Good chance';

  @override
  String get vzBandHighHint => 'get the papers ready';

  @override
  String get vzBandMid => 'Fair chance';

  @override
  String get vzBandMidHint => 'needs work';

  @override
  String get vzBandLow => 'Low chance';

  @override
  String get vzBandLowHint => 'much to fix';

  @override
  String get vzTourGauge => 'Your visa chance — it moves with your answers';

  @override
  String get vzTourEducation => 'Education: level, grades, age';

  @override
  String get vzTourLanguage => 'Language: TOPIK and IELTS';

  @override
  String get vzTourMoney => 'Finances: what the embassy checks most';

  @override
  String get vzTourHistory => 'History: past visas and relatives';

  @override
  String get vzTourPrep => 'Preparation: Study Plan, interview, letters';

  @override
  String get vzTourReplay => 'Watch the guide again';

  @override
  String uaVisaUp(int n) {
    return 'visa +$n%';
  }

  @override
  String uaVisaDown(int n) {
    return 'visa −$n%';
  }

  @override
  String vzAgeValue(int n) {
    return '$n yrs';
  }

  @override
  String vzWithConsultant(int n) {
    return 'with a consultant ~$n%';
  }

  @override
  String get tuHero => 'The university: name, city and price';

  @override
  String get tuFacts => 'City, contract, language and document deadline';

  @override
  String get tuAsk => 'Find your admission chance here';

  @override
  String get tuPick => 'Like it? Add it to your picks, up to 3';

  @override
  String get taAcademic => 'Academic: each answer shows its effect';

  @override
  String get taLanguage => 'Language: TOPIK and IELTS';

  @override
  String get taDocuments => 'Documents: letter, recommendation, portfolio';

  @override
  String get taTests => 'Tests: Study Plan and interview — once each';

  @override
  String get taResult => 'The result: the % and ways to raise it';

  @override
  String get fdCodeBannerTitle => 'This section is for Hanguk students';

  @override
  String get fdCodeBannerBody =>
      'Become our student and use everything: Preparation, My application and Documents open in full.';

  @override
  String get fdCodeTelegram => 'Message the admin on Telegram';

  @override
  String get fdCodeSmsFrom => 'SMS · Hanguk';

  @override
  String get fdCodeYours => 'Your client code:';

  @override
  String get fdCodePaste => 'use it →';

  @override
  String get fdPrepareNeedsCode =>
      'Preparation is for Premium and No-Risk clients. Enter your code if you have one';

  @override
  String get fdGrantOrder => 'scores first → then the grant';

  @override
  String get fdGrantStepScores => '1 · YOUR SCORES';

  @override
  String get fdGrantStepWanted => '2 · GRANT YOU NEED';

  @override
  String get fdGrantAny => 'Not needed';

  @override
  String get fdSectionCityMap => 'City · pick on the map';

  @override
  String get fdAllRegions => 'All';

  @override
  String get fdRegionGangwonPlus => 'Gangwon+';

  @override
  String fdGrantAtLeast(int n) {
    return 'At least $n%';
  }

  @override
  String get ulTitle => 'Universities';

  @override
  String get ulSearchHint => 'Name, field, city';

  @override
  String get ulPrivate => 'Private university';

  @override
  String get ulState => 'State university';

  @override
  String get ulNoRequirement => 'No requirement';

  @override
  String get fltTitle => 'Filter';

  @override
  String get fltAllFields => 'All';

  @override
  String get fltFeeSem => 'Contract / semester';

  @override
  String ulCount(int n) {
    return '$n';
  }

  @override
  String ulSubtitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n universities',
      one: '$n university',
    );
    return '$_temp0 · tap a card';
  }

  @override
  String fltCount(int n) {
    return 'MATCHING UNIVERSITIES · OF $n';
  }

  @override
  String get vzReport => 'See the report →';

  @override
  String get uaTestsUnavailable =>
      'The test couldn\'t open — check your connection and try again';

  @override
  String get tuGrants => 'Grants for your TOPIK or IELTS result';

  @override
  String get ugTitle => 'Grant';

  @override
  String get ugSubtitle => 'Off the tuition on admission, by TOPIK / IELTS';

  @override
  String get ugNoCertificate => 'No certificate';

  @override
  String ugEither(String topik, String english) {
    return '$topik or $english';
  }

  @override
  String ugBoth(String topik, String english) {
    return '$topik and $english';
  }

  @override
  String get ugNone => 'No TOPIK / IELTS grant in this university\'s guide';

  @override
  String get ugYours => 'YOURS';

  @override
  String get fltOnePercent => 'Top 1% universities';

  @override
  String get fltOnePercentOnly => 'Only the 1%';

  @override
  String get deviceCodeTitle => 'Device code';

  @override
  String get deviceCodeBody =>
      'Staff enter this code in the CRM (Ilova analitikasi → Sozlamalar) to mark this phone as a test device.';

  @override
  String get deviceCodeNone =>
      'The code is not ready yet: try again in a moment.';

  @override
  String deviceCodeVersion(String version) {
    return 'Version $version';
  }

  @override
  String get leadForWhomQ => 'Who is it for?';

  @override
  String get leadForWhomSelf => 'For me';

  @override
  String get leadForWhomChild => 'For my child';

  @override
  String get leadForWhomRelative => 'For a relative';

  @override
  String get leadHowHeardQ => 'How did you find us?';

  @override
  String contactTelegramMessage(String code) {
    return 'From the app · $code';
  }

  @override
  String get leadHeardInstagram => 'Instagram';

  @override
  String get leadHeardTelegram => 'Telegram';

  @override
  String get leadHeardFriend => 'A friend\'s or relative\'s recommendation';

  @override
  String get leadHeardKoreaFriend => 'Someone I know studying in Korea';

  @override
  String get leadHeardLearningCenter => 'Learning centre';

  @override
  String get leadHeardEvent => 'Event';

  @override
  String get leadHeardStore => 'Play Market or App Store';

  @override
  String get leadHeardOther => 'Other';

  @override
  String get leadConsent =>
      'Your consultant will see the universities you chose and your test answers, and advise you on that basis.';

  @override
  String get guestPushTitle => 'Don\'t miss the deadlines';

  @override
  String get guestPushBody =>
      'Shall we notify you about admission deadlines and new scholarships? No phone number needed.';

  @override
  String get guestPushYes => 'Yes, notify me';

  @override
  String get guestPushLater => 'Later';

  @override
  String get guestPushHeartTitle => 'Get a reminder for this university?';

  @override
  String get guestPushHeartBody =>
      'We\'ll let you know before the online application closes at the universities you saved. No phone number needed.';

  @override
  String get guestRemindersTitle => 'Deadline reminders';

  @override
  String get guestRemindersOn => 'On';

  @override
  String get guestRemindersOff => 'Off';

  @override
  String get guestRemindersBody =>
      'We\'ll let you know before the online application closes at the universities you saved. At most 1 a day and 2 a week; nothing between 22:00 and 08:00.';

  @override
  String get guestTelegramTitle => 'Notifications are off';

  @override
  String get guestTelegramBody =>
      'You can get deadline reminders in Telegram. No phone number needed — just tap «Start» in the bot once.';

  @override
  String get guestTelegramButton => 'Get in Telegram';

  @override
  String get guestPathTitle => 'Application path';

  @override
  String get guestPathBachelor => 'Bachelor';

  @override
  String get guestPathMaster => 'Master';

  @override
  String get guestPathNoDates =>
      'The dates for this season are not published yet. We will add them as soon as the university announces them.';

  @override
  String get guestPathDays => 'days';

  @override
  String get guestPathDeadline => 'Until';

  @override
  String get guestPathDocuments => 'Document list';

  @override
  String get guestPathApply => 'Apply with a consultant';

  @override
  String get guestPathEmpty =>
      'Save a university with ♥ and its steps, dates and documents will show here.';

  @override
  String get guestPathPick => 'Choose universities';

  @override
  String get guestDocsTitle => 'Document list';

  @override
  String get guestDocsReady => 'ready · ticks stay on your phone only';

  @override
  String get guestDocsNone =>
      'This university\'s guideline lists no documents yet.';

  @override
  String get guestDocsApostille => 'apostille';

  @override
  String get guestDocsNote =>
      'The list is from the university\'s guideline. A consultant helps with preparing and translating the documents.';

  @override
  String get continueEyebrow => 'CONTINUE';

  @override
  String get continueTitle => 'Your assessment is saved';

  @override
  String get continueNearest => 'Nearest deadline';

  @override
  String get continuePath => 'See the application path';

  @override
  String get continueReport => 'Open the report';

  @override
  String get prepGuestIntro =>
      'You can try these as a guest too. To use them without limits, sign in with your client code.';

  @override
  String get prepGuestAi => 'Hanguk AI';

  @override
  String get prepGuestAiLimit => '10 questions a day';

  @override
  String get prepGuestInterviewLimit => '1 a week';

  @override
  String get prepGuestStudyLocked => 'Opens with a client code';

  @override
  String get prepGuestSignIn => 'Sign in with a client code';

  @override
  String get nextStepBadge => 'NEXT STEP';

  @override
  String get nextStepUploadTitle => 'Documents to upload';

  @override
  String get nextStepUploadBody =>
      'Once they are in, your consultant submits the online application.';

  @override
  String get nextStepUploadButton => 'Upload documents';

  @override
  String continueTitleCount(String count) {
    return 'Your assessment is saved: $count universities';
  }

  @override
  String continueNearestLine(String university, String date) {
    return 'Nearest deadline: $university — online application until $date';
  }

  @override
  String nextStepUploadCount(String count) {
    return 'Upload $count documents';
  }

  @override
  String nextStepUploadNeeded(String names) {
    return 'Still needed: $names.';
  }

  @override
  String get nextStepAnd => 'and';

  @override
  String get nextStepOrder => 'STEPS';

  @override
  String get nextStepStageContract => 'Contract';

  @override
  String get nextStepStageDocuments => 'Documents';

  @override
  String get nextStepStageUniversity => 'Choosing universities';

  @override
  String get nextStepStageOnline => 'Online application';

  @override
  String get nextStepStageResult => 'Result and visa';

  @override
  String prepGuestAiLeft(String limit, String left) {
    return '$left of $limit questions left today';
  }

  @override
  String get prepGuestInterviewFree => '1 a week · free this week';

  @override
  String get prepGuestInterviewUsed => '1 a week · used this week';

  @override
  String get continueWelcomeBack => 'Welcome back!';

  @override
  String get nextStepOfferBody =>
      'Look through the universities your consultant offered and answer.';

  @override
  String get nextStepOfferButton => 'See the offers';

  @override
  String get nextStepSubmissionTitle =>
      'The online application deadline is near';

  @override
  String nextStepSubmissionBody(String university) {
    return '$university: the online application deadline. See the date and status on its page.';
  }

  @override
  String get nextStepInterviewTitle => 'Get ready for your interview';

  @override
  String nextStepInterviewBody(String university) {
    return '$university: interview. See the date and time on its page.';
  }

  @override
  String get nextStepOpenButton => 'Open the application';

  @override
  String get vzAnswersCleared => 'Answers cleared';

  @override
  String get countryScreenTitle => 'Choose your country';

  @override
  String get countryScreenTitleAccent => 'country';

  @override
  String get countryScreenSubtitle =>
      'Phone code, prices and visa rules are shown for this country';

  @override
  String get countryScreenGuessHint => 'Picked from your phone\'s settings';

  @override
  String get countryUzbekistan => 'Uzbekistan';

  @override
  String get countryKyrgyzstan => 'Kyrgyzstan';

  @override
  String get countryUzCaption => '+998 · sum';

  @override
  String get countryKgCaption => '+996 · som';

  @override
  String get countryLabel => 'Country';

  @override
  String get countrySheetTitle => 'Choose a country';

  @override
  String get ajBishkek => 'Bishkek';

  @override
  String get leadKgConsent =>
      'I agree that my personal data (name, phone, answers) is sent to Hanguk Consulting for the consultation and stored on a server in the Republic of Korea.';

  @override
  String get fdReportFillFirst => 'Fill in the test first.';

  @override
  String get fdReportFillFirstBody =>
      'Admission and visa chances are worked out from your answers: age, certificate, language level, bank.';

  @override
  String get fdReportFillFirstCta => 'Fill in the test';

  @override
  String get fdNavProfile => 'Profile';

  @override
  String get profileStudent => 'Hanguk student';

  @override
  String get profileGuestTitle => 'You\'re browsing as a guest';

  @override
  String get profileGuestBody =>
      'Sign in with the client code from your consultant: your application and documents will be here.';

  @override
  String get profileSectionStudy => 'My admission';

  @override
  String get profileSectionSettings => 'Settings';

  @override
  String get profileApplicationHint => 'Status and next steps';

  @override
  String get profileDocumentsHint => 'What is uploaded and what is missing';

  @override
  String get mapScreenTitle => 'Universities on the map';

  @override
  String get mapPickHint =>
      'Tap a pin to see the university and walk its campus';

  @override
  String get mapWalkCampus => 'Walk the campus in 360°';

  @override
  String get mapOpenUniversity => 'University page';

  @override
  String vzStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get vzStepHint =>
      'Answer honestly: every answer changes your chance right away.';

  @override
  String vzNextGroup(String group) {
    return 'Next: $group';
  }

  @override
  String get vzPrevGroup => 'Back';
}

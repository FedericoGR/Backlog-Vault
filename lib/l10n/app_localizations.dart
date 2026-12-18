import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Backlog Vault'**
  String get appTitle;

  /// No description provided for @navigationLibrary.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get navigationLibrary;

  /// No description provided for @navigationStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get navigationStatistics;

  /// No description provided for @navigationSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navigationSettings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the language used on this device.'**
  String get languageDescription;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ready;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @unexpectedErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get unexpectedErrorMessage;

  /// No description provided for @gameLoadError.
  ///
  /// In en, this message translates to:
  /// **'The game could not be loaded.'**
  String get gameLoadError;

  /// No description provided for @gameSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The game could not be saved.'**
  String get gameSaveFailed;

  /// No description provided for @csvOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'The CSV operation could not be completed.'**
  String get csvOperationFailed;

  /// No description provided for @bulkOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'The bulk operation could not be completed.'**
  String get bulkOperationFailed;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get notAvailable;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLocalStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Local status'**
  String get settingsLocalStatusTitle;

  /// No description provided for @settingsLocalStatusSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your library is stored on this device. Use it offline and optionally connect external sources.'**
  String get settingsLocalStatusSubtitle;

  /// No description provided for @settingsAccountRequired.
  ///
  /// In en, this message translates to:
  /// **'Account required'**
  String get settingsAccountRequired;

  /// No description provided for @settingsUsageMode.
  ///
  /// In en, this message translates to:
  /// **'Usage mode'**
  String get settingsUsageMode;

  /// No description provided for @settingsLocalDatabase.
  ///
  /// In en, this message translates to:
  /// **'Local database'**
  String get settingsLocalDatabase;

  /// No description provided for @settingsLoadingStatus.
  ///
  /// In en, this message translates to:
  /// **'Loading status'**
  String get settingsLoadingStatus;

  /// No description provided for @settingsLoadingConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Loading configuration…'**
  String get settingsLoadingConfiguration;

  /// No description provided for @settingsPrivacyProtection.
  ///
  /// In en, this message translates to:
  /// **'Privacy and protection'**
  String get settingsPrivacyProtection;

  /// No description provided for @settingsPrivacyProtectionMessage.
  ///
  /// In en, this message translates to:
  /// **'Your games and images are stored on this device. Exports do not include images or credentials.'**
  String get settingsPrivacyProtectionMessage;

  /// No description provided for @settingsLibraryData.
  ///
  /// In en, this message translates to:
  /// **'Library data'**
  String get settingsLibraryData;

  /// No description provided for @settingsLibraryDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save your games and personal data to a JSON file. The export does not include images or credentials.'**
  String get settingsLibraryDataSubtitle;

  /// No description provided for @settingsExportLibrary.
  ///
  /// In en, this message translates to:
  /// **'Export library'**
  String get settingsExportLibrary;

  /// No description provided for @libraryExportSucceeded.
  ///
  /// In en, this message translates to:
  /// **'Library exported successfully.'**
  String get libraryExportSucceeded;

  /// No description provided for @libraryExportCancelled.
  ///
  /// In en, this message translates to:
  /// **'No location was selected.'**
  String get libraryExportCancelled;

  /// No description provided for @libraryExportFailed.
  ///
  /// In en, this message translates to:
  /// **'The library could not be exported.'**
  String get libraryExportFailed;

  /// No description provided for @settingsGoodPractices.
  ///
  /// In en, this message translates to:
  /// **'Good practices'**
  String get settingsGoodPractices;

  /// No description provided for @settingsGoodPracticesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Never paste real keys into README files, issues, logs, tests, or commits. Credentials stay in local secure storage.'**
  String get settingsGoodPracticesSubtitle;

  /// No description provided for @settingsRawgSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill in game information with RAWG.'**
  String get settingsRawgSubtitle;

  /// No description provided for @settingsIgdbSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search IGDB using your Twitch application credentials.'**
  String get settingsIgdbSubtitle;

  /// No description provided for @settingsSteamGridDbSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search for covers and choose which ones to save in your library.'**
  String get settingsSteamGridDbSubtitle;

  /// No description provided for @settingsNewApiKey.
  ///
  /// In en, this message translates to:
  /// **'New API key'**
  String get settingsNewApiKey;

  /// No description provided for @settingsClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get settingsClientId;

  /// No description provided for @settingsClientSecret.
  ///
  /// In en, this message translates to:
  /// **'Client Secret'**
  String get settingsClientSecret;

  /// No description provided for @settingsApiKeyHelper.
  ///
  /// In en, this message translates to:
  /// **'Stored securely on this device and excluded from exports.'**
  String get settingsApiKeyHelper;

  /// No description provided for @settingsClientIdHelper.
  ///
  /// In en, this message translates to:
  /// **'Stored only on this device and excluded from library exports.'**
  String get settingsClientIdHelper;

  /// No description provided for @settingsClientSecretHelper.
  ///
  /// In en, this message translates to:
  /// **'Stored securely. Do not share this key.'**
  String get settingsClientSecretHelper;

  /// No description provided for @settingsMediaApiKeyHelper.
  ///
  /// In en, this message translates to:
  /// **'Used to search for covers and stored only on this device.'**
  String get settingsMediaApiKeyHelper;

  /// No description provided for @settingsExternalKeysDeletion.
  ///
  /// In en, this message translates to:
  /// **'External key removal'**
  String get settingsExternalKeysDeletion;

  /// No description provided for @settingsExternalKeysDeletionMessage.
  ///
  /// In en, this message translates to:
  /// **'Only locally stored credentials are removed. Games, applied metadata, external IDs, and saved covers are not changed.'**
  String get settingsExternalKeysDeletionMessage;

  /// No description provided for @settingsDeleteAllKeys.
  ///
  /// In en, this message translates to:
  /// **'Delete all keys'**
  String get settingsDeleteAllKeys;

  /// No description provided for @settingsEnterApiKey.
  ///
  /// In en, this message translates to:
  /// **'Enter an API key before saving.'**
  String get settingsEnterApiKey;

  /// No description provided for @settingsRawgSaved.
  ///
  /// In en, this message translates to:
  /// **'RAWG API key saved locally.'**
  String get settingsRawgSaved;

  /// No description provided for @settingsRawgDeleted.
  ///
  /// In en, this message translates to:
  /// **'RAWG API key deleted.'**
  String get settingsRawgDeleted;

  /// No description provided for @settingsEnterIgdbCredentials.
  ///
  /// In en, this message translates to:
  /// **'Enter a Client ID and Client Secret before saving.'**
  String get settingsEnterIgdbCredentials;

  /// No description provided for @settingsIgdbSaved.
  ///
  /// In en, this message translates to:
  /// **'IGDB credentials saved locally.'**
  String get settingsIgdbSaved;

  /// No description provided for @settingsIgdbDeleted.
  ///
  /// In en, this message translates to:
  /// **'IGDB credentials deleted.'**
  String get settingsIgdbDeleted;

  /// No description provided for @settingsSteamGridDbSaved.
  ///
  /// In en, this message translates to:
  /// **'SteamGridDB API key saved locally.'**
  String get settingsSteamGridDbSaved;

  /// No description provided for @settingsSteamGridDbDeleted.
  ///
  /// In en, this message translates to:
  /// **'SteamGridDB API key deleted.'**
  String get settingsSteamGridDbDeleted;

  /// No description provided for @settingsDeleteExternalKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete external keys'**
  String get settingsDeleteExternalKeysTitle;

  /// No description provided for @settingsDeleteExternalKeysConfirmation.
  ///
  /// In en, this message translates to:
  /// **'The RAWG, IGDB, and SteamGridDB keys stored on this device will be deleted. Your games, applied metadata, external IDs, and covers will not be changed.'**
  String get settingsDeleteExternalKeysConfirmation;

  /// No description provided for @settingsDeleteKeys.
  ///
  /// In en, this message translates to:
  /// **'Delete keys'**
  String get settingsDeleteKeys;

  /// No description provided for @settingsExternalKeysDeleted.
  ///
  /// In en, this message translates to:
  /// **'External keys deleted.'**
  String get settingsExternalKeysDeleted;

  /// No description provided for @settingsConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured'**
  String get settingsConfigured;

  /// No description provided for @settingsNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get settingsNotConfigured;

  /// No description provided for @settingsConfigurationPresent.
  ///
  /// In en, this message translates to:
  /// **'Configuration present'**
  String get settingsConfigurationPresent;

  /// No description provided for @settingsConfigurationPending.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get settingsConfigurationPending;

  /// No description provided for @settingsPending.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get settingsPending;

  /// No description provided for @statusBacklog.
  ///
  /// In en, this message translates to:
  /// **'Not finished'**
  String get statusBacklog;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get statusCompleted;

  /// No description provided for @gameTypeUndefined.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get gameTypeUndefined;

  /// No description provided for @gameTypeSinglePlayer.
  ///
  /// In en, this message translates to:
  /// **'Single-player'**
  String get gameTypeSinglePlayer;

  /// No description provided for @gameTypeMultiplayer.
  ///
  /// In en, this message translates to:
  /// **'Multiplayer'**
  String get gameTypeMultiplayer;

  /// No description provided for @gameTypeCooperative.
  ///
  /// In en, this message translates to:
  /// **'Co-op'**
  String get gameTypeCooperative;

  /// No description provided for @games.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @missingCover.
  ///
  /// In en, this message translates to:
  /// **'Missing cover'**
  String get missingCover;

  /// No description provided for @missingMetadata.
  ///
  /// In en, this message translates to:
  /// **'Missing metadata'**
  String get missingMetadata;

  /// No description provided for @missingGenre.
  ///
  /// In en, this message translates to:
  /// **'Missing genre'**
  String get missingGenre;

  /// No description provided for @statisticsLibraryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading library'**
  String get statisticsLibraryLoading;

  /// No description provided for @statisticsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Statistics could not be loaded'**
  String get statisticsLoadError;

  /// No description provided for @statisticsAverageRating.
  ///
  /// In en, this message translates to:
  /// **'Average rating'**
  String get statisticsAverageRating;

  /// No description provided for @hoursShort.
  ///
  /// In en, this message translates to:
  /// **'{value} h'**
  String hoursShort(Object value);

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @importCsv.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get importCsv;

  /// No description provided for @importMetadata.
  ///
  /// In en, this message translates to:
  /// **'Import metadata'**
  String get importMetadata;

  /// No description provided for @libraryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading library'**
  String get libraryLoading;

  /// No description provided for @libraryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Library could not be loaded'**
  String get libraryLoadError;

  /// No description provided for @libraryConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirmation'**
  String get libraryConfirmation;

  /// No description provided for @libraryPlatforms.
  ///
  /// In en, this message translates to:
  /// **'Platforms'**
  String get libraryPlatforms;

  /// No description provided for @libraryGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get libraryGenres;

  /// No description provided for @libraryType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get libraryType;

  /// No description provided for @libraryDeleteGameTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete game'**
  String get libraryDeleteGameTitle;

  /// No description provided for @libraryDeleteGameMessage.
  ///
  /// In en, this message translates to:
  /// **'“{title}” will be hidden from the library.'**
  String libraryDeleteGameMessage(Object title);

  /// No description provided for @libraryHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get libraryHours;

  /// No description provided for @gameCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Add game'**
  String get gameCreateTitle;

  /// No description provided for @gamePlayedYear.
  ///
  /// In en, this message translates to:
  /// **'Played in'**
  String get gamePlayedYear;

  /// No description provided for @gameEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit game'**
  String get gameEditTitle;

  /// No description provided for @gameName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get gameName;

  /// No description provided for @gameNameRequired.
  ///
  /// In en, this message translates to:
  /// **'The name is required.'**
  String get gameNameRequired;

  /// No description provided for @gameReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'Release date'**
  String get gameReleaseDate;

  /// No description provided for @gameMyRecord.
  ///
  /// In en, this message translates to:
  /// **'My record'**
  String get gameMyRecord;

  /// No description provided for @gameMyRecordHint.
  ///
  /// In en, this message translates to:
  /// **'Your experience with the game. All fields are optional.'**
  String get gameMyRecordHint;

  /// No description provided for @gameInformation.
  ///
  /// In en, this message translates to:
  /// **'Game information'**
  String get gameInformation;

  /// No description provided for @gameInformationHint.
  ///
  /// In en, this message translates to:
  /// **'Release date, type, genres, and catalog platforms.'**
  String get gameInformationHint;

  /// No description provided for @gameFindGame.
  ///
  /// In en, this message translates to:
  /// **'Find game'**
  String get gameFindGame;

  /// No description provided for @gameIdentifyHint.
  ///
  /// In en, this message translates to:
  /// **'Find a game or enter its name to add it manually.'**
  String get gameIdentifyHint;

  /// No description provided for @gameFinishDate.
  ///
  /// In en, this message translates to:
  /// **'Completion date (optional)'**
  String get gameFinishDate;

  /// No description provided for @gameRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get gameRating;

  /// No description provided for @gamePersonalRating.
  ///
  /// In en, this message translates to:
  /// **'Personal rating'**
  String get gamePersonalRating;

  /// No description provided for @gamePersonalNotes.
  ///
  /// In en, this message translates to:
  /// **'Personal notes'**
  String get gamePersonalNotes;

  /// No description provided for @gameAddPlatform.
  ///
  /// In en, this message translates to:
  /// **'Add platform'**
  String get gameAddPlatform;

  /// No description provided for @gameAddGenre.
  ///
  /// In en, this message translates to:
  /// **'Add genre'**
  String get gameAddGenre;

  /// No description provided for @gameImportMetadata.
  ///
  /// In en, this message translates to:
  /// **'Import metadata'**
  String get gameImportMetadata;

  /// No description provided for @gameSearchByTitle.
  ///
  /// In en, this message translates to:
  /// **'Search by title'**
  String get gameSearchByTitle;

  /// No description provided for @provider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get provider;

  /// No description provided for @gameNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'No candidates yet'**
  String get gameNoCandidates;

  /// No description provided for @gameNoCandidatesMessage.
  ///
  /// In en, this message translates to:
  /// **'Search for a game to prefill fields from {provider}.'**
  String gameNoCandidatesMessage(Object provider);

  /// No description provided for @gameApplyToForm.
  ///
  /// In en, this message translates to:
  /// **'Apply to form'**
  String get gameApplyToForm;

  /// No description provided for @providerNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'{provider} returned no candidates.'**
  String providerNoCandidates(Object provider);

  /// No description provided for @gameSaveIncludedCover.
  ///
  /// In en, this message translates to:
  /// **'Save included cover'**
  String get gameSaveIncludedCover;

  /// No description provided for @gameIncludedCoverReplace.
  ///
  /// In en, this message translates to:
  /// **'The current cover will be replaced when the game is saved.'**
  String get gameIncludedCoverReplace;

  /// No description provided for @gameIncludedCoverSave.
  ///
  /// In en, this message translates to:
  /// **'The cover will be stored locally after the game is saved.'**
  String get gameIncludedCoverSave;

  /// No description provided for @gamePendingCover.
  ///
  /// In en, this message translates to:
  /// **'Pending cover: {provider}'**
  String gamePendingCover(Object provider);

  /// No description provided for @ratingOneStar.
  ///
  /// In en, this message translates to:
  /// **'1 star'**
  String get ratingOneStar;

  /// No description provided for @ratingStars.
  ///
  /// In en, this message translates to:
  /// **'{count} stars'**
  String ratingStars(Object count);

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @gameCompletionDate.
  ///
  /// In en, this message translates to:
  /// **'Completion date'**
  String get gameCompletionDate;

  /// No description provided for @gameHoursPlayed.
  ///
  /// In en, this message translates to:
  /// **'Hours played'**
  String get gameHoursPlayed;

  /// No description provided for @gamePlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get gamePlatform;

  /// No description provided for @gameNoPlatform.
  ///
  /// In en, this message translates to:
  /// **'No platform'**
  String get gameNoPlatform;

  /// No description provided for @gameNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Game not found'**
  String get gameNotFoundTitle;

  /// No description provided for @gameNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'The game could not be found.'**
  String get gameNotFoundMessage;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @coverSearch.
  ///
  /// In en, this message translates to:
  /// **'Search cover'**
  String get coverSearch;

  /// No description provided for @coverChange.
  ///
  /// In en, this message translates to:
  /// **'Change cover'**
  String get coverChange;

  /// No description provided for @metadataSearch.
  ///
  /// In en, this message translates to:
  /// **'Search metadata'**
  String get metadataSearch;

  /// No description provided for @gameDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete game'**
  String get gameDeleteTooltip;

  /// No description provided for @gameActions.
  ///
  /// In en, this message translates to:
  /// **'Game actions'**
  String get gameActions;

  /// No description provided for @gameRemoveCover.
  ///
  /// In en, this message translates to:
  /// **'Remove cover'**
  String get gameRemoveCover;

  /// No description provided for @metadataApplied.
  ///
  /// In en, this message translates to:
  /// **'Metadata applied.'**
  String get metadataApplied;

  /// No description provided for @coverUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cover updated.'**
  String get coverUpdated;

  /// No description provided for @coverRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove cover'**
  String get coverRemoveTitle;

  /// No description provided for @coverRemoveMessage.
  ///
  /// In en, this message translates to:
  /// **'The cover will be hidden from the game without physically deleting your media history.'**
  String get coverRemoveMessage;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @coverRemoved.
  ///
  /// In en, this message translates to:
  /// **'Cover removed.'**
  String get coverRemoved;

  /// No description provided for @gameNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get gameNote;

  /// No description provided for @gameNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get gameNotes;

  /// No description provided for @metadataDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Search metadata'**
  String get metadataDialogTitle;

  /// No description provided for @metadataTitleField.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get metadataTitleField;

  /// No description provided for @externalIdValue.
  ///
  /// In en, this message translates to:
  /// **'{provider} · ID {id}'**
  String externalIdValue(Object id, Object provider);

  /// No description provided for @metadataNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'No candidates yet'**
  String get metadataNoCandidates;

  /// No description provided for @metadataNoCandidatesMessage.
  ///
  /// In en, this message translates to:
  /// **'Search for a game to see results from {provider}.'**
  String metadataNoCandidatesMessage(Object provider);

  /// No description provided for @metadataSaveLink.
  ///
  /// In en, this message translates to:
  /// **'Save link'**
  String get metadataSaveLink;

  /// No description provided for @metadataApply.
  ///
  /// In en, this message translates to:
  /// **'Apply metadata'**
  String get metadataApply;

  /// No description provided for @metadataCoverSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Metadata was applied, but the cover could not be saved.'**
  String get metadataCoverSaveFailed;

  /// No description provided for @metadataReplaceCoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace cover'**
  String get metadataReplaceCoverTitle;

  /// No description provided for @metadataReplaceCoverMessage.
  ///
  /// In en, this message translates to:
  /// **'This game already has a selected cover. Replace it with the cover included by IGDB?'**
  String get metadataReplaceCoverMessage;

  /// No description provided for @metadataReplaceExternalTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace external match'**
  String get metadataReplaceExternalTitle;

  /// No description provided for @metadataReplaceExternalMessage.
  ///
  /// In en, this message translates to:
  /// **'This game already has another external match for this provider. Replace it with the selected candidate?'**
  String get metadataReplaceExternalMessage;

  /// No description provided for @metadataOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'The metadata operation could not be completed.'**
  String get metadataOperationFailed;

  /// No description provided for @metadataIncludedCoverExisting.
  ///
  /// In en, this message translates to:
  /// **'This game already has a cover. Confirmation will be requested before replacing it.'**
  String get metadataIncludedCoverExisting;

  /// No description provided for @metadataIncludedCoverOffline.
  ///
  /// In en, this message translates to:
  /// **'The cover will be stored locally and remain available offline.'**
  String get metadataIncludedCoverOffline;

  /// No description provided for @metadataNoNewFields.
  ///
  /// In en, this message translates to:
  /// **'There are no new fields to apply. You can still save the external link.'**
  String get metadataNoNewFields;

  /// No description provided for @metadataReplaces.
  ///
  /// In en, this message translates to:
  /// **'replaces'**
  String get metadataReplaces;

  /// No description provided for @metadataProtected.
  ///
  /// In en, this message translates to:
  /// **'protected'**
  String get metadataProtected;

  /// No description provided for @metadataCurrentExternal.
  ///
  /// In en, this message translates to:
  /// **'Current: {current}\n{provider}: {external}'**
  String metadataCurrentExternal(
    Object current,
    Object external,
    Object provider,
  );

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @coverDialogSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search cover'**
  String get coverDialogSearchTitle;

  /// No description provided for @coverDialogChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change cover'**
  String get coverDialogChangeTitle;

  /// No description provided for @coverSearchIn.
  ///
  /// In en, this message translates to:
  /// **'Search in {provider}'**
  String coverSearchIn(Object provider);

  /// No description provided for @coverUseLocalFile.
  ///
  /// In en, this message translates to:
  /// **'Use local file'**
  String get coverUseLocalFile;

  /// No description provided for @coverNoResults.
  ///
  /// In en, this message translates to:
  /// **'No covers yet'**
  String get coverNoResults;

  /// No description provided for @coverNoResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'Search for a game in {provider} or choose a local file.'**
  String coverNoResultsMessage(Object provider);

  /// No description provided for @coverSave.
  ///
  /// In en, this message translates to:
  /// **'Save cover'**
  String get coverSave;

  /// No description provided for @providerNoCovers.
  ///
  /// In en, this message translates to:
  /// **'{provider} returned no covers.'**
  String providerNoCovers(Object provider);

  /// No description provided for @coverOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'The cover operation could not be completed.'**
  String get coverOperationFailed;

  /// No description provided for @warnings.
  ///
  /// In en, this message translates to:
  /// **'Warnings'**
  String get warnings;

  /// No description provided for @errors.
  ///
  /// In en, this message translates to:
  /// **'Errors'**
  String get errors;

  /// No description provided for @csvImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Notion CSV'**
  String get csvImportTitle;

  /// No description provided for @csvFlowTitle.
  ///
  /// In en, this message translates to:
  /// **'Import workflow'**
  String get csvFlowTitle;

  /// No description provided for @csvFlowDescription.
  ///
  /// In en, this message translates to:
  /// **'This workflow creates new games from a CSV exported by Notion. It does not update existing games and lets you review the mapping before applying changes.'**
  String get csvFlowDescription;

  /// No description provided for @csvMappingNeedsName.
  ///
  /// In en, this message translates to:
  /// **'The mapping needs a Name column.'**
  String get csvMappingNeedsName;

  /// No description provided for @csvConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm import'**
  String get csvConfirmTitle;

  /// No description provided for @csvConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'{count} games will be imported. Existing games will not be updated.'**
  String csvConfirmMessage(Object count);

  /// No description provided for @csvImportAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get csvImportAction;

  /// No description provided for @stepOne.
  ///
  /// In en, this message translates to:
  /// **'Step 1'**
  String get stepOne;

  /// No description provided for @stepTwo.
  ///
  /// In en, this message translates to:
  /// **'Step 2'**
  String get stepTwo;

  /// No description provided for @stepThree.
  ///
  /// In en, this message translates to:
  /// **'Step 3'**
  String get stepThree;

  /// No description provided for @stepFour.
  ///
  /// In en, this message translates to:
  /// **'Step 4'**
  String get stepFour;

  /// No description provided for @csvChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get csvChooseFile;

  /// No description provided for @csvChooseFileDescription.
  ///
  /// In en, this message translates to:
  /// **'Select the CSV exported by Notion. The app detects the delimiter, columns, and row count before continuing.'**
  String get csvChooseFileDescription;

  /// No description provided for @csvNoFile.
  ///
  /// In en, this message translates to:
  /// **'No file selected yet'**
  String get csvNoFile;

  /// No description provided for @csvNoFileMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose a CSV to review headers, mapping, and the import preview.'**
  String get csvNoFileMessage;

  /// No description provided for @csvRows.
  ///
  /// In en, this message translates to:
  /// **'{count} rows'**
  String csvRows(Object count);

  /// No description provided for @csvColumns.
  ///
  /// In en, this message translates to:
  /// **'{count} columns'**
  String csvColumns(Object count);

  /// No description provided for @csvDelimiter.
  ///
  /// In en, this message translates to:
  /// **'Delimiter “{delimiter}”'**
  String csvDelimiter(Object delimiter);

  /// No description provided for @csvSelect.
  ///
  /// In en, this message translates to:
  /// **'Select CSV'**
  String get csvSelect;

  /// No description provided for @csvChange.
  ///
  /// In en, this message translates to:
  /// **'Change CSV'**
  String get csvChange;

  /// No description provided for @csvColumnMapping.
  ///
  /// In en, this message translates to:
  /// **'Column mapping'**
  String get csvColumnMapping;

  /// No description provided for @csvColumnMappingDescription.
  ///
  /// In en, this message translates to:
  /// **'Define how CSV headers are interpreted. Only Name is required to generate the preview.'**
  String get csvColumnMappingDescription;

  /// No description provided for @csvMissingNameMapping.
  ///
  /// In en, this message translates to:
  /// **'Map Name before generating the preview.'**
  String get csvMissingNameMapping;

  /// No description provided for @csvDoNotImport.
  ///
  /// In en, this message translates to:
  /// **'Do not import'**
  String get csvDoNotImport;

  /// No description provided for @csvGeneratePreview.
  ///
  /// In en, this message translates to:
  /// **'Generate preview'**
  String get csvGeneratePreview;

  /// No description provided for @csvPreviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Review which rows will be imported, omitted, or reported with warnings and duplicates.'**
  String get csvPreviewDescription;

  /// No description provided for @csvConfirmImport.
  ///
  /// In en, this message translates to:
  /// **'Confirm import'**
  String get csvConfirmImport;

  /// No description provided for @csvImportable.
  ///
  /// In en, this message translates to:
  /// **'{count} importable'**
  String csvImportable(Object count);

  /// No description provided for @csvOmitted.
  ///
  /// In en, this message translates to:
  /// **'{count} omitted'**
  String csvOmitted(Object count);

  /// No description provided for @csvWithWarnings.
  ///
  /// In en, this message translates to:
  /// **'{count} with warnings'**
  String csvWithWarnings(Object count);

  /// No description provided for @csvWithErrors.
  ///
  /// In en, this message translates to:
  /// **'{count} with errors'**
  String csvWithErrors(Object count);

  /// No description provided for @csvDuplicates.
  ///
  /// In en, this message translates to:
  /// **'{count} duplicates'**
  String csvDuplicates(Object count);

  /// No description provided for @csvNoRows.
  ///
  /// In en, this message translates to:
  /// **'No rows to review'**
  String get csvNoRows;

  /// No description provided for @csvNoRowsMessage.
  ///
  /// In en, this message translates to:
  /// **'The preview did not generate visible rows to import.'**
  String get csvNoRowsMessage;

  /// No description provided for @csvUnnamedRow.
  ///
  /// In en, this message translates to:
  /// **'Row {row} without a name'**
  String csvUnnamedRow(Object row);

  /// No description provided for @csvHasErrors.
  ///
  /// In en, this message translates to:
  /// **'Has errors'**
  String get csvHasErrors;

  /// No description provided for @csvWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get csvWarning;

  /// No description provided for @csvDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get csvDuplicate;

  /// No description provided for @csvSkipDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Skip duplicate'**
  String get csvSkipDuplicate;

  /// No description provided for @csvCreateAnyway.
  ///
  /// In en, this message translates to:
  /// **'Create anyway'**
  String get csvCreateAnyway;

  /// No description provided for @csvResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get csvResult;

  /// No description provided for @csvResultDescription.
  ///
  /// In en, this message translates to:
  /// **'A summary of what actually entered your local library.'**
  String get csvResultDescription;

  /// No description provided for @csvImported.
  ///
  /// In en, this message translates to:
  /// **'Imported {count}'**
  String csvImported(Object count);

  /// No description provided for @csvSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped {count}'**
  String csvSkipped(Object count);

  /// No description provided for @csvDuplicateSkipped.
  ///
  /// In en, this message translates to:
  /// **'Duplicates {count}'**
  String csvDuplicateSkipped(Object count);

  /// No description provided for @csvPlatformsCreated.
  ///
  /// In en, this message translates to:
  /// **'Platforms {count}'**
  String csvPlatformsCreated(Object count);

  /// No description provided for @csvGenresCreated.
  ///
  /// In en, this message translates to:
  /// **'Genres {count}'**
  String csvGenresCreated(Object count);

  /// No description provided for @csvBackToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Back to library'**
  String get csvBackToLibrary;

  /// No description provided for @cannotContinue.
  ///
  /// In en, this message translates to:
  /// **'Could not continue'**
  String get cannotContinue;

  /// No description provided for @importFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get importFieldTitle;

  /// No description provided for @importFieldReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'Release date'**
  String get importFieldReleaseDate;

  /// No description provided for @importFieldCompletedAt.
  ///
  /// In en, this message translates to:
  /// **'Completion date'**
  String get importFieldCompletedAt;

  /// No description provided for @importFieldHours.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get importFieldHours;

  /// No description provided for @importFieldRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get importFieldRating;

  /// No description provided for @importFieldGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get importFieldGenres;

  /// No description provided for @importFieldPlatforms.
  ///
  /// In en, this message translates to:
  /// **'Platforms'**
  String get importFieldPlatforms;

  /// No description provided for @importFieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get importFieldStatus;

  /// No description provided for @importFieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get importFieldType;

  /// No description provided for @importFieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get importFieldNotes;

  /// No description provided for @bulkTitle.
  ///
  /// In en, this message translates to:
  /// **'Import metadata'**
  String get bulkTitle;

  /// No description provided for @bulkIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Bulk import'**
  String get bulkIntroTitle;

  /// No description provided for @bulkIntroDescription.
  ///
  /// In en, this message translates to:
  /// **'Define the scope, review the preview, and confirm exactly which metadata or covers will be applied before running batch changes.'**
  String get bulkIntroDescription;

  /// No description provided for @bulkLoadingLibrary.
  ///
  /// In en, this message translates to:
  /// **'Loading library'**
  String get bulkLoadingLibrary;

  /// No description provided for @bulkPreviewFailed.
  ///
  /// In en, this message translates to:
  /// **'The preview could not be generated.'**
  String get bulkPreviewFailed;

  /// No description provided for @bulkConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm bulk import'**
  String get bulkConfirmTitle;

  /// No description provided for @bulkConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Only selected games, fields, and covers will be applied.'**
  String get bulkConfirmMessage;

  /// No description provided for @bulkConfirmSummary.
  ///
  /// In en, this message translates to:
  /// **'Games: {games}\nNew fields: {newFields}\nReplaced fields: {replacedFields}\nNew covers: {newCovers}\nReplaced covers: {replacedCovers}'**
  String bulkConfirmSummary(
    Object games,
    Object newCovers,
    Object newFields,
    Object replacedCovers,
    Object replacedFields,
  );

  /// No description provided for @bulkTypeConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Type {keyword} to confirm.'**
  String bulkTypeConfirmation(Object keyword);

  /// No description provided for @bulkReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get bulkReplace;

  /// No description provided for @bulkApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get bulkApply;

  /// No description provided for @bulkScoreValue.
  ///
  /// In en, this message translates to:
  /// **'Score {score}'**
  String bulkScoreValue(Object score);

  /// No description provided for @bulkGlobalIssue.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get bulkGlobalIssue;

  /// No description provided for @bulkIssueNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'The provider returned no candidates.'**
  String get bulkIssueNoCandidates;

  /// No description provided for @bulkIssueProbableMatch.
  ///
  /// In en, this message translates to:
  /// **'Probable match: review it before applying.'**
  String get bulkIssueProbableMatch;

  /// No description provided for @bulkIssueAmbiguousMatch.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous match: manual review is required.'**
  String get bulkIssueAmbiguousMatch;

  /// No description provided for @bulkIssueExternalReplacementAllowed.
  ///
  /// In en, this message translates to:
  /// **'This game already has another external match for the provider. It is replaced only when you include the game and confirm the replacement.'**
  String get bulkIssueExternalReplacementAllowed;

  /// No description provided for @bulkIssueExternalReplacementBlocked.
  ///
  /// In en, this message translates to:
  /// **'This game already has another external match for the provider. Choose Review and replace to allow the replacement.'**
  String get bulkIssueExternalReplacementBlocked;

  /// No description provided for @bulkIssueExistingCover.
  ///
  /// In en, this message translates to:
  /// **'A cover is already selected.'**
  String get bulkIssueExistingCover;

  /// No description provided for @bulkIssueReplacementAvailable.
  ///
  /// In en, this message translates to:
  /// **'A cover replacement is available.'**
  String get bulkIssueReplacementAvailable;

  /// No description provided for @bulkIssueNoCover.
  ///
  /// In en, this message translates to:
  /// **'No applicable cover was found.'**
  String get bulkIssueNoCover;

  /// No description provided for @bulkIssueReviewRequired.
  ///
  /// In en, this message translates to:
  /// **'Review this item before applying changes.'**
  String get bulkIssueReviewRequired;

  /// No description provided for @bulkMatchReasonExistingExternalId.
  ///
  /// In en, this message translates to:
  /// **'existing external ID'**
  String get bulkMatchReasonExistingExternalId;

  /// No description provided for @bulkMatchReasonExactTitle.
  ///
  /// In en, this message translates to:
  /// **'exact title'**
  String get bulkMatchReasonExactTitle;

  /// No description provided for @bulkMatchReasonSimilarTitle.
  ///
  /// In en, this message translates to:
  /// **'similar title'**
  String get bulkMatchReasonSimilarTitle;

  /// No description provided for @bulkMatchReasonSameYear.
  ///
  /// In en, this message translates to:
  /// **'same year'**
  String get bulkMatchReasonSameYear;

  /// No description provided for @bulkMatchReasonNearbyYear.
  ///
  /// In en, this message translates to:
  /// **'nearby year'**
  String get bulkMatchReasonNearbyYear;

  /// No description provided for @bulkMatchReasonMatchingPlatform.
  ///
  /// In en, this message translates to:
  /// **'matching platform'**
  String get bulkMatchReasonMatchingPlatform;

  /// No description provided for @bulkMatchReasonFirstCandidate.
  ///
  /// In en, this message translates to:
  /// **'first candidate'**
  String get bulkMatchReasonFirstCandidate;

  /// No description provided for @bulkMatchReasonOther.
  ///
  /// In en, this message translates to:
  /// **'provider match'**
  String get bulkMatchReasonOther;

  /// No description provided for @bulkWhatImport.
  ///
  /// In en, this message translates to:
  /// **'What do you want to import?'**
  String get bulkWhatImport;

  /// No description provided for @bulkWhatImportDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the import type, then adjust scope, provider, and replacement rules before generating the preview.'**
  String get bulkWhatImportDescription;

  /// No description provided for @bulkGamesToAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Games to analyze'**
  String get bulkGamesToAnalyze;

  /// No description provided for @bulkGamesToAnalyzeHelper.
  ///
  /// In en, this message translates to:
  /// **'This does not decide what gets overwritten.'**
  String get bulkGamesToAnalyzeHelper;

  /// No description provided for @bulkMetadataProvider.
  ///
  /// In en, this message translates to:
  /// **'Metadata provider'**
  String get bulkMetadataProvider;

  /// No description provided for @bulkMetadataMode.
  ///
  /// In en, this message translates to:
  /// **'Metadata mode'**
  String get bulkMetadataMode;

  /// No description provided for @bulkCoverSource.
  ///
  /// In en, this message translates to:
  /// **'Cover source'**
  String get bulkCoverSource;

  /// No description provided for @bulkExistingCovers.
  ///
  /// In en, this message translates to:
  /// **'Existing covers'**
  String get bulkExistingCovers;

  /// No description provided for @bulkScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning library'**
  String get bulkScanning;

  /// No description provided for @bulkPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get bulkPreviewTitle;

  /// No description provided for @bulkPreviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Filter matches, review changes, and leave selected only the games and fields you want to apply.'**
  String get bulkPreviewDescription;

  /// No description provided for @bulkAnalyzed.
  ///
  /// In en, this message translates to:
  /// **'Analyzed'**
  String get bulkAnalyzed;

  /// No description provided for @bulkWithMatch.
  ///
  /// In en, this message translates to:
  /// **'Matched'**
  String get bulkWithMatch;

  /// No description provided for @bulkWithoutMatch.
  ///
  /// In en, this message translates to:
  /// **'No match'**
  String get bulkWithoutMatch;

  /// No description provided for @bulkSafe.
  ///
  /// In en, this message translates to:
  /// **'Safe'**
  String get bulkSafe;

  /// No description provided for @bulkProbable.
  ///
  /// In en, this message translates to:
  /// **'Probable'**
  String get bulkProbable;

  /// No description provided for @bulkAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous'**
  String get bulkAmbiguous;

  /// No description provided for @bulkWithCover.
  ///
  /// In en, this message translates to:
  /// **'With cover'**
  String get bulkWithCover;

  /// No description provided for @bulkWithoutCover.
  ///
  /// In en, this message translates to:
  /// **'Without cover'**
  String get bulkWithoutCover;

  /// No description provided for @bulkSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get bulkSelected;

  /// No description provided for @bulkNewFields.
  ///
  /// In en, this message translates to:
  /// **'New fields'**
  String get bulkNewFields;

  /// No description provided for @bulkReplacedFields.
  ///
  /// In en, this message translates to:
  /// **'Replaced fields'**
  String get bulkReplacedFields;

  /// No description provided for @bulkNewCovers.
  ///
  /// In en, this message translates to:
  /// **'New covers'**
  String get bulkNewCovers;

  /// No description provided for @bulkReplacedCovers.
  ///
  /// In en, this message translates to:
  /// **'Replaced covers'**
  String get bulkReplacedCovers;

  /// No description provided for @bulkSelectVisible.
  ///
  /// In en, this message translates to:
  /// **'Select visible'**
  String get bulkSelectVisible;

  /// No description provided for @bulkDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get bulkDeselectAll;

  /// No description provided for @bulkSelectSafe.
  ///
  /// In en, this message translates to:
  /// **'Select safe'**
  String get bulkSelectSafe;

  /// No description provided for @bulkNewCoverSelection.
  ///
  /// In en, this message translates to:
  /// **'New covers'**
  String get bulkNewCoverSelection;

  /// No description provided for @bulkCoverReplacements.
  ///
  /// In en, this message translates to:
  /// **'Cover replacements'**
  String get bulkCoverReplacements;

  /// No description provided for @bulkReplaceableFields.
  ///
  /// In en, this message translates to:
  /// **'Replaceable fields'**
  String get bulkReplaceableFields;

  /// No description provided for @bulkNoGamesForFilter.
  ///
  /// In en, this message translates to:
  /// **'No games match this filter'**
  String get bulkNoGamesForFilter;

  /// No description provided for @bulkNoGamesForFilterMessage.
  ///
  /// In en, this message translates to:
  /// **'Try changing the preview filter or reviewing the scope selected in the previous step.'**
  String get bulkNoGamesForFilterMessage;

  /// No description provided for @bulkCandidates.
  ///
  /// In en, this message translates to:
  /// **'Candidates'**
  String get bulkCandidates;

  /// No description provided for @bulkUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get bulkUse;

  /// No description provided for @bulkNoMetadataFields.
  ///
  /// In en, this message translates to:
  /// **'There are no metadata fields to apply.'**
  String get bulkNoMetadataFields;

  /// No description provided for @bulkFields.
  ///
  /// In en, this message translates to:
  /// **'Fields'**
  String get bulkFields;

  /// No description provided for @bulkCurrentExternal.
  ///
  /// In en, this message translates to:
  /// **'Current: {current}\nExternal: {external}'**
  String bulkCurrentExternal(Object current, Object external);

  /// No description provided for @bulkSaveCover.
  ///
  /// In en, this message translates to:
  /// **'Save cover'**
  String get bulkSaveCover;

  /// No description provided for @bulkChooseCover.
  ///
  /// In en, this message translates to:
  /// **'Choose cover'**
  String get bulkChooseCover;

  /// No description provided for @bulkNoCoverFound.
  ///
  /// In en, this message translates to:
  /// **'No cover found'**
  String get bulkNoCoverFound;

  /// No description provided for @bulkCoverReplacementSelected.
  ///
  /// In en, this message translates to:
  /// **'Cover replacement selected'**
  String get bulkCoverReplacementSelected;

  /// No description provided for @bulkNewCoverSelected.
  ///
  /// In en, this message translates to:
  /// **'New cover selected'**
  String get bulkNewCoverSelected;

  /// No description provided for @bulkAlreadyHasCover.
  ///
  /// In en, this message translates to:
  /// **'Already has a cover'**
  String get bulkAlreadyHasCover;

  /// No description provided for @bulkCoverFound.
  ///
  /// In en, this message translates to:
  /// **'Cover found'**
  String get bulkCoverFound;

  /// No description provided for @bulkChooseCoverFor.
  ///
  /// In en, this message translates to:
  /// **'Choose cover · {title}'**
  String bulkChooseCoverFor(Object title);

  /// No description provided for @bulkFinalConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Final confirmation'**
  String get bulkFinalConfirmation;

  /// No description provided for @bulkFinalConfirmationDescription.
  ///
  /// In en, this message translates to:
  /// **'Only games, fields, and covers that remain selected in the preview will be applied.'**
  String get bulkFinalConfirmationDescription;

  /// No description provided for @bulkFinalSummary.
  ///
  /// In en, this message translates to:
  /// **'{games} selected games · {newFields} fields to complete · {replacedFields} fields to replace · {newCovers} new covers · {replacedCovers} covers to replace.'**
  String bulkFinalSummary(
    Object games,
    Object newCovers,
    Object newFields,
    Object replacedCovers,
    Object replacedFields,
  );

  /// No description provided for @bulkApplyChanges.
  ///
  /// In en, this message translates to:
  /// **'Apply changes'**
  String get bulkApplyChanges;

  /// No description provided for @bulkResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Import complete'**
  String get bulkResultTitle;

  /// No description provided for @bulkResultDescription.
  ///
  /// In en, this message translates to:
  /// **'A summary of matches, saved changes, and warnings or errors returned by the process.'**
  String get bulkResultDescription;

  /// No description provided for @bulkProcessed.
  ///
  /// In en, this message translates to:
  /// **'Processed'**
  String get bulkProcessed;

  /// No description provided for @bulkNewMetadata.
  ///
  /// In en, this message translates to:
  /// **'New metadata'**
  String get bulkNewMetadata;

  /// No description provided for @bulkReplacedMetadata.
  ///
  /// In en, this message translates to:
  /// **'Replaced metadata'**
  String get bulkReplacedMetadata;

  /// No description provided for @bulkLinks.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get bulkLinks;

  /// No description provided for @bulkSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get bulkSkipped;

  /// No description provided for @bulkNewPreview.
  ///
  /// In en, this message translates to:
  /// **'Generate new preview'**
  String get bulkNewPreview;

  /// No description provided for @bulkFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get bulkFilterAll;

  /// No description provided for @bulkFilterSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get bulkFilterSelected;

  /// No description provided for @bulkFilterSafe.
  ///
  /// In en, this message translates to:
  /// **'Safe'**
  String get bulkFilterSafe;

  /// No description provided for @bulkFilterProbable.
  ///
  /// In en, this message translates to:
  /// **'Probable'**
  String get bulkFilterProbable;

  /// No description provided for @bulkFilterAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous'**
  String get bulkFilterAmbiguous;

  /// No description provided for @bulkFilterErrors.
  ///
  /// In en, this message translates to:
  /// **'Errors'**
  String get bulkFilterErrors;

  /// No description provided for @bulkFilterNoResult.
  ///
  /// In en, this message translates to:
  /// **'No result'**
  String get bulkFilterNoResult;

  /// No description provided for @bulkFilterMetadata.
  ///
  /// In en, this message translates to:
  /// **'With metadata'**
  String get bulkFilterMetadata;

  /// No description provided for @bulkFilterCover.
  ///
  /// In en, this message translates to:
  /// **'With cover'**
  String get bulkFilterCover;

  /// No description provided for @bulkFilterReplacements.
  ///
  /// In en, this message translates to:
  /// **'With replacements'**
  String get bulkFilterReplacements;

  /// No description provided for @bulkScopeAll.
  ///
  /// In en, this message translates to:
  /// **'All active games'**
  String get bulkScopeAll;

  /// No description provided for @bulkScopeNoMetadata.
  ///
  /// In en, this message translates to:
  /// **'Only without metadata'**
  String get bulkScopeNoMetadata;

  /// No description provided for @bulkScopeNoCover.
  ///
  /// In en, this message translates to:
  /// **'Only without cover'**
  String get bulkScopeNoCover;

  /// No description provided for @bulkScopeIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Only incomplete data'**
  String get bulkScopeIncomplete;

  /// No description provided for @bulkContentMetadataOnly.
  ///
  /// In en, this message translates to:
  /// **'Metadata only'**
  String get bulkContentMetadataOnly;

  /// No description provided for @bulkContentCoverOnly.
  ///
  /// In en, this message translates to:
  /// **'Cover art only'**
  String get bulkContentCoverOnly;

  /// No description provided for @bulkContentBoth.
  ///
  /// In en, this message translates to:
  /// **'Metadata + cover art'**
  String get bulkContentBoth;

  /// No description provided for @bulkContentMetadataOnlyDescription.
  ///
  /// In en, this message translates to:
  /// **'Complete or review metadata fields without downloading covers.'**
  String get bulkContentMetadataOnlyDescription;

  /// No description provided for @bulkContentCoverOnlyDescription.
  ///
  /// In en, this message translates to:
  /// **'Search for covers for existing games without applying metadata fields.'**
  String get bulkContentCoverOnlyDescription;

  /// No description provided for @bulkContentBothDescription.
  ///
  /// In en, this message translates to:
  /// **'Review metadata and covers in the same preview before applying.'**
  String get bulkContentBothDescription;

  /// No description provided for @bulkConfidenceSafe.
  ///
  /// In en, this message translates to:
  /// **'Safe'**
  String get bulkConfidenceSafe;

  /// No description provided for @bulkConfidenceProbable.
  ///
  /// In en, this message translates to:
  /// **'Probable'**
  String get bulkConfidenceProbable;

  /// No description provided for @bulkConfidenceAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Ambiguous'**
  String get bulkConfidenceAmbiguous;

  /// No description provided for @bulkConfidenceNone.
  ///
  /// In en, this message translates to:
  /// **'No match'**
  String get bulkConfidenceNone;

  /// No description provided for @bulkCompleteMissing.
  ///
  /// In en, this message translates to:
  /// **'Complete missing'**
  String get bulkCompleteMissing;

  /// No description provided for @bulkReviewReplace.
  ///
  /// In en, this message translates to:
  /// **'Review and replace'**
  String get bulkReviewReplace;

  /// No description provided for @bulkNoCovers.
  ///
  /// In en, this message translates to:
  /// **'Do not import covers'**
  String get bulkNoCovers;

  /// No description provided for @bulkIgdbFirst.
  ///
  /// In en, this message translates to:
  /// **'IGDB first + SteamGridDB fallback'**
  String get bulkIgdbFirst;

  /// No description provided for @bulkSteamFirst.
  ///
  /// In en, this message translates to:
  /// **'SteamGridDB first + IGDB fallback'**
  String get bulkSteamFirst;

  /// No description provided for @bulkKeepCovers.
  ///
  /// In en, this message translates to:
  /// **'Keep existing covers'**
  String get bulkKeepCovers;

  /// No description provided for @bulkAllowCoverReplace.
  ///
  /// In en, this message translates to:
  /// **'Allow replacement with confirmation'**
  String get bulkAllowCoverReplace;

  /// No description provided for @bulkCurrentCover.
  ///
  /// In en, this message translates to:
  /// **'current cover'**
  String get bulkCurrentCover;

  /// No description provided for @bulkReplacesCover.
  ///
  /// In en, this message translates to:
  /// **'replaces {cover}'**
  String bulkReplacesCover(Object cover);

  /// No description provided for @gamePlayedPlatform.
  ///
  /// In en, this message translates to:
  /// **'Played on'**
  String get gamePlayedPlatform;

  /// No description provided for @gameHoursInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a non-negative number.'**
  String get gameHoursInvalid;

  /// No description provided for @logPreviousYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year'**
  String get logPreviousYear;

  /// No description provided for @logNextYear.
  ///
  /// In en, this message translates to:
  /// **'Next year'**
  String get logNextYear;

  /// No description provided for @logUnknownYear.
  ///
  /// In en, this message translates to:
  /// **'No year'**
  String get logUnknownYear;

  /// No description provided for @logPlayedYear.
  ///
  /// In en, this message translates to:
  /// **'Played year (optional)'**
  String get logPlayedYear;

  /// No description provided for @logInvalidYear.
  ///
  /// In en, this message translates to:
  /// **'Enter a year between 1 and 9999.'**
  String get logInvalidYear;

  /// No description provided for @logAddGame.
  ///
  /// In en, this message translates to:
  /// **'Add game'**
  String get logAddGame;

  /// No description provided for @logEmptyYear.
  ///
  /// In en, this message translates to:
  /// **'No games here yet'**
  String get logEmptyYear;

  /// No description provided for @logEmptyYearHint.
  ///
  /// In en, this message translates to:
  /// **'Add a game or choose another year. Undated records are under No year.'**
  String get logEmptyYearHint;

  /// No description provided for @logNoSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No matching games'**
  String get logNoSearchResults;

  /// No description provided for @logSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Try another title or choose another year.'**
  String get logSearchHint;

  /// No description provided for @logFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get logFilters;

  /// No description provided for @logShowFilters.
  ///
  /// In en, this message translates to:
  /// **'Show filters'**
  String get logShowFilters;

  /// No description provided for @logHideFilters.
  ///
  /// In en, this message translates to:
  /// **'Hide filters'**
  String get logHideFilters;

  /// No description provided for @logFilterStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get logFilterStatus;

  /// No description provided for @logFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get logFilterAll;

  /// No description provided for @logFilterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get logFilterCompleted;

  /// No description provided for @logFilterUnfinished.
  ///
  /// In en, this message translates to:
  /// **'Not completed'**
  String get logFilterUnfinished;

  /// No description provided for @logFilterPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get logFilterPlatform;

  /// No description provided for @logFilterNoPlatforms.
  ///
  /// In en, this message translates to:
  /// **'No played platforms this year.'**
  String get logFilterNoPlatforms;

  /// No description provided for @logFilterRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get logFilterRating;

  /// No description provided for @logFilterAnyRating.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get logFilterAnyRating;

  /// No description provided for @logFilterFourPlus.
  ///
  /// In en, this message translates to:
  /// **'4★ or higher'**
  String get logFilterFourPlus;

  /// No description provided for @logFilterThreePlus.
  ///
  /// In en, this message translates to:
  /// **'3★ or higher'**
  String get logFilterThreePlus;

  /// No description provided for @logFilterUnrated.
  ///
  /// In en, this message translates to:
  /// **'Unrated'**
  String get logFilterUnrated;

  /// No description provided for @logClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get logClearFilters;

  /// No description provided for @logFilteredEmpty.
  ///
  /// In en, this message translates to:
  /// **'No games match these filters.'**
  String get logFilteredEmpty;

  /// No description provided for @recapView.
  ///
  /// In en, this message translates to:
  /// **'View Recap'**
  String get recapView;

  /// No description provided for @recapTitle.
  ///
  /// In en, this message translates to:
  /// **'Recap {year}'**
  String recapTitle(int year);

  /// No description provided for @recapFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get recapFormat;

  /// No description provided for @recapHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get recapHorizontal;

  /// No description provided for @recapVertical.
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get recapVertical;

  /// No description provided for @recapStory.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get recapStory;

  /// No description provided for @recapPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get recapPreview;

  /// No description provided for @recapGames.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 game} other{{count} games}}'**
  String recapGames(int count);

  /// No description provided for @recapFinished.
  ///
  /// In en, this message translates to:
  /// **'{count} finished'**
  String recapFinished(int count);

  /// No description provided for @recapImages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 image} other{{count} images}}'**
  String recapImages(int count);

  /// No description provided for @recapPage.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String recapPage(int page, int total);

  /// No description provided for @recapPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get recapPrevious;

  /// No description provided for @recapNext.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get recapNext;

  /// No description provided for @recapSave.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get recapSave;

  /// No description provided for @recapSaveAll.
  ///
  /// In en, this message translates to:
  /// **'Save all pages'**
  String get recapSaveAll;

  /// No description provided for @recapCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy image'**
  String get recapCopy;

  /// No description provided for @recapShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get recapShare;

  /// No description provided for @recapShareAll.
  ///
  /// In en, this message translates to:
  /// **'Share all pages'**
  String get recapShareAll;

  /// No description provided for @recapCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current page'**
  String get recapCurrent;

  /// No description provided for @recapSaved.
  ///
  /// In en, this message translates to:
  /// **'Image saved'**
  String get recapSaved;

  /// No description provided for @recapSavedAll.
  ///
  /// In en, this message translates to:
  /// **'All images saved'**
  String get recapSavedAll;

  /// No description provided for @recapCopied.
  ///
  /// In en, this message translates to:
  /// **'Image copied'**
  String get recapCopied;

  /// No description provided for @recapOpened.
  ///
  /// In en, this message translates to:
  /// **'Share sheet opened'**
  String get recapOpened;

  /// No description provided for @recapGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating image'**
  String get recapGenerating;

  /// No description provided for @recapProgress.
  ///
  /// In en, this message translates to:
  /// **'Preparing image {page} of {total}'**
  String recapProgress(int page, int total);

  /// No description provided for @recapPartial.
  ///
  /// In en, this message translates to:
  /// **'Saved {done} of {total} images. Export interrupted.'**
  String recapPartial(int done, int total);

  /// No description provided for @recapRenderError.
  ///
  /// In en, this message translates to:
  /// **'Could not generate the image.'**
  String get recapRenderError;

  /// No description provided for @recapFitError.
  ///
  /// In en, this message translates to:
  /// **'A title or statistic does not fit. Try another format.'**
  String get recapFitError;

  /// No description provided for @recapSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the image.'**
  String get recapSaveError;

  /// No description provided for @recapCopyError.
  ///
  /// In en, this message translates to:
  /// **'Could not copy the image.'**
  String get recapCopyError;

  /// No description provided for @recapShareError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the share sheet.'**
  String get recapShareError;

  /// No description provided for @statisticsFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get statisticsFinished;

  /// No description provided for @statisticsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get statisticsUnavailable;

  /// No description provided for @statisticsEmptyYear.
  ///
  /// In en, this message translates to:
  /// **'No games this year'**
  String get statisticsEmptyYear;

  /// No description provided for @statisticsEmptyYearHint.
  ///
  /// In en, this message translates to:
  /// **'Games without a year remain available under No year in Games.'**
  String get statisticsEmptyYearHint;

  /// No description provided for @statisticsFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get statisticsFavorites;

  /// No description provided for @statisticsNoRatedGames.
  ///
  /// In en, this message translates to:
  /// **'No rated games this year yet.'**
  String get statisticsNoRatedGames;

  /// No description provided for @statisticsPlayedPlatforms.
  ///
  /// In en, this message translates to:
  /// **'Where I played'**
  String get statisticsPlayedPlatforms;

  /// No description provided for @statisticsPlayedPlatformsHint.
  ///
  /// In en, this message translates to:
  /// **'Games by recorded played platform.'**
  String get statisticsPlayedPlatformsHint;

  /// No description provided for @statisticsNoPlayedPlatforms.
  ///
  /// In en, this message translates to:
  /// **'No played platforms recorded this year yet.'**
  String get statisticsNoPlayedPlatforms;

  /// No description provided for @logCollectionHeading.
  ///
  /// In en, this message translates to:
  /// **'My library'**
  String get logCollectionHeading;

  /// No description provided for @settingsMetadataSources.
  ///
  /// In en, this message translates to:
  /// **'Metadata sources'**
  String get settingsMetadataSources;

  /// No description provided for @settingsApplication.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get settingsApplication;

  /// No description provided for @columnTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get columnTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

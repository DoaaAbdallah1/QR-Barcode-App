import 'package:flutter/widgets.dart';
import '../../models/code_item_model.dart';
import 'gen/app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension AppLocalizationsX on AppLocalizations {
  String categoryName(CodeCategoryEnum c) => switch (c) {
        CodeCategoryEnum.event => event, CodeCategoryEnum.url => url, CodeCategoryEnum.phone => phone,
        CodeCategoryEnum.wifi => wifi, CodeCategoryEnum.text => text, CodeCategoryEnum.location => location,
      };

  String field(String key) => switch (key) {
        'fEventTitle' => fEventTitle, 'fEventPlace' => fEventPlace, 'fStartDate' => fStartDate,
        'fEndDate' => fEndDate, 'fUrl' => fUrl, 'fPhone' => fPhone, 'fSsid' => fSsid, 'fPassword' => fPassword,
        'fText' => fText, 'fLat' => fLat, 'fLng' => fLng, 'fMapLink' => fMapLink,
        'dCreated' => dCreated, _ => dContent,
      };

  String err(String key) => switch (key) {
        'errUrl' => errUrl, 'errPhone' => errPhone, 'errMap' => errMap, 'errEnd' => errEnd,
        'errStart' => errStart, _ => errRequired,
      };
}

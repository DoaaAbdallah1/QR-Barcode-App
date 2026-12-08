import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../models/code_item_model.dart';

IconData iconForCategory(CodeCategoryEnum c) => switch (c) {
      CodeCategoryEnum.event => Iconsax.calendar_1_copy,
      CodeCategoryEnum.url => Iconsax.link_21_copy,
      CodeCategoryEnum.phone => Iconsax.call_copy,
      CodeCategoryEnum.wifi => Iconsax.wifi_copy,
      CodeCategoryEnum.text => Iconsax.document_text_1_copy,
      CodeCategoryEnum.location => Iconsax.location_copy,
    };

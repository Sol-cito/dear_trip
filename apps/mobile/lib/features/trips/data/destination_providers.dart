import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/destination_catalogue.dart';

final destinationCatalogueProvider = FutureProvider<DestinationCatalogue>((
  ref,
) async {
  final source = await rootBundle.loadString('assets/places/catalogue.json');
  return compute(DestinationCatalogue.parse, source);
});

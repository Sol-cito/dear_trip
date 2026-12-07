# 0009 — Country and optional city destinations

The destination step requires selection of a country or territory from an autocomplete list. After country selection, an optional city autocomplete searches only that country's catalogue. Changing the country clears its city. An unfinished city query must be selected or cleared before continuing. The back action preserves completed selections. City aliases support local scripts and transliterations. The selected label is preserved with the trip.

Search runs offline. The bundled catalogue contains 250 country/territory entries and 34,269 GeoNames cities15000 records. Country names use Unicode CLDR translations for the eight app languages. City labels use the matched alias or the GeoNames primary name, so city names have coverage-dependent localization. The catalogue covers cities of more than 15,000 inhabitants and capitals per the source, with omissions possible. A country-only trip can be created when a city is absent.

Schema version 2 adds nullable country code/name and city GeoNames ID/name/center latitude/longitude columns. Existing destination names and letters remain intact without guessed country or city assignments. Country-only trips have null city fields. The display salutation uses the city if selected, otherwise the country. Coordinates describe the selected city center. Future location and AI features can use the structured fields under their own consent flows.

## Sources and licenses

GeoNames cities15000.zip, countryInfo.txt and admin1CodesASCII.txt were downloaded on 2026-12-07. The adapted asset keeps city identity, names, aliases, region and coordinates, sorted by population. GeoNames is licensed under CC BY 4.0. Source links and the adaptation notice appear in Settings licenses. The destination form shows country and city guidance.

Unicode CLDR country names are from cldr-json revision 7d2b9cb11cec08f4d333ad73209deb3df0711c3b, using cldr-localenames-full/main/{en,ko,ja,zh,de,fr,es,pt}/territories.json. The original Unicode License V3 is bundled and registered in Settings licenses. Country search includes names across the supported languages and CLDR alternate names.

- [GeoNames extract and format](https://download.geonames.org/export/dump/)
- [GeoNames attribution license](https://creativecommons.org/licenses/by/4.0/)
- [CLDR source revision](https://github.com/unicode-org/cldr-json/tree/7d2b9cb11cec08f4d333ad73209deb3df0711c3b)

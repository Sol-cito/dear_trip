import 'dart:convert';

class DestinationCountry {
  const DestinationCountry(this.code, this.names, this.aliases);
  final String code;
  final Map<String, String> names;
  final List<String> aliases;

  String name(String language) => names[language] ?? names['en']!;
}

class DestinationCity {
  const DestinationCity(
    this.id,
    this.name,
    this.countryCode,
    this.region,
    this.latitude,
    this.longitude,
    this.aliases,
  );
  final int id;
  final String name;
  final String countryCode;
  final String region;
  final double latitude;
  final double longitude;
  final List<String> aliases;

  String matchingName(String query) {
    final input = query.trim().toLowerCase();
    if (input.isEmpty || name.toLowerCase().contains(input)) return name;
    return aliases.firstWhere(
      (alias) => alias.toLowerCase().contains(input),
      orElse: () => name,
    );
  }
}

class TripDestination {
  const TripDestination(
    this.country,
    this.countryName, {
    this.city,
    this.cityName,
  });
  final DestinationCountry country;
  final String countryName;
  final DestinationCity? city;
  final String? cityName;
  String get displayName => cityName ?? countryName;
  String get address =>
      cityName == null ? countryName : '$cityName · $countryName';
}

class DestinationCatalogue {
  DestinationCatalogue(this.countries, List<DestinationCity> cities) {
    for (final city in cities) {
      citiesByCountry.putIfAbsent(city.countryCode, () => []).add(city);
    }
  }

  factory DestinationCatalogue.parse(String source) {
    final data = jsonDecode(source) as Map<String, dynamic>;
    final countries =
        (data['countries'] as List).map((value) {
          final row = value as Map<String, dynamic>;
          return DestinationCountry(
            row['code'] as String,
            Map<String, String>.from(row['names'] as Map),
            List<String>.from(row['aliases'] as List),
          );
        }).toList();
    final cities =
        (data['cities'] as List).map((value) {
          final row = value as List;
          return DestinationCity(
            row[0] as int,
            row[1] as String,
            row[2] as String,
            row[3] as String,
            (row[4] as num).toDouble(),
            (row[5] as num).toDouble(),
            List<String>.from(row[6] as List),
          );
        }).toList();
    return DestinationCatalogue(countries, cities);
  }

  final List<DestinationCountry> countries;
  final Map<String, List<DestinationCity>> citiesByCountry = {};

  List<DestinationCountry> searchCountries(String query, String language) {
    final input = query.trim().toLowerCase();
    final matches =
        countries
            .where(
              (country) => country.aliases.any(
                (name) => name.toLowerCase().contains(input),
              ),
            )
            .toList();
    matches.sort((a, b) => a.name(language).compareTo(b.name(language)));
    return matches.take(8).toList();
  }

  List<DestinationCity> searchCities(String countryCode, String query) {
    final input = query.trim().toLowerCase();
    final cities = citiesByCountry[countryCode] ?? [];
    if (input.isEmpty) return cities.take(8).toList();
    final prefix = <DestinationCity>[];
    final contains = <DestinationCity>[];
    for (final city in cities) {
      if (city.aliases.any((name) => name.toLowerCase().startsWith(input))) {
        prefix.add(city);
      } else if (city.aliases.any(
        (name) => name.toLowerCase().contains(input),
      )) {
        contains.add(city);
      }
    }
    return [...prefix, ...contains].take(8).toList();
  }
}

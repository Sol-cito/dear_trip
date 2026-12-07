import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/destination_providers.dart';
import 'domain/destination_catalogue.dart';

class DestinationPicker extends ConsumerStatefulWidget {
  const DestinationPicker({
    required this.onChanged,
    this.initialValue,
    super.key,
  });
  final ValueChanged<TripDestination?> onChanged;
  final TripDestination? initialValue;

  @override
  ConsumerState<DestinationPicker> createState() => _DestinationPickerState();
}

class _DestinationPickerState extends ConsumerState<DestinationPicker> {
  late DestinationCountry? country = widget.initialValue?.country;
  late DestinationCity? city = widget.initialValue?.city;
  late String? countryName = widget.initialValue?.countryName;
  late String? cityName = widget.initialValue?.cityName;
  int cityRevision = 0;

  void _notify() => widget.onChanged(
    country == null
        ? null
        : TripDestination(
          country!,
          countryName!,
          city: city,
          cityName: cityName,
        ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final language = Localizations.localeOf(context).languageCode;
    return ref
        .watch(destinationCatalogueProvider)
        .when(
          loading: () => const LinearProgressIndicator(),
          error:
              (_, __) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.destinationLoadError),
                  TextButton(
                    onPressed:
                        () => ref.invalidate(destinationCatalogueProvider),
                    child: Text(l.retryDestinationSearch),
                  ),
                ],
              ),
          data:
              (catalogue) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _PlaceAutocomplete<DestinationCountry>(
                    key: const ValueKey('destination-country'),
                    label: l.countryLabel,
                    hint: l.countrySearchHint,
                    initialText: countryName ?? '',
                    display: (value) => value.name(language),
                    subtitle: (value) => value.code,
                    options:
                        (query) => catalogue.searchCountries(query, language),
                    onEdited: (_) {
                      setState(() {
                        country = null;
                        city = null;
                        countryName = null;
                        cityName = null;
                        cityRevision++;
                      });
                      _notify();
                    },
                    onSelected: (value, label) {
                      setState(() {
                        country = value;
                        countryName = label;
                        city = null;
                        cityName = null;
                        cityRevision++;
                      });
                      _notify();
                    },
                  ),
                  if (country != null) ...[
                    const SizedBox(height: 20),
                    _PlaceAutocomplete<DestinationCity>(
                      key: ValueKey('destination-city-$cityRevision'),
                      label: l.cityOptionalLabel,
                      hint: l.citySearchHint,
                      initialText: cityName ?? '',
                      display: (value) => value.name,
                      matchedDisplay:
                          (value, query) => value.matchingName(query),
                      subtitle:
                          (value) => [
                            value.region,
                            countryName!,
                          ].where((part) => part.isNotEmpty).join(' · '),
                      options:
                          (query) =>
                              catalogue.searchCities(country!.code, query),
                      onEdited: (query) {
                        city = null;
                        cityName = null;
                        if (query.isEmpty) {
                          _notify();
                        } else {
                          widget.onChanged(null);
                        }
                      },
                      onSelected: (value, label) {
                        city = value;
                        cityName = label;
                        _notify();
                      },
                      onClear: () {
                        setState(() {
                          city = null;
                          cityName = null;
                          cityRevision++;
                        });
                        _notify();
                      },
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l.cityOptionalHint,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: DearTripColors.muted,
                      ),
                    ),
                  ],
                ],
              ),
        );
  }
}

class _PlaceAutocomplete<T extends Object> extends StatefulWidget {
  const _PlaceAutocomplete({
    required this.label,
    required this.hint,
    required this.initialText,
    required this.display,
    required this.subtitle,
    required this.options,
    required this.onEdited,
    required this.onSelected,
    this.matchedDisplay,
    this.onClear,
    super.key,
  });
  final String label;
  final String hint;
  final String initialText;
  final String Function(T) display;
  final String Function(T, String)? matchedDisplay;
  final String Function(T) subtitle;
  final List<T> Function(String) options;
  final ValueChanged<String> onEdited;
  final void Function(T, String) onSelected;
  final VoidCallback? onClear;

  @override
  State<_PlaceAutocomplete<T>> createState() => _PlaceAutocompleteState<T>();
}

class _PlaceAutocompleteState<T extends Object>
    extends State<_PlaceAutocomplete<T>> {
  late final controller = TextEditingController(text: widget.initialText);
  final focus = FocusNode();
  String query = '';

  @override
  void dispose() {
    controller.dispose();
    focus.dispose();
    super.dispose();
  }

  String _display(T value) =>
      widget.matchedDisplay?.call(value, query) ?? widget.display(value);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder:
        (context, constraints) => RawAutocomplete<T>(
          textEditingController: controller,
          focusNode: focus,
          displayStringForOption: _display,
          optionsBuilder: (value) => widget.options(value.text),
          onSelected: (value) => widget.onSelected(value, _display(value)),
          fieldViewBuilder:
              (context, controller, focus, submit) => TextField(
                key: ValueKey(widget.label),
                controller: controller,
                focusNode: focus,
                textCapitalization: TextCapitalization.words,
                onSubmitted: (_) => submit(),
                onChanged: (value) {
                  query = value;
                  widget.onEdited(value);
                },
                decoration: InputDecoration(
                  labelText: widget.label,
                  hintText: widget.hint,
                  suffixIcon:
                      widget.onClear == null
                          ? null
                          : IconButton(
                            tooltip: AppLocalizations.of(context)!.clearCity,
                            icon: const Icon(Icons.close_rounded),
                            onPressed: widget.onClear,
                          ),
                ),
              ),
          optionsViewBuilder: (context, select, values) {
            final options = values.toList();
            return Align(
              alignment: AlignmentDirectional.topStart,
              child: Material(
                elevation: 4,
                color: DearTripColors.paper,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  width: constraints.maxWidth,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * .27,
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: options.length,
                      itemBuilder: (context, index) {
                        final value = options[index];
                        return ListTile(
                          selected:
                              AutocompleteHighlightedOption.of(context) ==
                              index,
                          title: Text(_display(value)),
                          subtitle: Text(widget.subtitle(value)),
                          onTap: () {
                            select(value);
                            focus.unfocus();
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            );
          },
        ),
  );
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/dear_trip_database.dart';
import '../../core/theme/dear_trip_theme.dart';
import '../../l10n/app_localizations.dart';
import 'memory_models.dart';
import 'memory_providers.dart';
import 'memory_repository.dart';
import 'memory_service.dart';
import 'record_step_views.dart';
import 'record_usage_sheet.dart';

enum RecordStep { movement, photos, confirm }

class RecordSelectionWizard extends ConsumerStatefulWidget {
  const RecordSelectionWizard({
    required this.trip,
    required this.onPrepared,
    required this.onExit,
    super.key,
  });
  final TripRecord trip;
  final VoidCallback onPrepared, onExit;
  @override
  ConsumerState<RecordSelectionWizard> createState() =>
      _RecordSelectionWizardState();
}

class _RecordSelectionWizardState extends ConsumerState<RecordSelectionWizard>
    with WidgetsBindingObserver {
  RecordStep _step = RecordStep.movement;
  GalleryAccess _access = GalleryAccess.none;
  bool _busy = false,
      _error = false,
      _requested = false,
      _permissionPrompt = false,
      _disclosureAccepted = false,
      _showingExplanation = false,
      _photoChoiceMade = false;
  int _done = 0, _total = 0;
  late final MemoryService _service;

  @override
  void initState() {
    super.initState();
    _service = ref.read(memoryServiceProvider);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _service.cancel(widget.trip.id);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _step == RecordStep.photos) {
      _checkAccess();
    }
    if (state == AppLifecycleState.paused && !_permissionPrompt) {
      _service.cancel(widget.trip.id);
    }
  }

  Future<void> _checkAccess() async {
    try {
      final access = await ref.read(galleryAdapterProvider).access();
      if (mounted) setState(() => _access = access);
    } catch (_) {
      /* A preview may not have a native gallery. */
    }
  }

  void _go(RecordStep step) {
    if (_step == RecordStep.photos && step != _step) {
      _service.cancel(widget.trip.id);
    }
    setState(() {
      _step = step;
      _error = false;
    });
    if (step == RecordStep.photos) _checkAccess();
  }

  void _back() {
    if (_step == RecordStep.movement) {
      _service.cancel(widget.trip.id);
      widget.onExit();
    } else {
      _go(RecordStep.values[_step.index - 1]);
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = false;
      _done = 0;
      _total = 0;
    });
    try {
      await action();
    } on MemoryScanCancelled {
      /* Leaving a step cancels unfinished selection. */
    } catch (_) {
      if (mounted) setState(() => _error = true);
    } finally {
      _permissionPrompt = false;
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pickPhotos() async {
    if (_busy || _showingExplanation) return;
    if (!_disclosureAccepted) {
      _showingExplanation = true;
      bool? allowed;
      try {
        allowed = await showRecordUsageSheet(
          context,
          trip: widget.trip,
          requestAccess: true,
        );
      } finally {
        _showingExplanation = false;
      }
      if (allowed != true || !mounted) return;
      _disclosureAccepted = true;
    }
    await _run(() async {
      _requested = true;
      _permissionPrompt = true;
      final access = await _service.scan(
        widget.trip.id,
        requestPermission: true,
        permissionResolved: () => _permissionPrompt = false,
        progress: (done, total) {
          if (mounted) {
            setState(() {
              _done = done;
              _total = total;
            });
          }
        },
      );
      if (mounted) {
        setState(() {
          _access = access;
          _photoChoiceMade = access.canRead;
        });
      }
    });
  }

  Future<void> _withoutPhotos(List<SavedMemory> memories) async {
    final l = AppLocalizations.of(context)!;
    if (memories.isNotEmpty) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder:
            (context) => AlertDialog(
              title: Text(l.memoriesTextOnly),
              content: Text(l.memoriesClearBody),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(l.back),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(l.memoriesTextOnly),
                ),
              ],
            ),
      );
      if (confirmed != true || !mounted) return;
    }
    await _run(() async {
      await _service.textOnly(widget.trip.id);
      if (mounted) {
        _photoChoiceMade = true;
        _go(RecordStep.confirm);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final draft = ref.watch(memoryDraftProvider(widget.trip.id));
    final movement = ref.watch(availableMovementProvider(widget.trip.id));
    final row = draft.valueOrNull;
    final count = movement.valueOrNull ?? 0;
    var invalid = false;
    List<SavedMemory> memories;
    try {
      memories = MemoryRepository.decode(row);
    } catch (_) {
      memories = [];
      invalid = true;
    }
    final includeMovement = count > 0 && (row?.includeMovement ?? true);
    final reviewedPhotos =
        _photoChoiceMade ||
        (row != null && row.access != GalleryAccess.none.name);
    final loading = draft.isLoading || movement.isLoading;
    final storageError = draft.hasError || movement.hasError;
    final blocked = _busy || loading || storageError;
    final String action;
    final VoidCallback onNext;
    switch (_step) {
      case RecordStep.movement:
        action = l.nextStep;
        onNext =
            () => _run(() async {
              await _service.setIncludeMovement(
                widget.trip.id,
                includeMovement,
              );
              if (mounted) _go(RecordStep.photos);
            });
      case RecordStep.photos:
        action =
            memories.isNotEmpty
                ? l.nextStep
                : reviewedPhotos
                ? l.recordsWithoutPhotosNext
                : l.recordsPickPhotos;
        onNext =
            memories.isNotEmpty
                ? () => _go(RecordStep.confirm)
                : reviewedPhotos
                ? () => _withoutPhotos(memories)
                : _pickPhotos;
      case RecordStep.confirm:
        action = l.recordsConfirm;
        onNext =
            () => _run(() async {
              await _service.prepare(widget.trip.id);
              if (mounted) widget.onPrepared();
            });
    }
    final reduceMotion =
        MediaQuery.of(context).disableAnimations ||
        MediaQuery.of(context).accessibleNavigation;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: _back),
          title: Text(widget.trip.destination),
          actions: [
            IconButton(
              tooltip: l.recordsUsage,
              onPressed:
                  () => showRecordUsageSheet(
                    context,
                    trip: widget.trip,
                    movementOnly: _step == RecordStep.movement,
                    partial: row?.partial ?? false,
                  ),
              icon: const Icon(Icons.info_outline_rounded),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Semantics(
                      label: l.tripStep(_step.index + 1),
                      child: ExcludeSemantics(
                        child: Row(
                          children: [
                            for (var i = 0; i < 3; i++)
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.only(
                                    end: i == 2 ? 0 : 6,
                                  ),
                                  child: Container(
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color:
                                          i <= _step.index
                                              ? DearTripColors.cobalt
                                              : DearTripColors.line,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration:
                          reduceMotion
                              ? Duration.zero
                              : const Duration(milliseconds: 180),
                      switchInCurve: Curves.easeOutCubic,
                      layoutBuilder:
                          (current, _) => current ?? const SizedBox.shrink(),
                      transitionBuilder:
                          (child, animation) => FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween(
                                begin: const Offset(.035, 0),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          ),
                      child: SingleChildScrollView(
                        key: ValueKey(_step),
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            switch (_step) {
                              RecordStep.movement => MovementRecordStep(
                                count: count,
                                include: includeMovement,
                                loading: loading,
                                enabled: !blocked && count > 0,
                                onChanged:
                                    (value) => _run(
                                      () => _service.setIncludeMovement(
                                        widget.trip.id,
                                        value,
                                      ),
                                    ),
                              ),
                              RecordStep.photos => PhotoRecordStep(
                                trip: widget.trip,
                                memories: memories,
                                access: _access,
                                denied:
                                    _requested && !_access.canRead && !_busy,
                                reviewed: reviewedPhotos,
                                partial: row?.partial ?? false,
                                busy: _busy,
                                done: _done,
                                total: _total,
                                onRescan: _pickPhotos,
                                onRemove:
                                    (id) => _run(
                                      () => _service.remove(widget.trip.id, id),
                                    ),
                                onCancel: () => _service.cancel(widget.trip.id),
                                onManage:
                                    () => _run(() async {
                                      await ref
                                          .read(galleryAdapterProvider)
                                          .manageAccess();
                                      await _checkAccess();
                                    }),
                                onDetails:
                                    () => showRecordUsageSheet(
                                      context,
                                      trip: widget.trip,
                                      partial: row?.partial ?? false,
                                    ),
                              ),
                              RecordStep.confirm => ConfirmRecordStep(
                                memories: memories,
                                movementCount: includeMovement ? count : 0,
                                includeMovement: includeMovement,
                                onMovement: () => _go(RecordStep.movement),
                                onPhotos: () => _go(RecordStep.photos),
                              ),
                            },
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_error || storageError || invalid) ...[
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          l.memoriesError,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    FilledButton(
                      key: const ValueKey('records-next'),
                      onPressed:
                          storageError && !_busy
                              ? () {
                                ref.invalidate(
                                  memoryDraftProvider(widget.trip.id),
                                );
                                ref.invalidate(
                                  availableMovementProvider(widget.trip.id),
                                );
                              }
                              : blocked ||
                                  (_step == RecordStep.confirm &&
                                      (row == null ||
                                          row.pendingToken != null ||
                                          invalid))
                              ? null
                              : onNext,
                      child: Text(storageError ? l.notificationRetry : action),
                    ),
                    if (_step == RecordStep.photos &&
                        (!reviewedPhotos || memories.isNotEmpty))
                      TextButton(
                        key: const ValueKey('records-skip-photos'),
                        onPressed:
                            blocked ? null : () => _withoutPhotos(memories),
                        child: Text(l.recordsWithoutPhotosNext),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

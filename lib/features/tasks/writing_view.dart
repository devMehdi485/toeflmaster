import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/rule_based_coach.dart';
import '../../services/analysis/analysis_requests.dart';
import '../../services/analysis/analysis_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'task_kit.dart';

/// Write an Email and Write for an Academic Discussion.
class WritingView extends ConsumerStatefulWidget {
  const WritingView({super.key, required this.content, required this.args});
  final WritingContent content;
  final TaskViewArgs args;

  @override
  ConsumerState<WritingView> createState() => _WritingViewState();
}

class _WritingViewState extends ConsumerState<WritingView> {
  WritingTask get _task => widget.content.task;
  late final _controller = TextEditingController(text: _loadDraft());
  Countdown? _countdown;
  Timer? _saveTimer;
  bool _saved = false;
  bool _analysing = false;
  bool _promptOpen = true;

  String get _draftKey => 'draft.${_task.id}';

  String _loadDraft() =>
      ref.read(sharedPreferencesProvider).getString(_draftKey) ?? '';

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
    if (!widget.args.guided) {
      _countdown = Countdown(
        _task.timeLimitSec,
        onDone: () => _submit(force: true),
      )..start();
    }
  }

  @override
  void dispose() {
    _countdown?.dispose();
    _saveTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged() {
    setState(() => _saved = false);
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 800), () async {
      await ref
          .read(sharedPreferencesProvider)
          .setString(_draftKey, _controller.text);
      if (mounted) setState(() => _saved = true);
    });
  }

  int get _words => TextAnalysis(_controller.text).wordCount;

  Future<void> _submit({bool force = false}) async {
    if (_analysing) return;
    final l = context.l10n;
    if (!force && _words < _task.minWords) {
      final go = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text(l.submitEmptyTitle),
          content: Text(l.submitEmptyBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(l.actionCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(l.actionSubmit),
            ),
          ],
        ),
      );
      if (go != true || !mounted) return;
    }
    _countdown?.stop();
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _analysing = true);
    // The analysis runs in the background: the answer is saved with the
    // job, so the draft can go.
    final request = AnalysisRequests.writing(
      _task,
      _controller.text,
      language: ref.read(coachServiceProvider).feedbackLanguage(),
    );
    final job = await ref
        .read(analysisServiceProvider.notifier)
        .submit(
          request,
          purpose: widget.args.purpose,
          groupId: widget.args.groupId,
        );
    _saveTimer?.cancel();
    await ref.read(sharedPreferencesProvider).remove(_draftKey);
    if (!mounted) return;
    widget.args.onDone(TaskOutcome.analysing(job.id));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final email = _task.type == TaskType.writeEmail;
    return TaskFrame(
      badge: widget.args.badge,
      onQuit: widget.args.onQuit,
      countdown: _countdown,
      bottom: BottomActions(
        children: [
          FilledButton.icon(
            onPressed: _controller.text.trim().isEmpty || _analysing
                ? null
                : _submit,
            icon: const Icon(Icons.auto_awesome, size: 20),
            label: Text(l.submitToCoach),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          TaskIntro(type: _task.type, instruction: _task.title),
          const SizedBox(height: Space.md),
          if (email) _emailPrompt(context) else _discussionPrompt(context),
          const SizedBox(height: Space.md),
          if (email && _task.emailTo != null) ...[
            _emailField(context, l.emailTo, _task.emailTo!),
            if (_task.emailSubject != null)
              _emailField(context, l.emailSubject, _task.emailSubject!),
            const SizedBox(height: Space.sm),
          ],
          TextField(
            controller: _controller,
            // The answer is written in English, whatever the interface.
            textDirection: TextDirection.ltr,
            minLines: 10,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            style: context.text.bodyLarge,
            decoration: InputDecoration(
              hintText: l.writeHere,
              labelText: l.yourAnswer,
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: Space.sm),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: Space.md,
            runSpacing: Space.xs,
            children: [
              Text(
                l.wordTarget(_words, _task.minWords),
                style: monoStyle(
                  context,
                  color: _words >= _task.minWords
                      ? context.brand.success
                      : context.colors.onSurfaceVariant,
                ),
              ),
              AnimatedOpacity(
                opacity: _saved ? 1 : 0,
                duration: Motion.stateChange,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.cloud_done_outlined,
                      size: 16,
                      color: context.colors.onSurfaceVariant,
                    ),
                    const SizedBox(width: Space.xs),
                    Text(l.draftSaved, style: context.text.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _emailField(BuildContext context, String label, String value) =>
      Padding(
        padding: const EdgeInsets.only(bottom: Space.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 64,
              child: Text(
                label,
                style: context.text.labelLarge?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                textDirection: TextDirection.ltr,
                style: context.text.bodyMedium,
              ),
            ),
          ],
        ),
      );

  Widget _emailPrompt(BuildContext context) {
    final l = context.l10n;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _task.scenario,
            textDirection: TextDirection.ltr,
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: Space.md),
          Text(l.inYourEmail, style: context.text.labelLarge),
          const SizedBox(height: Space.xs),
          for (final b in _task.bullets)
            Padding(
              padding: const EdgeInsets.only(top: Space.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: 6,
                      end: Space.sm,
                    ),
                    child: Icon(
                      Icons.circle,
                      size: 6,
                      color: context.brand.royal,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      b,
                      textDirection: TextDirection.ltr,
                      style: context.text.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _discussionPrompt(BuildContext context) {
    final l = context.l10n;
    final prof = _task.professor;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          _task.scenario,
          textDirection: TextDirection.ltr,
          style: context.text.bodyMedium,
        ),
        if (_task.bullets.isNotEmpty) ...[
          const SizedBox(height: Space.xs),
          for (final b in _task.bullets)
            Text(
              b,
              textDirection: TextDirection.ltr,
              style: context.text.bodySmall,
            ),
        ],
        const SizedBox(height: Space.md),
        if (prof != null)
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  onTap: () => setState(() => _promptOpen = !_promptOpen),
                  leading: CircleAvatar(
                    backgroundColor: context.brand.royalTint,
                    foregroundColor: context.brand.onRoyalTint,
                    child: const Icon(Icons.school_outlined, size: 20),
                  ),
                  title: Text(prof.author, style: context.text.titleMedium),
                  subtitle: Text(l.professorQuestion),
                  trailing: Icon(
                    _promptOpen ? Icons.expand_less : Icons.expand_more,
                  ),
                ),
                AnimatedSize(
                  duration: Motion.surfaceEnter,
                  curve: Motion.enterCurve,
                  child: _promptOpen
                      ? Padding(
                          padding: const EdgeInsets.fromLTRB(
                            Space.lg,
                            0,
                            Space.lg,
                            Space.lg,
                          ),
                          child: Text(
                            prof.text,
                            textDirection: TextDirection.ltr,
                            style: context.text.bodyMedium,
                          ),
                        )
                      : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          ),
        if (_task.studentPosts.isNotEmpty) ...[
          const SizedBox(height: Space.md),
          Text(l.classmates, style: context.text.labelLarge),
          const SizedBox(height: Space.sm),
          for (final p in _task.studentPosts)
            Padding(
              padding: const EdgeInsets.only(bottom: Space.sm),
              child: Container(
                padding: const EdgeInsets.all(Space.md),
                decoration: BoxDecoration(
                  color: context.colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(Radii.md),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.author, style: context.text.labelLarge),
                    const SizedBox(height: Space.xs),
                    Text(
                      p.text,
                      textDirection: TextDirection.ltr,
                      style: context.text.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ],
    );
  }
}

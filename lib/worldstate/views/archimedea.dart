import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navis/l10n/l10n.dart';
import 'package:navis_ui/navis_ui.dart';
import 'package:warframe_common/warframe_common.dart';
import 'package:worldstate_repository/worldstate_repository.dart';

class ArchimedeaPage extends StatelessWidget {
  const new({super.key, required this.archimedea});

  final Archimedea archimedea;

  @override
  Widget build(BuildContext context) {
    final reset = weeklyReset();
    final colorScheme = ColorScheme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.surfaceContainerHighest,
        title: Text(switch (archimedea.type) {
          ArchimedeaType.deep => context.l10n.deepArchimedeaTitle,
          ArchimedeaType.temporal => context.l10n.temporalArchimedeaTitle,
          ArchimedeaType.unknonw => 'Unknown',
        }),
        bottom: PreferredSize(
          preferredSize: const Size(double.infinity, 50),
          child: Card(
            elevation: 0,
            color: colorScheme.surfaceContainerHigh,
            child: ListTile(
              title: Text('${context.l10n.archimedeaResetTitle}:'),
              trailing: CountdownTimer(
                color: colorScheme.surfaceContainerHigh,
                tooltip: MaterialLocalizations.of(context).formatFullDate(reset),
                expiry: reset,
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          _ArchimedeaMissionsCategory(missions: archimedea.missions),
          _PersonalModifierCategory(personalModifiers: archimedea.personalModifiers),
        ],
      ),
    );
  }
}

class _ArchimedeaMissionsCategory extends StatelessWidget {
  const new({required this.missions});

  final List<ArchimedeaMission> missions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = TextTheme.of(context);

    return Column(
      children: [
        ...missions.mapIndexed(
          (i, m) => AppCard(
            margin: const EdgeInsets.all(6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        m.missionType,
                        style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text('Mission ${i + 1}'),
                    ],
                  ),
                ),
                const Divider(),
                ListTile(
                  title: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        _Tag(label: l10n.archimedeaDeviationTitle),
                        Gaps.gap4,
                        Text(m.deviation.title, style: textTheme.titleMedium),
                      ],
                    ),
                  ),
                  subtitle: Text(m.deviation.description),
                ),
                ...m.risks.map((rv) => _Risk(risk: rv)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PersonalModifierCategory extends StatelessWidget {
  const new({required this.personalModifiers});

  final List<PersonalModifiers> personalModifiers;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Text(
              context.l10n.archimedeaPersonalModifierTitle,
              style: TextTheme.of(context).titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const Divider(),
          ...personalModifiers.map((pm) => ListTile(title: Text(pm.title), subtitle: Text(pm.description))),
        ],
      ),
    );
  }
}

class _Risk extends StatelessWidget {
  const new({required this.risk});

  final ArchimedeaRisk risk;

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    final colorScheme = ColorScheme.of(context);

    if (risk.isElite) {
      return Padding(
        padding: const EdgeInsets.all(8),
        child: Material(
          color: colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(8),
          child: ListTile(
            title: Column(
              crossAxisAlignment: .start,
              spacing: 2,
              children: [
                Row(
                  spacing: 4,
                  children: [
                    _Tag(color: colorScheme.primaryContainer, label: 'Elite'),
                    _Tag(label: context.l10n.archimedeaRiskTitle),
                  ],
                ),
                Text(
                  risk.title,
                  style: textTheme.titleMedium,
                ),
              ],
            ),
            subtitle: Text(risk.description),
          ),
        ),
      );
    }

    return ListTile(
      title: Row(
        spacing: 4,
        children: [
          _Tag(label: context.l10n.archimedeaRiskTitle),
          Text(
            risk.title,
            style: textTheme.titleMedium,
          ),
        ],
      ),
      subtitle: Text(risk.description),
    );
  }
}

class _Tag extends StatelessWidget {
  const new({this.color, required this.label});

  final Color? color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? ColorScheme.of(context).secondaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(6),
      child: Text(
        label,
        style: TextTheme.of(context).labelMedium,
      ),
    );
  }
}

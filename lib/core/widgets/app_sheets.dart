import 'package:material_ui/material_ui.dart';
import '../design/app_radius.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

/// Feuille modale « Émeraude » : poignée de traction, coins généreux,
/// respect du clavier (viewInsets).
Future<T?> showAppSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    backgroundColor: Colors.transparent,
    builder: (context) => _SheetFrame(builder: builder),
  );
}

class _SheetFrame extends StatelessWidget {
  final WidgetBuilder builder;

  const _SheetFrame({required this.builder});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.sheet),
          ),
          border: Border(
            top: BorderSide(
              color: Theme.of(context).brightness == Brightness.dark
                  ? context.colors.borderMedium
                  : AppColors.ink,
              width: 1.5,
            ),
            left: BorderSide(
              color: Theme.of(context).brightness == Brightness.dark
                  ? context.colors.borderMedium
                  : AppColors.ink,
              width: 1.5,
            ),
            right: BorderSide(
              color: Theme.of(context).brightness == Brightness.dark
                  ? context.colors.borderMedium
                  : AppColors.ink,
              width: 1.5,
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: context.colors.textPrimary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                builder(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Élément sélectionnable dans une feuille (villes, séries…).
class SelectionItem<T> {
  final String id;
  final String label;
  final String? group;
  final T? value;

  const SelectionItem({
    required this.id,
    required this.label,
    this.group,
    this.value,
  });
}

/// Feuille de sélection avec recherche et groupes.
Future<SelectionItem<void>?> showAppSelectionSheet({
  required BuildContext context,
  required String title,
  required String searchHint,
  required List<SelectionItem<void>> items,
  SelectionItem<void>? initialSelection,
}) {
  return showAppSheet<SelectionItem<void>>(
    context: context,
    builder: (_) => _SelectionSheet(
      title: title,
      searchHint: searchHint,
      items: items,
      initialSelection: initialSelection,
    ),
  );
}

class _SelectionSheet extends StatefulWidget {
  final String title;
  final String searchHint;
  final List<SelectionItem<void>> items;
  final SelectionItem<void>? initialSelection;

  const _SelectionSheet({
    required this.title,
    required this.searchHint,
    required this.items,
    this.initialSelection,
  });

  @override
  State<_SelectionSheet> createState() => _SelectionSheetState();
}

class _SelectionSheetState extends State<_SelectionSheet> {
  final TextEditingController _search = TextEditingController();
  SelectionItem<void>? _selected;
  String get _query => _search.text.trim().toLowerCase();

  @override
  void initState() {
    super.initState();
    _selected = widget.initialSelection;
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.82,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.title, style: AppTextStyles.headlineSmall),
            const SizedBox(height: 12),
            TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: widget.searchHint,
                prefixIcon: const Icon(Icons.search_rounded, size: 20),
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _search.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close_rounded, size: 18),
                        tooltip: 'Effacer',
                      ),
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: _buildList(palette, (item) {
                setState(() => _selected = item);
                Navigator.of(context).pop(item);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(
    AppPalette palette,
    void Function(SelectionItem<void>) onSelect,
  ) {
    final filtered = _query.isEmpty
        ? widget.items
        : widget.items
              .where((item) => item.label.toLowerCase().contains(_query))
              .toList();

    if (filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 34,
              color: palette.textTertiary,
            ),
            const SizedBox(height: 10),
            Text(
              'Aucun résultat',
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      );
    }

    final grouped = <String, List<SelectionItem<void>>>{};
    for (final item in filtered) {
      grouped.putIfAbsent(item.group ?? '', () => []).add(item);
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: grouped.entries.length,
      itemBuilder: (context, groupIndex) {
        final entry = grouped.entries.elementAt(groupIndex);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (entry.key.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 14, 4, 6),
                child: Text(
                  entry.key.toUpperCase(),
                  style: AppTextStyles.eyebrow.copyWith(
                    color: palette.textTertiary,
                  ),
                ),
              ),
            ...entry.value.map(
              (item) => _OptionRow(
                label: item.label,
                selected: _selected?.id == item.id,
                onTap: () => onSelect(item),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _OptionRow extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _OptionRow({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.colors;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: selected ? palette.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: selected
              ? Border.all(color: palette.primaryDeep, width: 1.4)
              : Border.all(color: Colors.transparent, width: 1.4),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontSize: 14.5,
                  color: selected
                      ? palette.onPrimaryContainer
                      : palette.textPrimary,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            if (selected)
              Icon(Icons.check_rounded, size: 18, color: palette.primaryDeep),
          ],
        ),
      ),
    );
  }
}

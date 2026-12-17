import 'package:cashly/common/tag_list.dart' show getIconPath;
import 'package:cashly/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Valor devuelto por [showTagPicker] cuando el usuario elige la opción
/// "Todas las categorías" (solo visible con `showAllOption: true`).
const String kAllTagsOption = '\u0000__all__';

/// Abre un selector de tags en un bottom sheet con buscador y lista
/// desplazable. Devuelve el tag elegido, [kAllTagsOption] si se eligió
/// "todas", o `null` si se cerró sin elegir.
Future<String?> showTagPicker(
  BuildContext context, {
  required List<String> tags,
  String? selected,
  bool showAllOption = false,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
    builder: (_) => TagPickerSheet(
      tags: tags,
      selected: selected,
      showAllOption: showAllOption,
    ),
  );
}

class TagPickerSheet extends StatefulWidget {
  final List<String> tags;
  final String? selected;
  final bool showAllOption;

  const TagPickerSheet({
    required this.tags,
    this.selected,
    this.showAllOption = false,
    super.key,
  });

  @override
  State<TagPickerSheet> createState() => _TagPickerSheetState();
}

class _TagPickerSheetState extends State<TagPickerSheet> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Minúsculas y sin tildes, para que "educacion" encuentre "Educación".
  static String _normalize(String s) {
    const from = 'áàäâãéèëêíìïîóòöôõúùüûñç';
    const to = 'aaaaaeeeeiiiiooooouuuunc';
    final lower = s.toLowerCase();
    final buffer = StringBuffer();
    for (final ch in lower.split('')) {
      final i = from.indexOf(ch);
      buffer.write(i >= 0 ? to[i] : ch);
    }
    return buffer.toString();
  }

  List<String> get _filtered {
    if (_query.isEmpty) return widget.tags;
    final q = _normalize(_query);
    return widget.tags.where((t) => _normalize(t).contains(q)).toList();
  }

  String _iconFor(String tag) {
    try {
      return getIconPath(tag);
    } catch (_) {
      return 'assets/icons/miscellaneous.svg';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final media = MediaQuery.of(context);
    final filtered = _filtered;

    return Padding(
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: SizedBox(
        height: media.size.height * 0.75,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                children: [
                  Icon(Icons.category, color: scheme.primary),
                  const SizedBox(width: 12),
                  Text(
                    l10n.selectCategory,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.search,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                onChanged: (value) => setState(() => _query = value.trim()),
                onSubmitted: (_) {
                  if (filtered.length == 1) {
                    Navigator.pop(context, filtered.first);
                  }
                },
              ),
            ),
            Expanded(
              child: filtered.isEmpty && !widget.showAllOption
                  ? Center(
                      child: Icon(
                        Icons.search_off,
                        size: 48,
                        color: scheme.onSurfaceVariant,
                      ),
                    )
                  : ListView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: EdgeInsets.only(bottom: media.padding.bottom),
                      children: [
                        if (widget.showAllOption && _query.isEmpty) ...[
                          ListTile(
                            leading: Icon(
                              widget.selected == null
                                  ? Icons.check
                                  : Icons.label_outline,
                              color: widget.selected == null
                                  ? scheme.primary
                                  : null,
                            ),
                            title: Text(l10n.allCategories),
                            onTap: () =>
                                Navigator.pop(context, kAllTagsOption),
                          ),
                          const Divider(),
                        ],
                        ...filtered.map((tag) {
                          final isSelected = tag == widget.selected;
                          return ListTile(
                            selected: isSelected,
                            leading: SvgPicture.asset(
                              _iconFor(tag),
                              width: 24,
                              height: 24,
                              colorFilter: ColorFilter.mode(
                                isSelected
                                    ? scheme.primary
                                    : scheme.onSurfaceVariant,
                                BlendMode.srcIn,
                              ),
                            ),
                            title: Text(tag),
                            trailing: isSelected
                                ? Icon(Icons.check, color: scheme.primary)
                                : null,
                            onTap: () => Navigator.pop(context, tag),
                          );
                        }),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

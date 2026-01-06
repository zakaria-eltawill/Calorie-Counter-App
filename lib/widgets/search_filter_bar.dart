import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

/// Search and filter bar widget for food entries.
class SearchFilterBar extends StatefulWidget {
  final Function(String query) onSearchChanged;
  final Function(String? mealType) onFilterChanged;
  final List<String> availableMealTypes;

  const SearchFilterBar({
    super.key,
    required this.onSearchChanged,
    required this.onFilterChanged,
    required this.availableMealTypes,
  });

  @override
  State<SearchFilterBar> createState() => _SearchFilterBarState();
}

class _SearchFilterBarState extends State<SearchFilterBar> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedMealType;
  bool _isSearchFocused = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Color _getMealTypeColor(String mealType) {
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return Colors.orange.shade100;
      case 'lunch':
        return Colors.blue.shade100;
      case 'dinner':
        return Colors.purple.shade100;
      case 'snack':
        return Colors.green.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Color _getMealTypeTextColor(String mealType, bool isDark) {
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return Colors.orange.shade900;
      case 'lunch':
        return Colors.blue.shade900;
      case 'dinner':
        return Colors.purple.shade900;
      case 'snack':
        return Colors.green.shade900;
      default:
        return isDark ? Colors.white : Colors.black87;
    }
  }

  String _getLocalizedMealType(BuildContext context, String mealType) {
    final localizations = AppLocalizations.of(context)!;
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return localizations.breakfast;
      case 'lunch':
        return localizations.lunch;
      case 'dinner':
        return localizations.dinner;
      case 'snack':
        return localizations.snack;
      case 'other':
        return localizations.other;
      default:
        return mealType;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Enhanced search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: _isSearchFocused
                    ? [
                        BoxShadow(
                          color: colorScheme.primary.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: TextField(
                controller: _searchController,
                onTap: () {
                  setState(() {
                    _isSearchFocused = true;
                  });
                },
                onSubmitted: (_) {
                  setState(() {
                    _isSearchFocused = false;
                  });
                },
                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context)!.searchByNameOrDescription,
                  hintStyle: TextStyle(
                    color: colorScheme.onSurface.withOpacity(0.5),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: _isSearchFocused
                        ? colorScheme.primary
                        : colorScheme.onSurface.withOpacity(0.6),
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            Icons.clear,
                            color: colorScheme.onSurface.withOpacity(0.6),
                          ),
                          onPressed: () {
                            _searchController.clear();
                            widget.onSearchChanged('');
                            setState(() {
                              _isSearchFocused = false;
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: isDark
                      ? colorScheme.surfaceContainerHighest
                      : colorScheme.surfaceContainerHighest.withOpacity(0.5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: _isSearchFocused
                          ? colorScheme.primary
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: Colors.transparent,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: colorScheme.primary,
                      width: 2,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
                onChanged: (value) {
                  setState(() {});
                  widget.onSearchChanged(value);
                },
              ),
            ),
          ),
          // Enhanced filter chips
          if (widget.availableMealTypes.isNotEmpty)
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // "All" filter with enhanced design
                  _buildFilterChip(
                    context: context,
                    label: AppLocalizations.of(context)!.all,
                    isSelected: _selectedMealType == null,
                    onSelected: (selected) {
                      setState(() {
                        _selectedMealType = null;
                      });
                      widget.onFilterChanged(null);
                    },
                    colorScheme: colorScheme,
                    isDark: isDark,
                  ),
                  const SizedBox(width: 8),
                  // Meal type filters
                  ...widget.availableMealTypes.map((mealType) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _buildFilterChip(
                        context: context,
                        label: _getLocalizedMealType(context, mealType),
                        isSelected: _selectedMealType == mealType,
                        onSelected: (selected) {
                          setState(() {
                            _selectedMealType = selected ? mealType : null;
                          });
                          widget.onFilterChanged(selected ? mealType : null);
                        },
                        colorScheme: colorScheme,
                        isDark: isDark,
                        mealType: mealType,
                      ),
                    );
                  }),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required BuildContext context,
    required String label,
    required bool isSelected,
    required Function(bool) onSelected,
    required ColorScheme colorScheme,
    required bool isDark,
    String? mealType,
  }) {
    final chipColor = mealType != null && isSelected
        ? _getMealTypeColor(mealType)
        : isSelected
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest;
    final textColor = mealType != null && isSelected
        ? _getMealTypeTextColor(mealType, isDark)
        : isSelected
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSurface;

    return FilterChip(
      label: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          color: textColor,
        ),
      ),
      selected: isSelected,
      onSelected: onSelected,
      backgroundColor: chipColor,
      selectedColor: chipColor,
      checkmarkColor: textColor,
      side: BorderSide(
        color: isSelected
            ? colorScheme.primary
            : colorScheme.outline.withOpacity(0.3),
        width: isSelected ? 1.5 : 1,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      elevation: isSelected ? 2 : 0,
      pressElevation: 4,
    );
  }
}


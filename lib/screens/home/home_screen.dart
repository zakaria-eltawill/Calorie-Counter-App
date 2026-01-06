import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../assets/food_images.dart';
import '../../l10n/app_localizations.dart';
import '../../models/food_entry.dart';
import '../../services/export_import_service.dart';
import '../../state/auth_provider.dart';
import '../../state/food_entries_provider.dart';
import '../../state/preferences_provider.dart';
import '../../widgets/food_entry_card.dart';
import '../../widgets/search_filter_bar.dart';
import '../../widgets/section_title.dart';
import '../../widgets/total_summary_card.dart';
import '../../widgets/usda_autocomplete_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  String? _filterMealType;
  bool _isLoading = false;

  List<FoodEntry> _getFilteredEntries(List<FoodEntry> allEntries) {
    return allEntries.where((entry) {
      // Search filter
      final matchesSearch = _searchQuery.isEmpty ||
          entry.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          entry.description.toLowerCase().contains(_searchQuery.toLowerCase());

      // Meal type filter
      final matchesMealType =
          _filterMealType == null || entry.mealType == _filterMealType;

      return matchesSearch && matchesMealType;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final entriesProvider = context.watch<FoodEntriesProvider?>();
    final allEntries = entriesProvider?.entries ?? const <FoodEntry>[];
    final filteredEntries = _getFilteredEntries(allEntries);

    // Get unique meal types for filter chips
    final mealTypes = allEntries
        .map((e) => e.mealType)
        .where((type) => type.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 2,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary,
                    colorScheme.primary.withOpacity(0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_fire_department,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                AppLocalizations.of(context)!.appTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          // Menu with all options
          Consumer<PreferencesProvider>(
            builder: (context, prefs, _) {
              return PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                onSelected: (value) {
                  switch (value) {
                    case 'theme':
                      final newMode = prefs.themeMode == ThemeMode.dark
                          ? ThemeMode.light
                          : ThemeMode.dark;
                      prefs.setThemeMode(newMode);
                      break;
                    case 'export':
                      if (allEntries.isNotEmpty) {
                        _handleExport(context, allEntries);
                      }
                      break;
                    case 'import':
                      _handleImport(context);
                      break;
                    case 'language':
                      final newLocale = prefs.locale.languageCode == 'ar'
                          ? const Locale('en')
                          : const Locale('ar');
                      prefs.setLocale(newLocale);
                      break;
                    case 'logout':
                      context.read<AuthProvider>().signOut();
                      break;
                  }
                },
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem<String>(
                    value: 'theme',
                    child: Row(
                      children: [
                        Icon(
                          prefs.themeMode == ThemeMode.dark
                              ? Icons.light_mode
                              : Icons.dark_mode,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          prefs.themeMode == ThemeMode.dark
                              ? AppLocalizations.of(context)!.lightMode
                              : AppLocalizations.of(context)!.darkMode,
                        ),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'export',
                    enabled: allEntries.isNotEmpty,
                    child: Row(
                      children: [
                        const Icon(Icons.upload_file, size: 20),
                        const SizedBox(width: 12),
                        Text(AppLocalizations.of(context)!.exportEntries),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'import',
                    child: Row(
                      children: [
                        const Icon(Icons.download, size: 20),
                        const SizedBox(width: 12),
                        Text(AppLocalizations.of(context)!.importEntries),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'language',
                    child: Row(
                      children: [
                        const Icon(Icons.language, size: 20),
                        const SizedBox(width: 12),
                        Text(
                          prefs.locale.languageCode == 'ar' 
                              ? AppLocalizations.of(context)!.english 
                              : AppLocalizations.of(context)!.arabic,
                        ),
                      ],
                    ),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem<String>(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(
                          Icons.logout,
                          size: 20,
                          color: colorScheme.error,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          AppLocalizations.of(context)!.logout,
                          style: TextStyle(color: colorScheme.error),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and filter bar (show when user is logged in)
          if (entriesProvider != null)
            SearchFilterBar(
              onSearchChanged: (query) {
                setState(() {
                  _searchQuery = query;
                });
              },
              onFilterChanged: (mealType) {
                setState(() {
                  _filterMealType = mealType;
                });
              },
              availableMealTypes: mealTypes,
            ),
          // Total summary
          TotalSummaryCard(entries: allEntries),
          SectionTitle(AppLocalizations.of(context)!.foodEntries),
          // Entries list with lazy loading
          Expanded(
            child: entriesProvider == null
                ? Center(
                    child: Text(AppLocalizations.of(context)!.pleaseSignIn),
                  )
                : allEntries.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.restaurant_menu_outlined,
                              size: 64,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.3),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              AppLocalizations.of(context)!.noEntriesYet,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              AppLocalizations.of(context)!.tapToAddFirst,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withOpacity(0.6),
                                  ),
                            ),
                          ],
                        ),
                      )
                    : filteredEntries.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search_off,
                                  size: 64,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.3),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No matches found',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Try adjusting your search or filter',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withOpacity(0.6),
                                      ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            // Performance: lazy loading with ListView.builder
                            itemCount: filteredEntries.length,
                            itemBuilder: (context, index) {
                              final entry = filteredEntries[index];
                              return FoodEntryCard(
                                entry: entry,
                                onEdit: () => _showEditEntryDialog(
                                    context, entry, entriesProvider),
                                onDelete: () => _showDeleteConfirmation(
                                    context, entry, entriesProvider),
                              );
                            },
                          ),
          ),
        ],
      ),
      floatingActionButton: entriesProvider != null
          ? FloatingActionButton.extended(
              onPressed: _isLoading
                  ? null
                  : () => _showCreateEntryDialog(context, entriesProvider),
              backgroundColor: colorScheme.primary,
              foregroundColor: Colors.white,
              icon: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Icon(Icons.add, color: Colors.white),
              label: Text(
                AppLocalizations.of(context)!.addFood,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : null,
    );
  }

  Future<void> _showCreateEntryDialog(
    BuildContext context,
    FoodEntriesProvider? entriesProvider,
  ) async {
    if (entriesProvider == null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.pleaseSignIn),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    // Verify user is authenticated
    final authProvider = context.read<AuthProvider>();
    if (!authProvider.isAuthenticated) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.authenticationError),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final caloriesController = TextEditingController();
    final quantityController = TextEditingController(text: '1');
    String selectedMealType = 'Other';

    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                children: [
                  const Icon(Icons.add_circle_outline, color: Colors.blue),
                  const SizedBox(width: 8),
                  Text(AppLocalizations.of(context)!.newFoodEntry),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Name field with integrated USDA search
                    UsdaAutocompleteField(
                      controller: nameController,
                      labelText: '${AppLocalizations.of(context)!.name} *',
                      onFoodSelected: (foodDetails) {
                        if (foodDetails != null) {
                          setDialogState(() {
                            // Populate form fields with USDA data
                            if (foodDetails.brandOwner != null) {
                              descriptionController.text = 
                                  '${AppLocalizations.of(context)!.brand}: ${foodDetails.brandOwner}';
                            }
                            // Set calories - always populate if available (even if 0)
                            if (foodDetails.calories != null) {
                              caloriesController.text = 
                                  foodDetails.calories!.toStringAsFixed(0);
                            }
                            // Ensure quantity stays at default "1" (don't auto-fill)
                            quantityController.text = '1';
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: descriptionController,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.description,
                      ),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: caloriesController,
                      decoration: InputDecoration(
                        labelText: '${AppLocalizations.of(context)!.caloriesPerServing} *',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: quantityController,
                      decoration: InputDecoration(
                        labelText: '${AppLocalizations.of(context)!.quantityServings} *',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedMealType,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.mealType,
                      ),
                      items: [
                        DropdownMenuItem(value: 'Breakfast', child: Text(AppLocalizations.of(context)!.breakfast)),
                        DropdownMenuItem(value: 'Lunch', child: Text(AppLocalizations.of(context)!.lunch)),
                        DropdownMenuItem(value: 'Dinner', child: Text(AppLocalizations.of(context)!.dinner)),
                        DropdownMenuItem(value: 'Snack', child: Text(AppLocalizations.of(context)!.snack)),
                        DropdownMenuItem(value: 'Other', child: Text(AppLocalizations.of(context)!.other)),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedMealType = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(AppLocalizations.of(context)!.cancel),
                ),
                FilledButton.icon(
                  onPressed: () {
                    if (nameController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(AppLocalizations.of(context)!.pleaseEnterFoodName),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                    // Close dialog - the save happens after dialog closes
                    Navigator.of(context).pop(true);
                  },
                  icon: const Icon(Icons.add),
                  label: Text(AppLocalizations.of(context)!.addFood),
                ),
              ],
            );
          },
        );
      },
    );

    if (result == true) {
      final now = DateTime.now();
      final calories = double.tryParse(caloriesController.text) ?? 0;
      final quantity = double.tryParse(quantityController.text) ?? 1;

      if (nameController.text.trim().isEmpty) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.pleaseEnterFoodName),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      try {
        final foodName = nameController.text.trim();
        final imageUrl = FoodImages.getImageForFood(foodName) ?? '';
        await entriesProvider.addEntry(
          FoodEntry(
            id: now.microsecondsSinceEpoch.toString(),
            name: foodName,
            description: descriptionController.text.trim(),
            imageUrl: imageUrl,
            createdAt: now,
            updatedAt: now,
            calories: calories,
            quantity: quantity,
            unit: 'serving',
            mealType: selectedMealType,
            tags: const [],
          ),
        );
        
        // Don't pop here - the dialog is already closed when result is true
        // Just show the success message
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.white),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(AppLocalizations.of(context)!.foodEntryAddedSuccessfully),
                  ),
                ],
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              duration: const Duration(seconds: 3),
              action: SnackBarAction(
                label: AppLocalizations.of(context)!.addAnother,
                textColor: Colors.white,
                onPressed: () {
                  // Show dialog again for quick entry
                  if (context.mounted) {
                    _showCreateEntryDialog(context, entriesProvider);
                  }
                },
              ),
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.white),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('${AppLocalizations.of(context)!.failedToAddEntry}: $e'),
                  ),
                ],
              ),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 5),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      }
    }
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    FoodEntry entry,
    FoodEntriesProvider entriesProvider,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.orange),
              const SizedBox(width: 8),
              Text(AppLocalizations.of(context)!.deleteEntry),
            ],
          ),
          content: Text(
            AppLocalizations.of(context)!.areYouSureDelete(entry.name),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(AppLocalizations.of(context)!.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: Text(AppLocalizations.of(context)!.delete),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      try {
        await entriesProvider.deleteEntry(entry.id);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(AppLocalizations.of(context)!.entryDeletedSuccessfully),
                ],
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.white),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('${AppLocalizations.of(context)!.failedToDelete}: $e'),
                  ),
                ],
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      }
    }
  }

  Future<void> _showEditEntryDialog(
    BuildContext context,
    FoodEntry entry,
    FoodEntriesProvider entriesProvider,
  ) async {
    final nameController = TextEditingController(text: entry.name);
    final descriptionController = TextEditingController(text: entry.description);
    final caloriesController = TextEditingController(text: entry.calories.toString());
    final quantityController = TextEditingController(text: entry.quantity.toString());
    String selectedMealType = entry.mealType;
    bool isDialogLoading = false;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                children: [
                  const Icon(Icons.edit_outlined, color: Colors.blue),
                  const SizedBox(width: 8),
                  Text(AppLocalizations.of(context)!.editFoodEntry),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: '${AppLocalizations.of(context)!.name} *',
                      ),
                      enabled: !isDialogLoading,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: descriptionController,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.description,
                      ),
                      maxLines: 2,
                      enabled: !isDialogLoading,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: caloriesController,
                      decoration: InputDecoration(
                        labelText: '${AppLocalizations.of(context)!.caloriesPerServing} *',
                      ),
                      keyboardType: TextInputType.number,
                      enabled: !isDialogLoading,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: quantityController,
                      decoration: InputDecoration(
                        labelText: '${AppLocalizations.of(context)!.quantityServings} *',
                      ),
                      keyboardType: TextInputType.number,
                      enabled: !isDialogLoading,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedMealType,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.mealType,
                      ),
                      items: [
                        DropdownMenuItem(value: 'Breakfast', child: Text(AppLocalizations.of(context)!.breakfast)),
                        DropdownMenuItem(value: 'Lunch', child: Text(AppLocalizations.of(context)!.lunch)),
                        DropdownMenuItem(value: 'Dinner', child: Text(AppLocalizations.of(context)!.dinner)),
                        DropdownMenuItem(value: 'Snack', child: Text(AppLocalizations.of(context)!.snack)),
                        DropdownMenuItem(value: 'Other', child: Text(AppLocalizations.of(context)!.other)),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedMealType = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: isDialogLoading
                      ? null
                      : () => Navigator.of(context).pop(false),
                  child: Text(AppLocalizations.of(context)!.cancel),
                ),
                FilledButton.icon(
                  onPressed: isDialogLoading
                      ? null
                      : () async {
                          if (nameController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(AppLocalizations.of(context)!.pleaseEnterFoodName),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          setDialogState(() {
                            isDialogLoading = true;
                          });

                          try {
                            final calories =
                                double.tryParse(caloriesController.text) ?? entry.calories;
                            final quantity =
                                double.tryParse(quantityController.text) ?? entry.quantity;

                            final updatedName = nameController.text.trim();
                            final imageUrl = FoodImages.getImageForFood(updatedName) ?? '';
                            await entriesProvider.updateEntry(
                              entry.copyWith(
                                name: updatedName,
                                description: descriptionController.text.trim(),
                                imageUrl: imageUrl,
                                calories: calories,
                                quantity: quantity,
                                mealType: selectedMealType,
                                updatedAt: DateTime.now(),
                              ),
                            );

                            if (context.mounted) {
                              Navigator.of(context).pop(true);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: [
                                      const Icon(Icons.check_circle, color: Colors.white),
                                      const SizedBox(width: 8),
                                      Text(AppLocalizations.of(context)!.entryUpdatedSuccessfully),
                                    ],
                                  ),
                                  backgroundColor: Colors.green,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );
                            }
                          } catch (e) {
                            setDialogState(() {
                              isDialogLoading = false;
                            });
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: [
                                      const Icon(Icons.error_outline, color: Colors.white),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text('Failed to update: $e'),
                                      ),
                                    ],
                                  ),
                                  backgroundColor: Colors.red,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );
                            }
                          }
                        },
                  icon: isDialogLoading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Icon(Icons.save),
                  label: Text(isDialogLoading 
                      ? AppLocalizations.of(context)!.saving 
                      : AppLocalizations.of(context)!.save),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _handleExport(
    BuildContext context,
    List<FoodEntry> entries,
  ) async {
    try {
      await ExportImportService.exportEntries(entries);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Entries exported successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Export failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _handleImport(BuildContext context) async {
    final entriesProvider = context.read<FoodEntriesProvider?>();
    if (entriesProvider == null) return;

    try {
      final importedEntries = await ExportImportService.importEntries();

      if (importedEntries.isEmpty) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No entries found in file'),
            ),
          );
        }
        return;
      }

      // Show confirmation dialog
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(AppLocalizations.of(context)!.importEntries),
            content: Text(
              AppLocalizations.of(context)!.importEntriesQuestion(importedEntries.length),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(AppLocalizations.of(context)!.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(AppLocalizations.of(context)!.import),
              ),
            ],
          );
        },
      );

      if (confirmed == true) {
        // Add imported entries (with new IDs to avoid conflicts)
        for (final entry in importedEntries) {
          final now = DateTime.now();
          await entriesProvider.addEntry(
            entry.copyWith(
              id: '${entry.id}_imported_${now.microsecondsSinceEpoch}',
              createdAt: now,
              updatedAt: now,
            ),
          );
        }

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Successfully imported ${importedEntries.length} entries!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Import failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}

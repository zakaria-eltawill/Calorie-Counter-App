import 'package:flutter/material.dart';
import '../services/usda_api_service.dart';

/// Text field with manual search button for USDA database
class UsdaAutocompleteField extends StatefulWidget {
  final TextEditingController controller;
  final String labelText;
  final Function(UsdaFoodDetails?)? onFoodSelected;

  const UsdaAutocompleteField({
    super.key,
    required this.controller,
    required this.labelText,
    this.onFoodSelected,
  });

  @override
  State<UsdaAutocompleteField> createState() => _UsdaAutocompleteFieldState();
}

class _UsdaAutocompleteFieldState extends State<UsdaAutocompleteField> {
  List<UsdaFoodItem> _searchResults = [];
  bool _isSearching = false;
  bool _showResults = false;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  Future<void> _performSearch() async {
    final query = widget.controller.text.trim();
    
    if (query.isEmpty || query.length < 2) {
      if (mounted) {
        setState(() {
          _searchResults = [];
          _showResults = false;
        });
      }
      _removeOverlay();
      return;
    }

    if (mounted) {
      setState(() {
        _isSearching = true;
      });
    }

    try {
      final results = await UsdaApiService.searchFoods(query);
      if (mounted) {
        setState(() {
          _searchResults = results;
          _isSearching = false;
          _showResults = results.isNotEmpty;
        });
        _showOverlay();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSearching = false;
          _searchResults = [];
          _showResults = false;
        });
        _removeOverlay();
      }
    }
  }

  void _showOverlay() {
    _removeOverlay();
    
    if (!_showResults || _searchResults.isEmpty || !mounted) {
      return;
    }

    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null || !renderBox.attached) return;
    
    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 5),
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(12),
            color: Theme.of(context).colorScheme.surface,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 300),
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: _searchResults.length > 5 ? 5 : _searchResults.length,
                itemBuilder: (context, index) {
                  final food = _searchResults[index];
                  return InkWell(
                    onTap: () => _selectFood(food),
                    child: ListTile(
                      dense: true,
                      leading: const Icon(Icons.restaurant, size: 20),
                      title: Text(
                        food.description,
                        style: const TextStyle(fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: food.calories != null
                          ? Text(
                              '${food.calories!.toStringAsFixed(0)} kcal',
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  Future<void> _selectFood(UsdaFoodItem foodItem) async {
    _removeOverlay();
    
    // Clear search results immediately
    if (mounted) {
      setState(() {
        _searchResults = [];
        _showResults = false;
      });
    }
    
    // Get detailed information
    try {
      final details = await UsdaApiService.getFoodDetails(foodItem.fdcId);
      if (mounted) {
        // Update controller with selected food name
        widget.controller.text = details?.description ?? foodItem.description;
        
        // Use details calories if available, otherwise use search result calories
        // Prioritize details calories, but fall back to search result if details don't have calories
        double? finalCalories = details?.calories;
        if (finalCalories == null || finalCalories == 0) {
          finalCalories = foodItem.calories;
        }
        
        final finalDetails = details != null
            ? UsdaFoodDetails(
                fdcId: details.fdcId,
                description: details.description,
                brandOwner: details.brandOwner ?? foodItem.brandOwner,
                dataType: details.dataType,
                calories: finalCalories,
                servingSize: details.servingSize,
                servingSizeUnit: details.servingSizeUnit,
              )
            : UsdaFoodDetails(
                fdcId: foodItem.fdcId,
                description: foodItem.description,
                brandOwner: foodItem.brandOwner,
                dataType: foodItem.dataType,
                calories: foodItem.calories,
              );
        
        // Callback to populate other fields
        widget.onFoodSelected?.call(finalDetails);
      }
    } catch (e) {
      // If details fail, use search result
      if (mounted) {
        widget.controller.text = foodItem.description;
        
        // Create a UsdaFoodDetails from the item
        final details = UsdaFoodDetails(
          fdcId: foodItem.fdcId,
          description: foodItem.description,
          brandOwner: foodItem.brandOwner,
          dataType: foodItem.dataType,
          calories: foodItem.calories,
        );
        widget.onFoodSelected?.call(details);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: Focus(
        onFocusChange: (hasFocus) {
          if (!hasFocus) {
            // Close overlay when field loses focus (after a short delay to allow tap)
            Future.delayed(const Duration(milliseconds: 200), () {
              if (mounted) {
                _removeOverlay();
              }
            });
          }
        },
        child: TextField(
          controller: widget.controller,
          decoration: InputDecoration(
            labelText: widget.labelText,
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Search button
                if (_isSearching)
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                else
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: _performSearch,
                    tooltip: 'Search USDA database',
                  ),
                // Clear button
                if (widget.controller.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      widget.controller.clear();
                      _removeOverlay();
                      if (mounted) {
                        setState(() {
                          _searchResults = [];
                          _showResults = false;
                        });
                      }
                    },
                    tooltip: 'Clear',
                  ),
              ],
            ),
          ),
          autofocus: true,
          onSubmitted: (_) => _performSearch(), // Allow Enter key to search
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:homekey/models/listing.dart';
import 'package:homekey/providers/listing_provider.dart';
import 'package:homekey/theme.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  PropertyType? _selectedPropertyType;
  CapacityType? _selectedCapacity;
  bool? _showOnlyAvailable;
  double _maxPrice = 1500;

  @override
  void initState() {
    super.initState();
    final provider = context.read<ListingProvider>();
    _selectedPropertyType = provider.selectedPropertyType;
    _selectedCapacity = provider.selectedCapacity;
    _showOnlyAvailable = provider.showOnlyAvailable;
    _maxPrice = provider.maxPrice ?? 1500;
  }

  void _applyFilters() {
    final provider = context.read<ListingProvider>();
    provider.setPropertyTypeFilter(_selectedPropertyType);
    provider.setCapacityFilter(_selectedCapacity);
    provider.setMaxPriceFilter(_maxPrice);
    provider.setAvailabilityFilter(_showOnlyAvailable);
    Navigator.pop(context);
  }

  void _clearFilters() {
    setState(() {
      _selectedPropertyType = null;
      _selectedCapacity = null;
      _showOnlyAvailable = true;
      _maxPrice = 1500;
    });
    context.read<ListingProvider>().clearFilters();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppSpacing.paddingXl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Filtres', style: context.textStyles.headlineSmall),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Type de logement', style: context.textStyles.titleMedium),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    ChoiceChip(
                      label: const Text('Tous'),
                      selected: _selectedPropertyType == null,
                      onSelected: (selected) => setState(() => _selectedPropertyType = null),
                      selectedColor: Theme.of(context).colorScheme.primaryContainer,
                      labelStyle: TextStyle(color: _selectedPropertyType == null ? Theme.of(context).colorScheme.onPrimaryContainer : Theme.of(context).colorScheme.onSurface),
                    ),
                    ChoiceChip(
                      label: const Text('Maison'),
                      selected: _selectedPropertyType == PropertyType.house,
                      onSelected: (selected) => setState(() => _selectedPropertyType = selected ? PropertyType.house : null),
                      selectedColor: Theme.of(context).colorScheme.primaryContainer,
                      labelStyle: TextStyle(color: _selectedPropertyType == PropertyType.house ? Theme.of(context).colorScheme.onPrimaryContainer : Theme.of(context).colorScheme.onSurface),
                    ),
                    ChoiceChip(
                      label: const Text('Chambre'),
                      selected: _selectedPropertyType == PropertyType.room,
                      onSelected: (selected) => setState(() => _selectedPropertyType = selected ? PropertyType.room : null),
                      selectedColor: Theme.of(context).colorScheme.primaryContainer,
                      labelStyle: TextStyle(color: _selectedPropertyType == PropertyType.room ? Theme.of(context).colorScheme.onPrimaryContainer : Theme.of(context).colorScheme.onSurface),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Capacité', style: context.textStyles.titleMedium),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    ChoiceChip(
                      label: const Text('Tous'),
                      selected: _selectedCapacity == null,
                      onSelected: (selected) => setState(() => _selectedCapacity = null),
                      selectedColor: Theme.of(context).colorScheme.primaryContainer,
                      labelStyle: TextStyle(color: _selectedCapacity == null ? Theme.of(context).colorScheme.onPrimaryContainer : Theme.of(context).colorScheme.onSurface),
                    ),
                    ChoiceChip(
                      label: const Text('Individuel'),
                      selected: _selectedCapacity == CapacityType.individual,
                      onSelected: (selected) => setState(() => _selectedCapacity = selected ? CapacityType.individual : null),
                      selectedColor: Theme.of(context).colorScheme.primaryContainer,
                      labelStyle: TextStyle(color: _selectedCapacity == CapacityType.individual ? Theme.of(context).colorScheme.onPrimaryContainer : Theme.of(context).colorScheme.onSurface),
                    ),
                    ChoiceChip(
                      label: const Text('Partagé'),
                      selected: _selectedCapacity == CapacityType.shared,
                      onSelected: (selected) => setState(() => _selectedCapacity = selected ? CapacityType.shared : null),
                      selectedColor: Theme.of(context).colorScheme.primaryContainer,
                      labelStyle: TextStyle(color: _selectedCapacity == CapacityType.shared ? Theme.of(context).colorScheme.onPrimaryContainer : Theme.of(context).colorScheme.onSurface),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Prix maximum', style: context.textStyles.titleMedium),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: Slider(
                        value: _maxPrice,
                        min: 200,
                        max: 2000,
                        divisions: 36,
                        label: '${_maxPrice.toInt()} €',
                        onChanged: (value) => setState(() => _maxPrice = value),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Text('${_maxPrice.toInt()} €', style: context.textStyles.titleMedium?.copyWith(color: Theme.of(context).colorScheme.primary)),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                SwitchListTile(
                  title: Text('Afficher uniquement les disponibles', style: context.textStyles.bodyLarge),
                  value: _showOnlyAvailable ?? true,
                  onChanged: (value) => setState(() => _showOnlyAvailable = value),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _clearFilters,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.primary,
                          side: BorderSide(color: Theme.of(context).colorScheme.primary),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                        ),
                        child: const Text('Réinitialiser'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: FilledButton(
                        onPressed: _applyFilters,
                        style: FilledButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: Theme.of(context).colorScheme.onPrimary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                        ),
                        child: const Text('Appliquer'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

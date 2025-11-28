import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:homekey/models/listing.dart';
import 'package:homekey/providers/auth_providers.dart';
import 'package:homekey/providers/listing_provider.dart';
import 'package:homekey/theme.dart';

class CreateListingPage extends StatefulWidget {
  const CreateListingPage({super.key});

  @override
  State<CreateListingPage> createState() => _CreateListingPageState();
}

class _CreateListingPageState extends State<CreateListingPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _locationController = TextEditingController();
  final _addressController = TextEditingController();
  final _imageUrlController = TextEditingController();

  PropertyType _propertyType = PropertyType.room;
  CapacityType _capacity = CapacityType.individual;
  final List<String> _selectedAmenities = [];

  final List<String> _availableAmenities = [
    'WiFi',
    'Meublé',
    'Cuisine équipée',
    'Salle de bain privée',
    'Balcon',
    'Jardin',
    'Parking',
    'Buanderie',
    'Ascenseur',
    'Climatisation',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _locationController.dispose();
    _addressController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  Future<void> _createListing() async {
    if (_formKey.currentState!.validate()) {
      final currentUser = context.read<AuthProvider>().currentUser;
      if (currentUser == null) return;

      final newListing = Listing(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        propertyType: _propertyType,
        capacity: _capacity,
        price: double.parse(_priceController.text.trim()),
        location: _locationController.text.trim(),
        address: _addressController.text.trim(),
        images: _imageUrlController.text.trim().isNotEmpty
            ? [_imageUrlController.text.trim()]
            : ['https://images.unsplash.com/photo-1560448204-e02f11c3d0e2'],
        isAvailable: true,
        ownerId: currentUser.id,
        amenities: _selectedAmenities,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final success =
          await context.read<ListingProvider>().createListing(newListing);

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Annonce créée avec succès')),
          );
          context.pop();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Erreur lors de la création de l\'annonce')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer une annonce'),
        leading: IconButton(
            icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.paddingXl,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Informations générales',
                    style: context.textStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'Titre de l\'annonce',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md)),
                  ),
                  validator: (value) => value?.isEmpty ?? true
                      ? 'Veuillez entrer un titre'
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md)),
                  ),
                  validator: (value) => value?.isEmpty ?? true
                      ? 'Veuillez entrer une description'
                      : null,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Type et capacité', style: context.textStyles.titleLarge),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Text('Maison'),
                        selected: _propertyType == PropertyType.house,
                        onSelected: (selected) {
                          if (selected)
                            setState(() => _propertyType = PropertyType.house);
                        },
                        selectedColor:
                            Theme.of(context).colorScheme.primaryContainer,
                        labelStyle: TextStyle(
                            color: _propertyType == PropertyType.house
                                ? Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurface),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: ChoiceChip(
                        label: const Text('Chambre'),
                        selected: _propertyType == PropertyType.room,
                        onSelected: (selected) {
                          if (selected)
                            setState(() => _propertyType = PropertyType.room);
                        },
                        selectedColor:
                            Theme.of(context).colorScheme.primaryContainer,
                        labelStyle: TextStyle(
                            color: _propertyType == PropertyType.room
                                ? Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurface),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Text('Individuel'),
                        selected: _capacity == CapacityType.individual,
                        onSelected: (selected) {
                          if (selected)
                            setState(() => _capacity = CapacityType.individual);
                        },
                        selectedColor:
                            Theme.of(context).colorScheme.primaryContainer,
                        labelStyle: TextStyle(
                            color: _capacity == CapacityType.individual
                                ? Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurface),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: ChoiceChip(
                        label: const Text('Partagé'),
                        selected: _capacity == CapacityType.shared,
                        onSelected: (selected) {
                          if (selected)
                            setState(() => _capacity = CapacityType.shared);
                        },
                        selectedColor:
                            Theme.of(context).colorScheme.primaryContainer,
                        labelStyle: TextStyle(
                            color: _capacity == CapacityType.shared
                                ? Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurface),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Localisation', style: context.textStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _locationController,
                  decoration: InputDecoration(
                    labelText: 'Quartier',
                    prefixIcon: const Icon(Icons.location_city),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md)),
                  ),
                  validator: (value) => value?.isEmpty ?? true
                      ? 'Veuillez entrer un quartier'
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _addressController,
                  decoration: InputDecoration(
                    labelText: 'Adresse complète',
                    prefixIcon: const Icon(Icons.location_on),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md)),
                  ),
                  validator: (value) => value?.isEmpty ?? true
                      ? 'Veuillez entrer une adresse'
                      : null,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Prix', style: context.textStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Prix mensuel (€)',
                    prefixIcon: const Icon(Icons.euro),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md)),
                  ),
                  validator: (value) {
                    if (value?.isEmpty ?? true)
                      return 'Veuillez entrer un prix';
                    if (double.tryParse(value!) == null) return 'Prix invalide';
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Équipements', style: context.textStyles.titleLarge),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: _availableAmenities.map((amenity) {
                    final isSelected = _selectedAmenities.contains(amenity);
                    return FilterChip(
                      label: Text(amenity),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedAmenities.add(amenity);
                          } else {
                            _selectedAmenities.remove(amenity);
                          }
                        });
                      },
                      selectedColor:
                          Theme.of(context).colorScheme.primaryContainer,
                      labelStyle: TextStyle(
                          color: isSelected
                              ? Theme.of(context).colorScheme.onPrimaryContainer
                              : Theme.of(context).colorScheme.onSurface),
                    );
                  }).toList(),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Image (optionnel)', style: context.textStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _imageUrlController,
                  decoration: InputDecoration(
                    labelText: 'URL de l\'image',
                    prefixIcon: const Icon(Icons.image),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md)),
                    hintText: 'https://...',
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: _createListing,
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.md)),
                    ),
                    child: Text('Créer l\'annonce',
                        style: context.textStyles.titleMedium),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

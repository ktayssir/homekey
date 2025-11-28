import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:homekey/models/listing.dart';
import 'package:homekey/providers/listing_provider.dart';
import 'package:homekey/theme.dart';

class ListingDetailPage extends StatelessWidget {
  final String listingId;

  const ListingDetailPage({super.key, required this.listingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Listing?>(
        future: context.read<ListingProvider>().getListingById(listingId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final listing = snapshot.data;
          if (listing == null) {
            return const Center(child: Text('Annonce non trouvée'));
          }

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: listing.images.isNotEmpty
                    ? Image.network(listing.images[0], fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Container(color: Theme.of(context).colorScheme.surfaceContainerHighest, child: Icon(Icons.home, size: 80, color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.5))))
                    : Container(color: Theme.of(context).colorScheme.surfaceContainerHighest, child: Icon(Icons.home, size: 80, color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.5))),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: AppSpacing.paddingXl,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(listing.title, style: context.textStyles.headlineMedium),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                            decoration: BoxDecoration(
                              color: listing.isAvailable ? Theme.of(context).colorScheme.secondaryContainer : Theme.of(context).colorScheme.errorContainer,
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                            child: Text(
                              listing.isAvailable ? 'Disponible' : 'Loué',
                              style: context.textStyles.labelMedium?.copyWith(color: listing.isAvailable ? Theme.of(context).colorScheme.onSecondaryContainer : Theme.of(context).colorScheme.onErrorContainer, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Icon(Icons.location_on, color: Theme.of(context).colorScheme.primary, size: 20),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: Text(listing.address, style: context.textStyles.bodyLarge?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text('${listing.price.toStringAsFixed(0)} € / mois', style: context.textStyles.headlineSmall?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w700)),
                      const SizedBox(height: AppSpacing.xl),
                      Container(
                        padding: AppSpacing.paddingMd,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Icon(listing.propertyType == PropertyType.house ? Icons.home : Icons.bedroom_parent, color: Theme.of(context).colorScheme.primary),
                                  const SizedBox(height: AppSpacing.sm),
                                  Text(listing.propertyType == PropertyType.house ? 'Maison' : 'Chambre', style: context.textStyles.bodyMedium),
                                ],
                              ),
                            ),
                            Container(width: 1, height: 50, color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3)),
                            Expanded(
                              child: Column(
                                children: [
                                  Icon(listing.capacity == CapacityType.individual ? Icons.person : Icons.people, color: Theme.of(context).colorScheme.primary),
                                  const SizedBox(height: AppSpacing.sm),
                                  Text(listing.capacity == CapacityType.individual ? 'Individuel' : 'Partagé', style: context.textStyles.bodyMedium),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text('Description', style: context.textStyles.titleLarge),
                      const SizedBox(height: AppSpacing.md),
                      Text(listing.description, style: context.textStyles.bodyLarge?.copyWith(height: 1.6)),
                      const SizedBox(height: AppSpacing.xl),
                      Text('Équipements', style: context.textStyles.titleLarge),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: listing.amenities.map((amenity) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Text(amenity, style: context.textStyles.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onPrimaryContainer)),
                        )).toList(),
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      Text('Informations de contact', style: context.textStyles.titleLarge),
                      const SizedBox(height: AppSpacing.md),
                      Container(
                        padding: AppSpacing.paddingMd,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.person, color: Theme.of(context).colorScheme.primary),
                                const SizedBox(width: AppSpacing.md),
                                Text('Propriétaire', style: context.textStyles.bodyMedium),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Row(
                              children: [
                                Icon(Icons.phone, color: Theme.of(context).colorScheme.primary),
                                const SizedBox(width: AppSpacing.md),
                                Text('Contactez le propriétaire', style: context.textStyles.bodyMedium),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Row(
                              children: [
                                Icon(Icons.email, color: Theme.of(context).colorScheme.primary),
                                const SizedBox(width: AppSpacing.md),
                                Text('Envoyez un message', style: context.textStyles.bodyMedium),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

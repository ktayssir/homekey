import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:homekey/models/listing.dart';

class ListingService {
  static const String _listingsKey = 'listings';

  Future<void> _initSampleData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existingData = prefs.getString(_listingsKey);
      
      if (existingData == null) {
        final sampleListings = [
          Listing(
            id: '1',
            title: 'Studio moderne proche université',
            description: 'Charmant studio meublé à 5 minutes de l\'université principale. Parfait pour un étudiant sérieux.',
            propertyType: PropertyType.room,
            capacity: CapacityType.individual,
            price: 350.0,
            location: 'Centre-ville',
            address: '12 Rue des Étudiants',
            images: ['https://images.unsplash.com/photo-1522708323590-d24dbb6b0267'],
            isAvailable: true,
            ownerId: 'owner1',
            amenities: ['WiFi', 'Meublé', 'Cuisine équipée'],
            createdAt: DateTime.now().subtract(const Duration(days: 10)),
            updatedAt: DateTime.now().subtract(const Duration(days: 10)),
          ),
          Listing(
            id: '2',
            title: 'Chambre double dans maison partagée',
            description: 'Grande chambre pour deux étudiants dans une maison conviviale. Jardin et parking disponibles.',
            propertyType: PropertyType.room,
            capacity: CapacityType.shared,
            price: 250.0,
            location: 'Quartier Est',
            address: '45 Avenue de la République',
            images: ['https://images.unsplash.com/photo-1554995207-c18c203602cb'],
            isAvailable: true,
            ownerId: 'owner2',
            amenities: ['WiFi', 'Jardin', 'Parking', 'Buanderie'],
            createdAt: DateTime.now().subtract(const Duration(days: 5)),
            updatedAt: DateTime.now().subtract(const Duration(days: 5)),
          ),
          Listing(
            id: '3',
            title: 'Appartement T2 lumineux',
            description: 'Bel appartement de 45m² avec balcon. Idéal pour une colocation de 2 étudiants.',
            propertyType: PropertyType.house,
            capacity: CapacityType.shared,
            price: 600.0,
            location: 'Quartier Nord',
            address: '78 Boulevard des Sciences',
            images: ['https://images.unsplash.com/photo-1502672260266-1c1ef2d93688'],
            isAvailable: true,
            ownerId: 'owner1',
            amenities: ['WiFi', 'Balcon', 'Meublé', 'Ascenseur'],
            createdAt: DateTime.now().subtract(const Duration(days: 3)),
            updatedAt: DateTime.now().subtract(const Duration(days: 3)),
          ),
          Listing(
            id: '4',
            title: 'Chambre confortable avec salle de bain privée',
            description: 'Chambre spacieuse avec salle de bain privée dans résidence calme.',
            propertyType: PropertyType.room,
            capacity: CapacityType.individual,
            price: 420.0,
            location: 'Quartier Sud',
            address: '23 Rue du Campus',
            images: ['https://images.unsplash.com/photo-1540518614846-7eded433c457'],
            isAvailable: false,
            ownerId: 'owner3',
            amenities: ['WiFi', 'Salle de bain privée', 'Meublé'],
            createdAt: DateTime.now().subtract(const Duration(days: 15)),
            updatedAt: DateTime.now().subtract(const Duration(days: 1)),
          ),
          Listing(
            id: '5',
            title: 'Maison entière pour 3 étudiants',
            description: 'Maison complète avec 3 chambres, jardin et garage. Parfait pour une colocation.',
            propertyType: PropertyType.house,
            capacity: CapacityType.shared,
            price: 900.0,
            location: 'Périphérie Ouest',
            address: '156 Chemin des Oliviers',
            images: ['https://images.unsplash.com/photo-1564013799919-ab600027ffc6'],
            isAvailable: true,
            ownerId: 'owner2',
            amenities: ['WiFi', 'Jardin', 'Garage', 'Buanderie', 'Cuisine équipée'],
            createdAt: DateTime.now().subtract(const Duration(days: 7)),
            updatedAt: DateTime.now().subtract(const Duration(days: 7)),
          ),
        ];

        final listingsJson = sampleListings.map((l) => l.toJson()).toList();
        await prefs.setString(_listingsKey, json.encode(listingsJson));
      }
    } catch (e) {
      debugPrint('Error initializing sample data: $e');
    }
  }

  Future<List<Listing>> getAllListings() async {
    try {
      await _initSampleData();
      final prefs = await SharedPreferences.getInstance();
      final listingsData = prefs.getString(_listingsKey);
      
      if (listingsData != null) {
        final List<dynamic> decoded = json.decode(listingsData);
        return decoded.map((json) => Listing.fromJson(json)).toList();
      }
    } catch (e) {
      debugPrint('Error getting listings: $e');
    }
    return [];
  }

  Future<List<Listing>> getAvailableListings() async {
    final allListings = await getAllListings();
    return allListings.where((l) => l.isAvailable).toList();
  }

  Future<List<Listing>> getListingsByOwner(String ownerId) async {
    final allListings = await getAllListings();
    return allListings.where((l) => l.ownerId == ownerId).toList();
  }

  Future<Listing?> getListingById(String id) async {
    final allListings = await getAllListings();
    try {
      return allListings.firstWhere((l) => l.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<bool> createListing(Listing listing) async {
    try {
      final allListings = await getAllListings();
      allListings.add(listing);
      
      final prefs = await SharedPreferences.getInstance();
      final listingsJson = allListings.map((l) => l.toJson()).toList();
      await prefs.setString(_listingsKey, json.encode(listingsJson));
      return true;
    } catch (e) {
      debugPrint('Error creating listing: $e');
      return false;
    }
  }

  Future<bool> updateListing(Listing listing) async {
    try {
      final allListings = await getAllListings();
      final index = allListings.indexWhere((l) => l.id == listing.id);
      
      if (index != -1) {
        allListings[index] = listing.copyWith(updatedAt: DateTime.now());
        final prefs = await SharedPreferences.getInstance();
        final listingsJson = allListings.map((l) => l.toJson()).toList();
        await prefs.setString(_listingsKey, json.encode(listingsJson));
        return true;
      }
    } catch (e) {
      debugPrint('Error updating listing: $e');
    }
    return false;
  }

  Future<bool> deleteListing(String id) async {
    try {
      final allListings = await getAllListings();
      allListings.removeWhere((l) => l.id == id);
      
      final prefs = await SharedPreferences.getInstance();
      final listingsJson = allListings.map((l) => l.toJson()).toList();
      await prefs.setString(_listingsKey, json.encode(listingsJson));
      return true;
    } catch (e) {
      debugPrint('Error deleting listing: $e');
      return false;
    }
  }

  Future<List<Listing>> filterListings({
    PropertyType? propertyType,
    CapacityType? capacity,
    double? maxPrice,
    String? location,
    bool? isAvailable,
  }) async {
    var listings = await getAllListings();

    if (propertyType != null) {
      listings = listings.where((l) => l.propertyType == propertyType).toList();
    }
    if (capacity != null) {
      listings = listings.where((l) => l.capacity == capacity).toList();
    }
    if (maxPrice != null) {
      listings = listings.where((l) => l.price <= maxPrice).toList();
    }
    if (location != null && location.isNotEmpty) {
      listings = listings.where((l) => l.location.toLowerCase().contains(location.toLowerCase())).toList();
    }
    if (isAvailable != null) {
      listings = listings.where((l) => l.isAvailable == isAvailable).toList();
    }

    return listings;
  }
}

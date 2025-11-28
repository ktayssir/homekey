import 'package:flutter/foundation.dart';
import 'package:homekey/models/listing.dart';
import 'package:homekey/services/listing_service.dart';

class ListingProvider extends ChangeNotifier {
  final ListingService _listingService = ListingService();
  List<Listing> _listings = [];
  List<Listing> _filteredListings = [];
  bool _isLoading = false;

  PropertyType? _selectedPropertyType;
  CapacityType? _selectedCapacity;
  double? _maxPrice;
  String? _selectedLocation;
  bool? _showOnlyAvailable = true;

  List<Listing> get listings => _filteredListings;
  bool get isLoading => _isLoading;

  PropertyType? get selectedPropertyType => _selectedPropertyType;
  CapacityType? get selectedCapacity => _selectedCapacity;
  double? get maxPrice => _maxPrice;
  String? get selectedLocation => _selectedLocation;
  bool? get showOnlyAvailable => _showOnlyAvailable;

  Future<void> loadListings() async {
    _isLoading = true;
    notifyListeners();

    _listings = await _listingService.getAllListings();
    await applyFilters();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> applyFilters() async {
    _filteredListings = await _listingService.filterListings(
      propertyType: _selectedPropertyType,
      capacity: _selectedCapacity,
      maxPrice: _maxPrice,
      location: _selectedLocation,
      isAvailable: _showOnlyAvailable,
    );
    notifyListeners();
  }

  void setPropertyTypeFilter(PropertyType? type) {
    _selectedPropertyType = type;
    applyFilters();
  }

  void setCapacityFilter(CapacityType? capacity) {
    _selectedCapacity = capacity;
    applyFilters();
  }

  void setMaxPriceFilter(double? price) {
    _maxPrice = price;
    applyFilters();
  }

  void setLocationFilter(String? location) {
    _selectedLocation = location;
    applyFilters();
  }

  void setAvailabilityFilter(bool? available) {
    _showOnlyAvailable = available;
    applyFilters();
  }

  void clearFilters() {
    _selectedPropertyType = null;
    _selectedCapacity = null;
    _maxPrice = null;
    _selectedLocation = null;
    _showOnlyAvailable = true;
    applyFilters();
  }

  Future<List<Listing>> getOwnerListings(String ownerId) async {
    return await _listingService.getListingsByOwner(ownerId);
  }

  Future<Listing?> getListingById(String id) async {
    return await _listingService.getListingById(id);
  }

  Future<bool> createListing(Listing listing) async {
    final success = await _listingService.createListing(listing);
    if (success) {
      await loadListings();
    }
    return success;
  }

  Future<bool> updateListing(Listing listing) async {
    final success = await _listingService.updateListing(listing);
    if (success) {
      await loadListings();
    }
    return success;
  }

  Future<bool> deleteListing(String id) async {
    final success = await _listingService.deleteListing(id);
    if (success) {
      await loadListings();
    }
    return success;
  }
}

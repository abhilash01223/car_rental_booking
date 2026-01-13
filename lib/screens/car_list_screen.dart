import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/car_provider.dart';
import '../providers/auth_provider.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../widgets/car_card.dart';
import 'car_detail_screen.dart';

/// Car List Screen
/// Displays all available cars with search and filter functionality
class CarListScreen extends StatefulWidget {
  const CarListScreen({super.key});

  @override
  State<CarListScreen> createState() => _CarListScreenState();
}

class _CarListScreenState extends State<CarListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load cars when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CarProvider>(context, listen: false).loadCars();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final carProvider = Provider.of<CarProvider>(context);

    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppConstants.primaryColor,
        title: Text(
          AppConstants.appName,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              _showUserMenu(context, authProvider);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Header Section with Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: AppConstants.primaryGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(AppConstants.borderRadiusLarge),
                bottomRight: Radius.circular(AppConstants.borderRadiusLarge),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting
                  Text(
                    '${Helpers.getGreeting()}, ${authProvider.currentUser?.name ?? 'Guest'}!',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Find your perfect ride',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),

                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadiusMedium,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        carProvider.searchCars(value);
                      },
                      decoration: InputDecoration(
                        hintText: 'Search cars...',
                        hintStyle: GoogleFonts.poppins(
                          color: AppConstants.textSecondaryColor,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppConstants.primaryColor,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  carProvider.searchCars('');
                                },
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.paddingMedium,
                          vertical: AppConstants.paddingMedium,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Category Filter
          Container(
            height: 40,
            margin: const EdgeInsets.symmetric(
              vertical: AppConstants.paddingMedium,
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
              ),
              itemCount: carProvider.categories.length,
              itemBuilder: (context, index) {
                final category = carProvider.categories[index];
                final isSelected = carProvider.selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(
                    right: AppConstants.paddingSmall,
                  ),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      carProvider.filterByCategory(category);
                    },
                    backgroundColor: Colors.white,
                    selectedColor: AppConstants.primaryColor,
                    labelStyle: GoogleFonts.poppins(
                      color: isSelected
                          ? Colors.white
                          : AppConstants.textPrimaryColor,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                    elevation: 2,
                    shadowColor: Colors.black.withOpacity(0.1),
                  ),
                );
              },
            ),
          ),

          // Car List
          Expanded(
            child: carProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : carProvider.filteredCars.isEmpty
                ? _buildEmptyState()
                : RefreshIndicator(
                    onRefresh: () => carProvider.loadCars(),
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingMedium,
                      ),
                      itemCount: carProvider.filteredCars.length,
                      itemBuilder: (context, index) {
                        final car = carProvider.filteredCars[index];
                        return CarCard(
                          car: car,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CarDetailScreen(car: car),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: AppConstants.paddingMedium),
          Text(
            'No cars found',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppConstants.textSecondaryColor,
            ),
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          Text(
            'Try adjusting your search or filters',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppConstants.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }

  void _showUserMenu(BuildContext context, AuthProvider authProvider) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.borderRadiusLarge),
        ),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // User Info
              CircleAvatar(
                radius: 40,
                backgroundColor: AppConstants.primaryColor,
                child: Text(
                  authProvider.currentUser?.name[0].toUpperCase() ?? 'U',
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              Text(
                authProvider.currentUser?.name ?? 'User',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                authProvider.currentUser?.email ?? '',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: AppConstants.textSecondaryColor,
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),
              const Divider(),
              ListTile(
                leading: const Icon(
                  Icons.logout,
                  color: AppConstants.errorColor,
                ),
                title: Text(
                  'Logout',
                  style: GoogleFonts.poppins(
                    color: AppConstants.errorColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  authProvider.logout();
                  Navigator.of(context).pushReplacementNamed('/');
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

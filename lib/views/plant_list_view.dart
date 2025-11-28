import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/plant.dart';
import '../viewmodels/plant_viewmodel.dart';
import '../viewmodels/theme_viewmodel.dart';
import 'plant_detail_view.dart';

class PlantListView extends StatefulWidget {
  const PlantListView({super.key});

  @override
  State<PlantListView> createState() => _PlantListViewState();
}

class _PlantListViewState extends State<PlantListView> {
  @override
  void initState() {
    super.initState();
    // Cargar plantas al inicializar la vista
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlantViewModel>().loadPlants();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guía de Plantas'),
        actions: [
          Consumer<ThemeViewModel>(
            builder: (context, themeViewModel, child) {
              return Switch(
                value: themeViewModel.isDarkMode,
                onChanged: (value) {
                  themeViewModel.toggleTheme();
                },
                activeTrackColor: Colors.white,
              );
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Consumer<PlantViewModel>(
        builder: (context, plantViewModel, child) {
          if (plantViewModel.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Cargando plantas...'),
                ],
              ),
            );
          }

          if (plantViewModel.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    plantViewModel.errorMessage!,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      plantViewModel.clearError();
                      plantViewModel.loadPlants();
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (plantViewModel.plants.isEmpty) {
            return const Center(
              child: Text('No se encontraron plantas'),
            );
          }

          return RefreshIndicator(
            onRefresh: () => plantViewModel.loadPlants(),
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemCount: plantViewModel.plants.length,
              itemBuilder: (context, index) {
                final plant = plantViewModel.plants[index];
                return _buildPlantCard(context, plant);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlantCard(BuildContext context, Plant plant) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => PlantDetailView(plant: plant),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Imagen de la planta
            Expanded(
              flex: 4,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: Image.network(
                  plant.imagen,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Theme.of(context).colorScheme.surface,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Theme.of(context).colorScheme.surface,
                      child: Icon(
                        Icons.local_florist,
                        size: 50,
                        color: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                      ),
                    );
                  },
                ),
              ),
            ),
            // Nombre de la planta
            Container(
              padding: const EdgeInsets.all(12),
              child: Text(
                plant.nombre,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
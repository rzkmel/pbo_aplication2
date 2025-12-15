// Placeholder for simulation_viewmodel.dart

class SimulationViewModel {
  double price = 0;
  double cost = 0;
  int quantity = 1;

  double get revenue => price * quantity;
  double get totalCost => cost * quantity;
  double get profit => revenue - totalCost;
}

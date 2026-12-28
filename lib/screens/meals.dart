import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/meal_grid.dart';
import '../widgets/search_field.dart';

class MealsPage extends StatefulWidget {
  const MealsPage({super.key});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  late final String _category;
  List<Meal> _meals = [];
  List<Meal> _filtered = [];
  String _query = '';
  bool _isLoading = true;
  bool _started = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return; // само еднаш
    _started = true;
    _category = ModalRoute.of(context)!.settings.arguments as String;
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    try {
      _meals = await ApiService().loadMeals(_category);
      _filtered = _meals;
    } catch (e) {
      _error = 'Cannot load. Check your internet.';
    }
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _search(String query) async {
    _query = query;
    try {
      final result = query.isEmpty
          ? _meals
          : await ApiService().searchMeals(query, _category);
      if (!mounted || query != _query) return; 
      setState(() => _filtered = result);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Something failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(_category),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : Column(
                  children: [
                    SearchField(hint: 'Search for a dish', onChanged: _search),
                    Expanded(
                      child: _filtered.isEmpty
                          ? const Center(child: Text('No results'))
                          : MealGrid(meals: _filtered),
                    ),
                  ],
                ),
    );
  }
}

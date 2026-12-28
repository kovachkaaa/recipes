import 'package:material_ui/material_ui.dart';
import '../models/category.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/search_field.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<MealCategory> _categories = [];
  List<MealCategory> _filtered = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      _categories = await ApiService().loadCategories();
      _filtered = _categories;
    } catch (e) {
      _error = 'Cannot load. Check your internet.';
    }
    if (mounted) setState(() => _isLoading = false);
  }

  void _filter(String query) {
    setState(() {
      _filtered = _categories
          .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Categories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.casino),
            tooltip: 'Random recipe',
            onPressed: () => Navigator.pushNamed(context, "/details"),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : Column(
                  children: [
                    SearchField(hint: 'Search by category', onChanged: _filter),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _filtered.length,
                        itemBuilder: (context, i) =>
                            CategoryCard(category: _filtered[i]),
                      ),
                    ),
                  ],
                ),
    );
  }
}

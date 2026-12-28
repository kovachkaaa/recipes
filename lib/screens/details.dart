import 'package:material_ui/material_ui.dart';
import '../models/meal_detail.dart';
import '../services/api_service.dart';
import '../widgets/detail_image.dart';
import '../widgets/detail_title.dart';
import '../widgets/detail_data.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  MealDetail? _meal;
  bool _isLoading = true;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _loadMeal(ModalRoute.of(context)!.settings.arguments as String?);
  }

  Future<void> _loadMeal(String? id) async {
    try {
      _meal = await ApiService().loadMeal(id);
    } catch (e) {
      _meal = null;
    }
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade50,
      appBar: AppBar(
        title: const Text('Recipe'),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _meal == null
              ? const Center(child: Text('The recipe cannot be loaded.'))
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      DetailImage(image: _meal!.img),
                      const SizedBox(height: 20),
                      DetailTitle(name: _meal!.name),
                      const SizedBox(height: 30),
                      DetailData(meal: _meal!),
                    ],
                  ),
                ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal_detail.dart';

class DetailData extends StatelessWidget {
  final MealDetail meal;

  const DetailData({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heading('Ingredients'),
          for (final item in meal.ingredients) Text('• $item'),
          const SizedBox(height: 16),
          _heading('Instructions'),
          Text(meal.instructions),
          if (meal.youtube.isNotEmpty)
            TextButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text('Watch on YouTube'),
              onPressed: () => launchUrl(Uri.parse(meal.youtube),
                  mode: LaunchMode.externalApplication),
            ),
        ],
      ),
    );
  }

  Widget _heading(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    );
  }
}

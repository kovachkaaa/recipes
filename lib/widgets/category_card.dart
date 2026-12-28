import 'package:material_ui/material_ui.dart';
import '../models/category.dart';

class CategoryCard extends StatelessWidget {
  final MealCategory category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, "/meals", arguments: category.name),
      child: Card(
        child: ListTile(
          leading: Image.network(category.img, width: 70),
          title: Text(category.name),
          subtitle: Text(category.description,
              maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}

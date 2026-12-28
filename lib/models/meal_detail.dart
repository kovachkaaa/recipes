class MealDetail {
  String name;
  String img;
  String instructions;
  String youtube;
  List<String> ingredients = [];

  MealDetail.fromJson(Map<String, dynamic> data)
      : name = data['strMeal'],
        img = data['strMealThumb'],
        instructions = data['strInstructions'] ?? '',
        youtube = data['strYoutube'] ?? '' {
    // strIngredient1 ... strIngredient20
    for (var i = 1; i <= 20; i++) {
      final ingredient = (data['strIngredient$i'] ?? '').trim();
      final measure = (data['strMeasure$i'] ?? '').trim();
      if (ingredient.isNotEmpty) ingredients.add('$ingredient - $measure');
    }
  }
}

import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal_detail.dart';
import 'meal_detail_screen.dart';

class RandomMealScreen extends StatefulWidget {
  @override
  _RandomMealScreenState createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  final ApiService api = ApiService();
  MealDetail? meal;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadRandom();
  }

  Future<void> loadRandom() async {
    final m = await api.fetchRandomMeal();
    setState(() {
      meal = m;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Random Recipe'),
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : meal == null
          ? Center(child: Text('No meal'))
          : SingleChildScrollView(
        child: Column(
          children: [
            ListTile(
              title: Text(meal!.name),
              subtitle: Text(meal!.category),
            ),
            ElevatedButton(
              child: Text('Open full detail'),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => MealDetailScreen(mealId: meal!.id)));
              },
            )
          ],
        ),
      ),
    );
  }
}

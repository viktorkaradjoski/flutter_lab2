import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal_detail.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  MealDetailScreen({required this.mealId});

  @override
  _MealDetailScreenState createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService api = ApiService();
  MealDetail? detail;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadDetail();
  }

  Future<void> loadDetail() async {
    try {
      final d = await api.fetchMealDetail(widget.mealId);
      setState(() {
        detail = d;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to load details')));
    }
  }

  Future<void> openYoutube(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not open YouTube')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return Scaffold(body: Center(child: CircularProgressIndicator()));
    if (detail == null) return Scaffold(body: Center(child: Text('No details found')));

    return Scaffold(
      appBar: AppBar(title: Text(detail!.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meal image with gradient overlay
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: CachedNetworkImage(
                    imageUrl: detail!.thumb,
                    width: double.infinity,
                    height: 220,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [Colors.black45, Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(detail!.name,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Category: ${detail!.category}  •  Area: ${detail!.area}',
                style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(height: 12),
            Text('Ingredients', style: Theme.of(context).textTheme.bodyLarge),
            ...detail!.ingredients.entries.map(
                  (e) => ListTile(
                dense: true,
                title: Text(e.key),
                trailing: Text(e.value),
              ),
            ),
            SizedBox(height: 12),
            Text('Instructions', style: Theme.of(context).textTheme.bodyLarge),
            Text(detail!.instructions),
            SizedBox(height: 12),
            if (detail!.youtube.isNotEmpty)
              Center(
                child: ElevatedButton.icon(
                  icon: Icon(Icons.play_arrow),
                  label: Text('Watch on YouTube'),
                  onPressed: () => openYoutube(detail!.youtube),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

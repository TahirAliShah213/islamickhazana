import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/dua_model.dart';
import '../../services/dua_service.dart';
import '../../widgets/dua_card.dart';
import '../../widgets/gradient_background.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<DuaModel> allDuas = [];
  List<DuaModel> favoriteDuas = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final duas = await DuaService.loadDuas();
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList('favorites') ?? [];

    setState(() {
      allDuas = duas;
      favoriteDuas =
          duas.where((dua) => favList.contains(dua.id.toString())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("Favorites"),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: favoriteDuas.isEmpty
            ? const Center(
          child: Text(
            "No favorite duas yet",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 15),
          itemCount: favoriteDuas.length,
          itemBuilder: (context, index) {
            return DuaCard(
              dua: favoriteDuas[index],
            );
          },
        ),
      ),
    );
  }
}
import 'dart:ui';
import 'package:flutter/material.dart';
import '../model/dua_model.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DuaCard extends StatefulWidget {
  final DuaModel dua;
  final bool showFavorite;

  const DuaCard({super.key, required this.dua, this.showFavorite = true});

  @override
  State<DuaCard> createState() => _DuaCardState();
}

class _DuaCardState extends State<DuaCard> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList('favorites') ?? [];
    setState(() {
      isFavorite = favList.contains(widget.dua.id.toString());
    });
  }

  Future<void> _toggleFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList('favorites') ?? [];

    setState(() {
      if (isFavorite) {
        favList.remove(widget.dua.id.toString());
        isFavorite = false;
      } else {
        favList.add(widget.dua.id.toString());
        isFavorite = true;
      }
    });

    await prefs.setStringList('favorites', favList);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isFavorite
            ? 'Added to Favorites'
            : 'Removed from Favorites'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.dua.arabic,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.dua.meaning,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    widget.dua.reference,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12, color: Colors.white38),
                  ),
                  const SizedBox(height: 10),

                  if (widget.showFavorite)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(
                                text: "${widget.dua.arabic}\n${widget.dua.meaning}"));
                          },
                          icon: const Icon(Icons.copy, color: Colors.white),
                        ),
                        IconButton(
                          onPressed: () async {
                            await SharePlus.instance.share(
                              ShareParams(
                                text: "${widget.dua.arabic}\n\n${widget.dua.meaning}",
                                subject: "Daily Dua",
                              ),
                            );
                          },
                          icon: const Icon(Icons.share, color: Colors.white),
                        ),
                        IconButton(
                          onPressed: _toggleFavorite,
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : Colors.white,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
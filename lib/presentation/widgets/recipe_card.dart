import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
    required this.onLongPress,
    this.showCategory = true,
    this.isFavorite = false,
    this.onFavoritePressed,
  });

  final Recipe recipe;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final bool showCategory;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: onTap,
          onLongPress: onLongPress,
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CachedNetworkImage(
                    imageUrl: recipe.image,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, _) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, _, __) => const Icon(Icons.broken_image),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    recipe.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                if (showCategory)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                    child: Text(
                      recipe.category,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (onFavoritePressed != null)
          Positioned(
            top: 6,
            right: 6,
            child: Material(
              elevation: 2,
              shape: const CircleBorder(),
              color: Colors.white,
              child: _FavoritePulseButton(
                isFavorite: isFavorite,
                onPressed: onFavoritePressed!,
              ),
            ),
          ),
      ],
    );
  }
}

class _FavoritePulseButton extends StatefulWidget {
  const _FavoritePulseButton({required this.isFavorite, required this.onPressed});

  final bool isFavorite;
  final VoidCallback onPressed;

  @override
  State<_FavoritePulseButton> createState() => _FavoritePulseButtonState();
}

class _FavoritePulseButtonState extends State<_FavoritePulseButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
      reverseDuration: const Duration(milliseconds: 220),
    );
    _scaleAnimation = Tween<double>(
      begin: 1,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
  }

  void _handlePressed() {
    widget.onPressed();
    _controller.forward(from: 0).then((_) {
      if (!mounted) return;
      _controller.reverse();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: IconButton(
        tooltip: widget.isFavorite ? 'Remove from favorites' : 'Add to favorites',
        onPressed: _handlePressed,
        icon: Icon(
          widget.isFavorite ? Icons.favorite : Icons.favorite_border,
          color: Colors.red,
        ),
      ),
    );
  }
}

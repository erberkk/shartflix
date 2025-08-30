import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

class MovieFilterBottomSheet extends StatefulWidget {
  final String? initialSearchQuery;
  final int? initialSelectedGenre;
  final int? initialSelectedYear;
  final bool? initialShowOnlyUnliked;
  final bool showUnlikedFilter;
  final List<GenreOption> availableGenres;
  final Function(String?) onSearchQueryChanged;
  final Function(int?) onGenreChanged;
  final Function(int?) onYearChanged;
  final Function(bool?)? onShowOnlyUnlikedChanged;
  final VoidCallback? onClearFilters;

  const MovieFilterBottomSheet({
    super.key,
    this.initialSearchQuery,
    this.initialSelectedGenre,
    this.initialSelectedYear,
    this.initialShowOnlyUnliked,
    this.showUnlikedFilter = false,
    required this.availableGenres,
    required this.onSearchQueryChanged,
    required this.onGenreChanged,
    required this.onYearChanged,
    this.onShowOnlyUnlikedChanged,
    this.onClearFilters,
  });

  static Future<void> show({
    required BuildContext context,
    String? initialSearchQuery,
    int? initialSelectedGenre,
    int? initialSelectedYear,
    bool? initialShowOnlyUnliked,
    bool showUnlikedFilter = false,
    required List<GenreOption> availableGenres,
    required Function(String?) onSearchQueryChanged,
    required Function(int?) onGenreChanged,
    required Function(int?) onYearChanged,
    Function(bool?)? onShowOnlyUnlikedChanged,
    VoidCallback? onClearFilters,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => MovieFilterBottomSheet(
        initialSearchQuery: initialSearchQuery,
        initialSelectedGenre: initialSelectedGenre,
        initialSelectedYear: initialSelectedYear,
        initialShowOnlyUnliked: initialShowOnlyUnliked,
        showUnlikedFilter: showUnlikedFilter,
        availableGenres: availableGenres,
        onSearchQueryChanged: onSearchQueryChanged,
        onGenreChanged: onGenreChanged,
        onYearChanged: onYearChanged,
        onShowOnlyUnlikedChanged: onShowOnlyUnlikedChanged,
        onClearFilters: onClearFilters,
      ),
    );
  }

  @override
  State<MovieFilterBottomSheet> createState() => _MovieFilterBottomSheetState();
}

class _MovieFilterBottomSheetState extends State<MovieFilterBottomSheet> {
  late TextEditingController _searchController;
  late int? _selectedGenre;
  late int? _selectedYear;
  late bool _showOnlyUnliked;
  late TextEditingController _genreSearchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialSearchQuery);
    _selectedGenre = widget.initialSelectedGenre;
    _selectedYear = widget.initialSelectedYear;
    _showOnlyUnliked = widget.initialShowOnlyUnliked ?? false;
    _genreSearchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _genreSearchController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    // Apply all filters
    widget.onSearchQueryChanged(
      _searchController.text.trim().isEmpty
          ? null
          : _searchController.text.trim(),
    );
    widget.onGenreChanged(_selectedGenre);
    widget.onYearChanged(_selectedYear);
    if (widget.onShowOnlyUnlikedChanged != null) {
      widget.onShowOnlyUnlikedChanged!(_showOnlyUnliked);
    }

    // Close bottom sheet
    Navigator.of(context).pop();
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _selectedGenre = null;
      _selectedYear = null;
      _showOnlyUnliked = false;
    });

    if (widget.onClearFilters != null) {
      widget.onClearFilters!();
    }

    // Close bottom sheet
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.outline.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.filters,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    if (widget.onClearFilters != null)
                      TextButton(
                        onPressed: _clearFilters,
                        child: Text(AppLocalizations.of(context)!.clear),
                      ),
                  ],
                ),

                const SizedBox(height: 24),

                // Search Field
                TextFormField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.searchMovies,
                    prefixIcon: const Icon(Icons.search),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest
                        .withValues(alpha: 0.3),
                  ),
                ),

                const SizedBox(height: 20),

                // Genre Filter
                Text(
                  AppLocalizations.of(context)!.genre,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButtonFormField<int?>(
                    initialValue: _selectedGenre,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    hint: Text(AppLocalizations.of(context)!.allGenres),
                    items: [
                      DropdownMenuItem<int?>(
                        value: null,
                        child: Text(AppLocalizations.of(context)!.allGenres),
                      ),
                      ...widget.availableGenres.map(
                        (genre) => DropdownMenuItem<int>(
                          value: genre.id,
                          child: Text(genre.name),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedGenre = value;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // Year Filter
                Text(
                  AppLocalizations.of(context)!.year,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButtonFormField<int?>(
                    initialValue: _selectedYear,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    hint: Text(AppLocalizations.of(context)!.allYears),
                    items: [
                      DropdownMenuItem<int?>(
                        value: null,
                        child: Text(AppLocalizations.of(context)!.allYears),
                      ),
                      ...List.generate(30, (index) {
                        final year = DateTime.now().year - index;
                        return DropdownMenuItem<int>(
                          value: year,
                          child: Text(year.toString()),
                        );
                      }),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedYear = value;
                      });
                    },
                  ),
                ),

                // Unliked Filter (only for home page)
                if (widget.showUnlikedFilter) ...[
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Checkbox(
                        value: _showOnlyUnliked,
                        onChanged: (value) {
                          setState(() {
                            _showOnlyUnliked = value ?? false;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.showOnlyUnliked,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 32),

                // Apply Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _applyFilters,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.apply,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}

class GenreOption {
  final int id;
  final String name;

  const GenreOption({required this.id, required this.name});
}

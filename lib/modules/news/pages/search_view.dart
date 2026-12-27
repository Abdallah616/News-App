import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/network/api_exception.dart';
import 'package:news_app/core/network/news_api_service.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:news_app/modules/news/widgets/search_result_body.dart';
import 'package:provider/provider.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  int _requestId = 0;

  bool _isLoading = false;
  String? _errorMessage;
  String _lastQuery = '';
  List<ArticleModel> _articles = [];

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();

    if (query.isEmpty) {
      _requestId++;
      setState(() {
        _lastQuery = '';
        _articles = [];
        _errorMessage = null;
        _isLoading = false;
      });
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () => _search(query));
  }

  void _onSubmitted(String value) {
    _debounce?.cancel();
    final query = value.trim();
    if (query.isEmpty) return;
    _search(query);
  }

  void _onClearOrClose() {
    if (_controller.text.isNotEmpty) {
      _controller.clear();
      _onQueryChanged('');
    } else {
      Navigator.pop(context);
    }
  }

  Future<void> _search(String query) async {
    final currentRequest = ++_requestId;

    setState(() {
      _lastQuery = query;
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await NewsApiService.getEverything(
        q: query,
        sortBy: NewsSortBy.relevancy,
        pageSize: 20,
      );
      if (!mounted || currentRequest != _requestId) return;

      setState(() {
        _articles = response.articles;
        _isLoading = false;
      });
    } on ApiException catch (e) {
      if (!mounted || currentRequest != _requestId) return;
      setState(() {
        _errorMessage = e.message;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted || currentRequest != _requestId) return;
      setState(() {
        _errorMessage = AppStrings.defaultError;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = context.watch<SettingsProvider>().isDark;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: TextField(
                controller: _controller,
                autofocus: true,
                textInputAction: TextInputAction.search,
                inputFormatters: [LengthLimitingTextInputFormatter(500)],
                style: theme.textTheme.titleLarge,
                onChanged: _onQueryChanged,
                onSubmitted: _onSubmitted,
                decoration: InputDecoration(
                  hintText: AppStrings.searchHint,
                  hintStyle: theme.textTheme.titleLarge,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  prefixIcon: SizedBox(
                    width: 48,
                    height: 48,
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.searchIcon(isDark),
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                  suffixIcon: IconButton(
                    onPressed: _onClearOrClose,
                    icon: const Icon(Icons.close_rounded),
                  ),
                ),
              ),
            ),
            Expanded(
              child: SearchResultsBody(
                isLoading: _isLoading,
                errorMessage: _errorMessage,
                query: _lastQuery,
                articles: _articles,
                onRetry: () => _search(_lastQuery),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

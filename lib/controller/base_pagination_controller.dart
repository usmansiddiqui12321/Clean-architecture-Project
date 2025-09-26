import 'package:flutter/material.dart';
import 'dart:async';

typedef ListType = List<dynamic>;
typedef IsFunction = bool Function();

class BasePaginationController {
  final ScrollController scrollController;
  final double _scrollThreshold = 0.8; // Load more when 80% scrolled

  int _currentPage;
  final int limit;
  bool _isLoadingMore = false;
  Timer? _debounceTimer;

  // Getters
  int get currentPage => _currentPage;
  bool get isLoadingMore => _isLoadingMore;

  BasePaginationController({
    int initialPage = 1,
    this.limit = 40,
    ScrollController? controller,
  }) : _currentPage = initialPage,
       scrollController = controller ?? ScrollController();

  /// * Sets up infinite scrolling with debouncing and error handling
  void setupScrollListener(
    ListType data,
    Future<void> Function() loadData,
    IsFunction isLoading, {
    Duration debounceTime = const Duration(milliseconds: 250),
  }) {
    scrollController.addListener(() {
      _debounceTimer?.cancel();
      _debounceTimer = Timer(debounceTime, () {
        _handleScroll(data, loadData, isLoading);
      });
    });
  }

  /// * Handle scroll events with improved threshold detection
  void _handleScroll(
    ListType data,
    Future<void> Function() loadData,
    IsFunction isLoading,
  ) async {
    if (!scrollController.hasClients) return;

    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.position.pixels;
    final shouldLoadMore = currentScroll >= (maxScroll * _scrollThreshold);

    if (shouldLoadMore &&
        !_isLoadingMore &&
        isLoading() &&
        data.length == _currentPage * limit) {
      try {
        _isLoadingMore = true;
        await loadData();
        _currentPage++;
      } catch (e) {
        debugPrint('Error loading more data: $e');
      } finally {
        _isLoadingMore = false;
      }
    }
  }

  /// * Reset pagination state
  void reset() {
    _currentPage = 1;
    _isLoadingMore = false;
    _debounceTimer?.cancel();
  }

  /// * Clean up resources
  void dispose() {
    _debounceTimer?.cancel();
    scrollController.dispose();
  }
}

// Example usage:
/*
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  final _paginationController = EnhancedPaginationController();
  final List<dynamic> _data = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _paginationController.setupScrollListener(
      _data,
      () => _loadMoreData(),
      () => !_isLoading,
    );
  }

  Future<void> _loadMoreData() async {
    setState(() => _isLoading = true);
    try {
      ! Load your data here
      await Future.delayed(Duration(seconds: 1));
      setState(() {
        _data.addAll(['new item 1', 'new item 2']);
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _paginationController.dispose();
    super.dispose();
  }
}
*/

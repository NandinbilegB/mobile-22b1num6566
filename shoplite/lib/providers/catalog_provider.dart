// Лаборатори 4 — Даалгавар D. Талбар, getter, loadInitial бэлэн; D1–D5-ыг бичнэ.

// ignore_for_file: unused_field, unused_element, unused_import, prefer_final_fields
import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/api_client.dart';
import '../data/product_repository.dart';
import '../models/product.dart';
import '../models/product_page.dart';

/// Каталогийн төлөв: хуудаслалт (infinite scroll), ангилал, debounce хайлт,
/// ачаалах / алдаа / хоосон төлөв.
class CatalogProvider extends ChangeNotifier {
  CatalogProvider(
    this._repository, {
    this.pageSize = 20,
    this.debounce = const Duration(milliseconds: 400),
  });

  final ProductRepository _repository;
  final int pageSize;
  final Duration debounce;

  final List<Product> _products = [];
  List<String> _categories = [];
  String? _category;
  String _query = '';
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _error;

  Timer? _debounceTimer;
  int _requestId = 0; // хуучин хүсэлтийн хариуг үл тоох

  List<Product> get products => List.unmodifiable(_products);
  List<String> get categories => _categories;
  String? get category => _category;
  String get query => _query;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;
  String? get error => _error;

  /// Анх нээхэд: ангиллууд + эхний хуудас.
  Future<void> loadInitial() async {
    await Future.wait([_loadCategories(), refresh()]);
  }

  Future<void> _loadCategories() async {
    try {
      _categories = await _repository.fetchCategories();
      notifyListeners();
    } on ApiException {
      // ангилал ачаалагдаагүй ч каталог ажиллана
    }
  }

  /// D1. Эхний хуудсыг дахин ачаална.
  Future<void> refresh() async {
    final id = ++_requestId;
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final page = await _fetch(skip: 0);
      if (id != _requestId) return; // шинэ хүсэлт эхэлсэн — хуучин хариуг хаяна
      _products
        ..clear()
        ..addAll(page.products);
      _hasMore = page.hasMore;
    } on ApiException catch (e) {
      if (id != _requestId) return;
      _products.clear();
      _error = e.message;
    } finally {
      if (id == _requestId) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  /// D2. Дараагийн хуудас: skip = _products.length.
  Future<void> loadMore() async {
    if (_isLoading || _isLoadingMore || !_hasMore || _error != null) return;
    final id = _requestId;
    _isLoadingMore = true;
    notifyListeners();
    try {
      final page = await _fetch(skip: _products.length);
      if (id != _requestId) return;
      _products.addAll(page.products);
      _hasMore = page.hasMore;
    } on ApiException {
      // дараагийн хуудас ачаалагдаагүй ч өмнөх бараанууд харагдсаар байна;
      // доош гүйлгэхэд loadMore дахин оролдоно
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  /// D3. Ангилал сонгох (null → бүгд).
  Future<void> setCategory(String? category) {
    _debounceTimer?.cancel();
    _query = '';
    _category = category;
    return refresh();
  }

  /// D4. Хайлт (debounce).
  void setQuery(String query) {
    _query = query.trim();
    _debounceTimer?.cancel();
    _debounceTimer = Timer(debounce, () {
      _category = null;
      refresh();
    });
  }

  /// D5. _query хоосон биш бол хайлт, үгүй бол жагсаалт (ангилалтай эсвэл ангилалгүй).
  Future<ProductPage> _fetch({required int skip}) {
    if (_query.isNotEmpty) {
      return _repository.search(_query, limit: pageSize, skip: skip);
    }
    return _repository.fetchProducts(
      limit: pageSize,
      skip: skip,
      category: _category,
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}

import 'package:app/src/features/home/repository/home_repository.dart';
import 'package:flutter/material.dart';

enum HomeStatus { loading, success, error }

class HomeProvider extends ChangeNotifier {
  HomeStatus status = HomeStatus.loading;
  List data = [];

  Future<void> getLaptops() async {
    try {
      final result = await HomeRepository.getLaptops();
      data = result;
      status = HomeStatus.success;
      notifyListeners();
    } catch (e) {
      status = HomeStatus.error;
      notifyListeners();
    }
  }

  Future<void> addProduct(Map product) async {
    try {
      await HomeRepository.Addproduct(product);
      await getLaptops();
    } catch (e) {
      status = HomeStatus.error;
      notifyListeners();
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await HomeRepository.deleteProduct(id);
      data.removeWhere((e) => e["id"].toString() == id);
      notifyListeners();
    } catch (e) {
      status = HomeStatus.error;
      notifyListeners();
    }
  }

  bool isLiked(String id) {
    return data.any((e) => e["id"].toString() == id && e["isLiked"] == true);
  }

  Future<void> toggleLike(String id) async {
    final index = data.indexWhere((e) => e["id"].toString() == id);
    if (index == -1) return;
    final old = data[index]["isLiked"] == true;
    data[index]["isLiked"] = !old;
    notifyListeners();
    try {
      await HomeRepository.updateLike(id, !old);
    } catch (e) {
      data[index]["isLiked"] = old;
      notifyListeners();
    }
  }

  List get likedProducts {
    return data.where((e) => e["isLiked"] == true).toList();
  }
}
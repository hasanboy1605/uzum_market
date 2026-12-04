import 'package:app/src/features/home/repository/home_repository.dart';
import 'package:flutter/material.dart';

enum HomeStatus { loading, success, error }

class HomeProvider extends ChangeNotifier {
  HomeStatus status = HomeStatus.loading;
  List data = [];
  List likes = [];

  Future<void> getLaptops() async {
    try {
      final result = await HomeRepository.getLaptops();
      final likesResult = await HomeRepository.getLikes();
      data = result;
      likes = likesResult;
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

  bool isLiked(String productId) {
    return likes.any((e) => e["productId"].toString() == productId);
  }

  Future<void> toggleLike(String productId) async {
    final likeIndex =
        likes.indexWhere((e) => e["productId"].toString() == productId);

    if (likeIndex != -1) {
      final removedItem = likes[likeIndex];
      likes.removeAt(likeIndex);
      notifyListeners();

      try {
        await HomeRepository.removeLike(removedItem["id"].toString());
      } catch (e) {
        likes.insert(likeIndex, removedItem);
        notifyListeners();
      }
    } else {
      final productIndex =
          data.indexWhere((e) => e["id"].toString() == productId);
      if (productIndex == -1) return;

      final product = Map<String, dynamic>.from(data[productIndex]);
      product.remove("id");
      product["productId"] = productId;

      try {
        final createdLike = await HomeRepository.addLike(product);
        likes.add(createdLike);
        notifyListeners();
      } catch (e) {
        notifyListeners();
      }
    }
  }

  List get likedProducts => likes;
}
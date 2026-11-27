import 'package:app/src/features/home/repository/home_repository.dart';
import 'package:flutter/material.dart';

enum HomeStatus { loading, success, error }

class HomeProvider extends ChangeNotifier {
  HomeStatus status = HomeStatus.loading;
  List data = [];
  String deletingID = "";
  Future<void> getLaptops() async {
    try {
      final result = await HomeRepository.getLaptops();
      status = HomeStatus.success;
      data = result;
      notifyListeners();
    } catch (e) {
      status = HomeStatus.error;
      notifyListeners();
    }
  }
  
  
  Future<void>Addproduct(String name,String narxi,String reytingi)async
  
  {
    try {
       await
       isLoading.value==true;
        HomeRepository.Addproduct(
        {
          "name":name,
          'narxi':narxi,
          "reytingi":reytingi
          
        }
      );
      status = HomeStatus.success;
      isLoading.value==false;
      notifyListeners();
    } catch (e) {
      status = HomeStatus.error;
      isLoading.value==false;
      notifyListeners();
    }

  }
  Future<void>deleteProduct(String id)async{
    deletingID=id;
    try {
       await
       isDeleting.value==true;
        HomeRepository.deleteProduct(
        id
      );
      status = HomeStatus.success;
      isDeleting.value==false;
      notifyListeners();
    } catch (e) {
      status = HomeStatus.error;
      isDeleting.value==false;
      notifyListeners();
    }

  }
}
ValueNotifier<bool> isLoading=ValueNotifier(false);
ValueNotifier<bool> isDeleting=ValueNotifier(false);



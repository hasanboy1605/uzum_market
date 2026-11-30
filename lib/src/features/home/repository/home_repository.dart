import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class HomeRepository {
  String id = "";
  static Future<List> getLaptops() async {
    try {
      final response = await http.get(
        Uri.parse("https://6b06aebd57fa1297bb5602c3.mockapi.io/api/v1/Uzum_market"),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else {
        throw HttpException(response.body);
      }
    } on TimeoutException catch (_) {
      throw TimeoutException(
        "Slow internet connection try again with differnt network",
      );
    } on SocketException catch (_) {
      throw SocketException(
        "Check your connection and try again dont use ucell",
      );
    } catch (e) {
      throw Exception('Something went wrong !');
    }
  }

  static Future<void> Addproduct(Map data) async {
    try {
      final response = await http.post(
        Uri.parse("https://6b06aebd57fa1297bb5602c3.mockapi.io/api/v1/Uzum_market"),
        headers: {"Content-Type": "application/json"},
        body: json.encode(data),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return;
      } else {
        throw HttpException(response.body);
      }
    } on TimeoutException catch (_) {
      throw TimeoutException(
        "Slow internet connection try again with differnt network",
      );
    } on SocketException catch (_) {
      throw SocketException(
        "Check your connection and try again dont use ucell",
      );
    } catch (e) {
      throw Exception('Something went wrong !');
    }
  }

  static Future<void> deleteProduct(String id) async {
    try {
      final response = await http.delete(
        Uri.parse("https://6b06aebd57fa1297bb5602c3.mockapi.io/api/v1/Uzum_market/$id"),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return;
      } else {
        throw HttpException(response.body);
      }
    } on TimeoutException catch (_) {
      throw TimeoutException(
        "Slow internet connection try again with differnt network",
      );
    } on SocketException catch (_) {
      throw SocketException(
        "Check your connection and try again dont use ucell",
      );
    } catch (e) {
      throw Exception('Something went wrong !');
    }
  }

  static Future<void> updateLike(String id, bool isLiked) async {
    try {
      final response = await http.put(
        Uri.parse("https://6b06aebd57fa1297bb5602c3.mockapi.io/api/v1/Uzum_market/$id"),
        headers: {"Content-Type": "application/json"},
        body: json.encode({"isLiked": isLiked}),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return;
      } else {
        throw HttpException(response.body);
      }
    } on TimeoutException catch (_) {
      throw TimeoutException(
        "Slow internet connection try again with differnt network",
      );
    } on SocketException catch (_) {
      throw SocketException(
        "Check your connection and try again dont use ucell",
      );
    } catch (e) {
      throw Exception('Something went wrong !');
    }
  }
}
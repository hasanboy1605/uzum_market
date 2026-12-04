import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class HomeRepository {
  static const String _productsUrl =
      "https://6b06aebd57fa1297bb5602c3.mockapi.io/api/v1/Uzum_market";
  static const String _likesUrl =
      "https://6b06aebd57fa1297bb5602c3.mockapi.io/api/v1/likes";

  static Future<List> getLaptops() async {
    try {
      final response = await http.get(Uri.parse(_productsUrl));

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
        Uri.parse(_productsUrl),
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
      final response = await http.delete(Uri.parse("$_productsUrl/$id"));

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

  static Future<List> getLikes() async {
    try {
      final response = await http.get(Uri.parse(_likesUrl));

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

  static Future addLike(Map data) async {
    try {
      final response = await http.post(
        Uri.parse(_likesUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode(data),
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

  static Future<void> removeLike(String id) async {
    try {
      final response = await http.delete(Uri.parse("$_likesUrl/$id"));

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
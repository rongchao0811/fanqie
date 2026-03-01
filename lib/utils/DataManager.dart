import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';

class DataManager {
  static Future<List<String>> loadUuidList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? uuidListStr = prefs.getString('data_list');
    return uuidListStr != null
        ? (jsonDecode(uuidListStr) as List)
            .map((e) => e?.toString() ?? '')
            .where((e) => e.isNotEmpty)
            .toList()
            .reversed
            .toList()
        : [];
  }

  static Future<List<Map<String, dynamic>>> loadData(List<String> uuidList) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> fetchedData = [];
    for (String uuid in uuidList) {
      String? storedData = prefs.getString(uuid);
      if (storedData != null && storedData.isNotEmpty) {
        try {
          Map<String, dynamic> bufferedData = jsonDecode(storedData);
          if (bufferedData.isNotEmpty) {
            fetchedData.add(bufferedData);
          }
        } catch (e) {
          print('Error decoding data for UUID $uuid: $e');
        }
      }
    }
    return fetchedData;
  }

  static Future<void> deleteItem(int index, List<String> uuidList) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String uuid = uuidList[index];
    uuidList.removeAt(index);
    await prefs.setString('data_list', jsonEncode(uuidList));
    await prefs.remove(uuid);
  }

  static bool _validateData(Map<String, dynamic> data) {
    return data.values
        .every((value) => value != null && value.toString().isNotEmpty);
  }

  static Future<bool> saveTransportData({
    required String platform,
    required String account,
    required String content,
    required DateTime selectedDateTime,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      const uuidListKey = 'data_list';

      List<String> uuidList =
          jsonDecode(prefs.getString(uuidListKey) ?? '[]').cast<String>();

      final dataToSave = {
        'talkType': platform,
        'receiveAccount': account,
        'talkContent': content,
        'talkTime': selectedDateTime.millisecondsSinceEpoch.toString(),
      };

      if (!_validateData(dataToSave)) {
        print('数据验证失败');
        return false;
      }

      final jsonString = jsonEncode(dataToSave);
      final uuid = Uuid().v4();

      if (!uuidList.contains(uuid)) {
        uuidList.add(uuid);
        await Future.wait([
          prefs.setString(uuidListKey, jsonEncode(uuidList)),
          prefs.setString(uuid, jsonString),
        ]);
        print('数据已保存，key为：$uuid，数据为：$jsonString');
        return true;
      } else {
        print('UUID已存在，未重复保存数据。');
        return false;
      }
    } catch (e) {
      print('保存数据时发生错误: $e');
      return false;
    }
  }
}
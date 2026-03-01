import 'package:dio/dio.dart';
import '../root/root.dart';

final dio = Dio();
String baseUrl = "https://server.oneusop.com/transmitter/api/";

class Http {
  static Future<Map> post(String url, Map data) async {
    try {
      data["token"] = Root.token;
      Response response = await dio.post(baseUrl + url, data: data);
      return response.data as Map;
    } catch (e) {
      print(e);
      return {"msg": "请求失败，请重新尝试！", "code": 11000, "data": false};
    }
  }
}

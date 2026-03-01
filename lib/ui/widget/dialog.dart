import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../config/app_data.dart';
import '../../ads/AdsManager.dart';
import '../../config/AdsConfig.dart';

void showDetailDialog(BuildContext context, Map<String, dynamic> data) {
  AdsManager.loadAndShowAd(AdsConfig.random, AdsConfig.SHOW_INFO);
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        title: const Text(
          "详细信息",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _buildDetailRow(Icons.account_box, "账号类型",
                  getDropdownName(data['talkType']) ?? 'N/A'),
              const Divider(),
              _buildDetailRow(
                  Icons.account_circle, "账号", data['receiveAccount'] ?? 'N/A'),
              const Divider(),
              _buildDetailRow(
                  Icons.message, "内容", data['talkContent'] ?? 'N/A'),
              const Divider(),
              _buildDetailRow(
                  Icons.access_time, "时间", _formatTimestamp(data['talkTime'])),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              AdsManager.loadAndShowAd(AdsConfig.random, AdsConfig.CLOSE_INFO);
              Navigator.of(context).pop();
            },
            child: const Text(
              '关闭',
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  );
}

Widget _buildDetailRow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 8),
        Text(
          "$label: ",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ),
      ],
    ),
  );
}

String _formatTimestamp(dynamic timestamp) {
  if (timestamp == null) return 'N/A';
  int timeInMillis;
  if (timestamp is String) {
    timeInMillis = int.tryParse(timestamp) ?? 0;
  } else if (timestamp is int) {
    timeInMillis = timestamp;
  } else {
    return 'N/A';
  }
  var date = DateTime.fromMillisecondsSinceEpoch(timeInMillis);
  return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
}

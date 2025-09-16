import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gig_api_testing/model.dart';
import 'package:http/http.dart' as http;
class SelfTest extends StatefulWidget {
  const SelfTest({super.key});
  @override
  State<SelfTest> createState() => _SelfTestState();}

class _SelfTestState extends State<SelfTest> {
  bool loading = true;
  String error = "";
  List<ListItem> items = [];

  Future<void> getData() async {
    final url = Uri.parse(
      "https://lavender-buffalo-882516.hostingersite.com/gig_app/api/get-list",
    );
    try {
      final response = await http.get(
        url,
        headers: {
          "Authorization":
              "Bearer 129|pLAPa7YoxHddUXTue1Ovk2WqHm1jOKVNRcHmqxOddfc65394",
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);

        final List dataList = responseData["data"]["data"];
        final fetchedItems =
            dataList.map((json) => ListItem.fromJson(json)).toList();

        setState(() {
          loading = false;
          items = fetchedItems.cast<ListItem>();
        });
      } else {
        setState(() {
          loading = false;
          error = "Error : ${response.statusCode} ${response.body}";
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        error = "Failed : ${e.toString()}";
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getData();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("API Data")),
      body: Center(
        child: loading
            ? CircularProgressIndicator()
            : error.isNotEmpty
                ? Text(error)
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return ListTile(
                        title: Text(item.title),
                        subtitle: Text("${item.location} • ${item.condition}"),
                        trailing: Text("\$${item.newPrice}"),
                      );
                    },
                  ),
      ),
    );
  }
}


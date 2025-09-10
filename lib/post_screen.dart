
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import 'post_model.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  var response;
  List<PostModel> postList = [];
  bool isLoading = false;
  void fetchPosts() async {
    isLoading = true;
    await Future.delayed(Duration(seconds: 3));
    setState(() {});
    // Simulate fetching posts from an API or database
    response = await Dio().get('https://jsonplaceholder.typicode.com/posts');
    setState(() {});
    var apilist = response.data;
    for (var item in apilist) {
      var post = PostModel.fromJson(item);
      postList.add(post);
    }
    isLoading = false;
    setState(() {});
  }

  @override
  void initState() {
    fetchPosts();
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.separated(
              itemCount: postList.length,
              separatorBuilder: (context, index) => Divider(),
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(postList[index].title ?? 'No Title'),
                  subtitle: Text(postList[index].body ?? 'No Body'),
                  trailing: Icon(Icons.access_time, size: 16),
                );
              },
            ),
    );
  }
}

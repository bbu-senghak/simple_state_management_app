import 'package:flutter/material.dart';
import 'package:simple_state_management_app/models/post/posts.dart';
import 'package:simple_state_management_app/services/post_service.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  var postService = PostService();
  List<Posts> postList = [];
  bool isLoading = false;

  @override
  void initState() {
    _getAllPosts();
    super.initState();
  }

  _getAllPosts() async {
    setState(() {
      isLoading = true;
      postList = [];
    });
    var response = await postService.getAllPosts();
    var posts = response.posts ?? [];
    if (posts.isNotEmpty) {
      setState(() {
        postList.addAll(posts);
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.cyan,
        title: Text("List Posts", style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: isLoading
            ? Center(child: CircularProgressIndicator(color: Colors.cyan))
            : RefreshIndicator(
                onRefresh: () async {
                  _getAllPosts();
                },
                child: ListView.builder(
                  itemCount: postList.length,
                  itemBuilder: (context, index) {
                    var post = postList[index];
                    return Container(
                      margin: EdgeInsets.only(top: 5),
                      decoration: BoxDecoration(color: Colors.black12),
                      child: ListTile(
                        title: Text("${post.title}"),
                        subtitle: Text("${post.body}"),
                      ),
                    );
                  },
                ),
              ),
      ),
    );
  }
}

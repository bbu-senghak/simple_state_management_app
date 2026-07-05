import 'dart:convert';

import 'package:http/http.dart' as http_client;
import 'package:simple_state_management_app/constants/constant_uri.dart';
import 'package:simple_state_management_app/models/post/post_response.dart';

class PostService {
  Future<PostResponse> getAllPosts() async {
    PostResponse postResponse = PostResponse();
    var url = Uri.parse(ConstantUri.postPath);
    var response = await http_client.get(url);
    if (response.statusCode == 200) {
      Map responseMap = jsonDecode(response.body);
      postResponse = PostResponse.fromJson(responseMap);
    }
    return postResponse;
  }
}

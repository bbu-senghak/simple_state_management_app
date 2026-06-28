import 'dart:convert';

import 'package:http/http.dart' as httpClient;
import 'package:simple_state_management_app/constants/constant_uri.dart';
import 'package:simple_state_management_app/models/post/PostResponse.dart';

class PostService {
  Future<PostResponse> getAllPosts() async {
    PostResponse postResponse = PostResponse();
    var url = Uri.parse(ConstantUri.postPath);
    var response = await httpClient.get(url);
    if (response.statusCode == 200) {
      Map responseMap = jsonDecode(response.body);
      postResponse = PostResponse.fromJson(responseMap);
    }
    return postResponse;
  }
}

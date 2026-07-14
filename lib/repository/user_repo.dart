import 'package:dio/dio.dart';
import 'package:learn_flutter_bloc/data_model/user_model.dart';

class UserRepo {
  final Dio _dio = Dio();
  final String _url = "https://jsonplaceholder.typicode.com/users";

  Future<List<UserModel>> fetchUserData() async{
    try{
      final response = await _dio.get(_url);

      if(response.statusCode == 200){
        List<UserModel> dataList = List<Map<String,dynamic>>.from(response.data).map((e) => UserModel.fromJson(e),).toList();

        return dataList;
      }else{
        throw Exception("Failed to load users: Server returned status ${response.statusCode}");
      }
    }
    on DioException catch (dioError) {
      // Catch specific Dio connectivity errors (timeout, no internet, bad responses)
      throw Exception(dioError.message ?? "An unexpected network error occurred.");
    }
    catch (e) {
      throw Exception(e.toString());
    }
  }
}
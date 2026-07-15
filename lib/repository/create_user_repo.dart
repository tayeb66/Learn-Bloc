import 'package:dio/dio.dart';
import 'package:learn_flutter_bloc/data_model/user_model.dart';

class CreateUserRepo {
  final Dio dio = Dio();

  Future<UserModel> createUser(
      {required String name, required String email}) async {
    try {
      final response = await dio.post(
          "https://jsonplaceholder.typicode.com/users",
          data: {
            "name" : name,
            "email" : email
          });

      if(response.statusCode == 200){
        return UserModel.fromJson(response.data);
      }else{
        throw Exception("Failed to create user");
      }
    } on DioException catch (dioError) {
      throw Exception(dioError.message ?? "Network error occurred.");
    } catch (e) {
      throw Exception(e.toString());
      }
    }
  }
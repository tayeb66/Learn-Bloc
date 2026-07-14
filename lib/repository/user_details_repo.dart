import 'package:dio/dio.dart';
import 'package:learn_flutter_bloc/data_model/user_details_model.dart';

class UserDetailsRepo {
  final Dio _dio = Dio();

  Future<UserDetailsModel> fetchUserDetails({required int id}) async{
    try {
      // 1. Dynamic URL pointing to the specific user ID
      final response = await _dio.get("https://jsonplaceholder.typicode.com/users/$id");

      if (response.statusCode == 200) {
        // 2. Map the single JSON object directly into our Model
        return UserDetailsModel.fromJson(response.data);
      } else {
        throw Exception("Failed to load details");
      }
    } on DioException catch (dioError) {
      throw Exception(dioError.message ?? "Network error occurred.");
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
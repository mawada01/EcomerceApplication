import 'package:dio/dio.dart';
import 'package:ecomerce/Model/Products_Model.dart';
import 'package:ecomerce/Model/Registration_Model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EcomerceService {
  static Dio dio = Dio();
  static AddnewUser(
    String name,
    String phone,
    String email,
    String password,
  ) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/register",
      data: {
        "name": name,
        "email": email,
        "phone": phone,
        "passwoed": password,
      },
    );
    return RegistrationModel.FromJson(response.data);
  }

  static LoginUser(String email, String password) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/login",
      data: {"email": email, "passwoed": password},
    );
    if (response.data["status"] == true) {
      String token = await response.data["data"]["token"];
      SharedPreferences pre = await SharedPreferences.getInstance();
      await pre.setString("token", token);
      print("token: $token");
    }
    return RegistrationModel.FromJson(response.data);
  }

  static Getproducts() async {
    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/products",
    );
    print(response.data);
    return ProductsModel.FromJson(response.data);
  }

  static Addproducts(int ProductId, int Quantity) async {
    SharedPreferences pre = await SharedPreferences.getInstance();
    String? token = pre.getString("token");
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/Cart",
      data: {"Quantity": Quantity, "ProductId": ProductId},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return RegistrationModel.FromJson(response.data);
  }

  static GetCart() async {
    SharedPreferences pre = await SharedPreferences.getInstance();
    String? token = await pre.getString("token");
    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    return RegistrationModel.FromJson(response.data);
  }

  static Updateproducts(int Quantity, int ProductId) async {
    SharedPreferences pre = await SharedPreferences.getInstance();
    String? token = await pre.getString("token");
    Response response = await dio.put(
      "https://e-shoppingapi.runasp.net/api/Cart/$ProductId",
      data: {"Quantity": Quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return RegistrationModel.FromJson(response.data);
  }

  static Deleteproducts(int ProductId) async {
    SharedPreferences pre = await SharedPreferences.getInstance();
    String? token = await pre.getString("token");
    Response response = await dio.delete(
      "https://e-shoppingapi.runasp.net/api/Cart/$ProductId",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return RegistrationModel.FromJson(response.data);
  }
}

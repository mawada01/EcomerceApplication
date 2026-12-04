import 'package:ecomerce/Model/Products_Model.dart';
import 'package:ecomerce/Model/Registration_Model.dart';
import 'package:ecomerce/Service/Ecomerce_Service.dart';
import 'package:flutter/widgets.dart';

class EcomerceProvider extends ChangeNotifier {
  RegistrationModel? RegisterModel;
  ProductsModel? ProductModel;

  AddUser(String name, String phone, String email, String password) async {
    RegisterModel = await EcomerceService.AddnewUser(
      name,
      phone,
      email,
      password,
    );
  }

  LoginUser(String email, String password) async {
    RegisterModel = await EcomerceService.LoginUser(email, password);
  }

  getproducts() async {
    ProductModel = await EcomerceService.Getproducts();
    notifyListeners();
  }

  Addproducts(int ProductId, int Quantity) async {
    RegisterModel = await EcomerceService.Addproducts(ProductId, Quantity);
    notifyListeners();
  }

  GetCart() async {
    RegisterModel = await EcomerceService.GetCart();
    notifyListeners();
  }

  Updateproducts(int Quantity, int ProductId) async {
    RegisterModel = await EcomerceService.Updateproducts(Quantity, ProductId);
    notifyListeners();
  }

  Deleteproducts(int ProductId) async {
    RegisterModel = await EcomerceService.Deleteproducts(ProductId);
    notifyListeners();
  }
}

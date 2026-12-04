import 'package:ecomerce/CustomeWidget/CustomeTextFormField.dart';
import 'package:ecomerce/Provider/Ecomerce_Provider.dart';
import 'package:ecomerce/View/Login_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  var namecontroller = TextEditingController();
  var phonecontroller = TextEditingController();
  var emailcontroller = TextEditingController();
  var passwordcontroller = TextEditingController();
  var key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    EcomerceProvider provider = Provider.of(context);
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: CircleAvatar(
              radius: 30,
              backgroundColor: const Color.fromARGB(255, 172, 159, 207),
              child: Icon(Icons.person, color: Colors.deepPurpleAccent),
            ),
          ),

          Form(
            key: key,
            child: Column(
              children: [
                SizedBox(height: 40),
                Custometextformfield(
                  controller: namecontroller,
                  title: "UserName",
                  preicon: Icon(Icons.person),
                ),
                SizedBox(height: 20),

                Custometextformfield(
                  controller: emailcontroller,
                  title: "Email",
                  preicon: Icon(Icons.email),
                ),

                SizedBox(height: 20),
                Custometextformfield(
                  controller: phonecontroller,
                  title: "Phone",
                  preicon: Icon(Icons.phone),
                ),

                SizedBox(height: 20),
                Custometextformfield(
                  controller: passwordcontroller,
                  title: "Password",
                  preicon: Icon(Icons.password),
                  suficon: Icon(Icons.visibility),
                ),

                SizedBox(height: 20),
                Custometextformfield(
                  controller: passwordcontroller,
                  title: "Confirm Password",
                  preicon: Icon(Icons.password),
                  suficon: Icon(Icons.visibility),
                ),

                SizedBox(
                  width: double.infinity,
                  height: 20,
                  child: ElevatedButton(
                    onPressed: () async {
                      await provider.AddUser(
                        namecontroller.text,
                        emailcontroller.text,
                        phonecontroller.text,
                        passwordcontroller.text,
                      );
                      if (key.currentState!.validate()) {
                        if (provider.RegisterModel!.status == true) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        }
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(provider.RegisterModel!.message),
                        ),
                      );
                    },
                    child: Text(
                      "Register",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurpleAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

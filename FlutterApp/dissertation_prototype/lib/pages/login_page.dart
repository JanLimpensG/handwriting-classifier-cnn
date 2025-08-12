// ignore_for_file: prefer_const_constructors

import 'package:dissertation_prototype/ProgressHUD.dart';
import 'package:dissertation_prototype/api/api_service.dart';
import 'package:dissertation_prototype/model/login_model.dart';
import 'package:dissertation_prototype/pages/two_factor_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final scaffoldkey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globaFormKey = GlobalKey<FormState>();
  bool hidePassword = true;
  late LoginRequestModel requestModel;
  bool isApiCallProccess = false;
  
  @override
  void initState() {
    super.initState();
    requestModel = LoginRequestModel(email: '', password: '');
  }

  @override
  Widget build(BuildContext context) {
    return ProgressHUD(isAsyncCall: isApiCallProccess, child: _udSetup(context));
  }
  @override
  Widget _udSetup(BuildContext context) {
    return Scaffold(
      key: scaffoldkey,
      backgroundColor: Theme.of(context).hintColor,
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Stack(
              children: <Widget>[
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  margin:
                      const EdgeInsets.symmetric(vertical: 85, horizontal: 20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Theme.of(context).primaryColor,
                      boxShadow: [
                        BoxShadow(
                            color: Theme.of(context).hintColor.withOpacity(0.2),
                            offset: const Offset(0, 10),
                            blurRadius: 20)
                      ]),
                  child: Form(
                    key: globaFormKey,
                    child: Column(
                      children: <Widget>[
                        const SizedBox(
                          height: 25,
                        ),
                        Text("Login",
                            style: Theme.of(context).textTheme.headline2),
                        const SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          onSaved: (input) => requestModel.email = input!,
                          validator: (input) => input != null
                              ? !input.contains("@")
                                  ? "Email adress is not valid"
                                  : null
                              : null,
                          decoration: InputDecoration(
                              hintText: "Email address",
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.redAccent.withOpacity(0.2),
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.redAccent,
                                ),
                              ),
                              prefixIcon: Icon(
                                Icons.email,
                                color: Colors.redAccent,
                              )),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          keyboardType: TextInputType.text,
                          onSaved: (input) => requestModel.password = input!,
                          validator: (input) => input != null
                              ? input.length < 5
                                  ? "Password should be more than 5 characters"
                                  : null
                              : null,
                          obscureText: hidePassword,
                          decoration: InputDecoration(
                            hintText: "Password",
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.redAccent.withOpacity(0.2),
                              ),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.redAccent,
                              ),
                            ),
                            prefixIcon: Icon(
                              Icons.lock,
                              color: Colors.redAccent,
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  hidePassword = !hidePassword;
                                });
                              },
                              color: Colors.redAccent.withOpacity(0.4),
                              icon: Icon(hidePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            shape: StadiumBorder(),
                            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 80),
                            backgroundColor: Theme.of(context).hintColor
                          ),
                         onPressed: (){
                          if(validateAndSave()){
                            setState(() {
                              isApiCallProccess = true;
                            });

                            ApiService apiService = new ApiService();
                            apiService.login(requestModel).then((value){
                              setState(() {
                                isApiCallProccess = false;
                              });

                              if(value.token.isNotEmpty){
                                Navigator.push(context, (MaterialPageRoute(builder: ((context) => TwoFactor()))));
                              } else {
                                print(value.error);
                              }
                            });
                            print(requestModel.toJson());
                          }
                         },
                         child: const Text('Login', style: TextStyle(color: Colors.white),)),
                      ],
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  bool validateAndSave() {
    final form = globaFormKey.currentState;
    if(form!.validate()) {
      form.save();
      return true;
    }
    return false;
  }
}

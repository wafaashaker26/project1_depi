import 'package:flutter/material.dart';
import 'package:task11/sign_up.dart';

import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  bool isHidden = true;

  @override
  void dispose(){
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              spacing: 20,
              children: [
                SizedBox(height: 23,),
                Image(image: AssetImage("assets/images/freed.png")),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    label: Text("Enter Email"),
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Your Email";
                    } else if (!RegExp(
                      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                    ).hasMatch(value)) {
                      return "Email is not valid";
                    }
                    return null; // valid
                  },

                ),
                TextFormField(
                  controller: passwordController,
                  obscureText: isHidden?true :  false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    label: Text("Enter Password"),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon:IconButton(onPressed: (){
                      setState(() {
                        isHidden =! isHidden;
                      });
                      print(isHidden);
                    }, icon: !isHidden ?  Icon(Icons.visibility): Icon(Icons.visibility_off)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Password";
                    }
                    if(value.length<8 )
                      {
                        return "Password must be greater than or equal 8";
                      }
                    return null;
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Forget Password",
                      style: TextStyle(color: Colors.redAccent[200],fontSize: 17,fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                MaterialButton(
                    onPressed: () {
                      if(formKey.currentState!.validate()){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                      }
                      else
                        {
                          print("Null");
                        }
                    },
                    minWidth: double.maxFinite,
                    color: Colors.redAccent,
                    shape: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.redAccent)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("Login",style: TextStyle(color: Colors.white,fontSize: 25),),
                    )
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account",style: TextStyle(fontSize: 18),),
                    TextButton(onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignUp(),));
                    }, child: Text("Sign Up",style: TextStyle(color: Colors.redAccent,fontSize: 18,fontWeight: FontWeight.bold),))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

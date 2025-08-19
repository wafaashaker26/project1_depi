import 'package:flutter/material.dart';
import 'package:task11/login_screen.dart';
import 'home_screen.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  var emailController = TextEditingController();
  var nameController = TextEditingController();
  var phoneController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  bool isHidden = true;

  @override
  void dispose(){
    super.dispose();
    emailController.dispose();
    nameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: SingleChildScrollView(
              child: Column(
                spacing: 15,
                children: [
                  SizedBox(height: 10,),
                  Image(image: AssetImage("assets/images/freed.png")),
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text("Enter Name"),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Name";
                      }
                      return null; // valid
                    },
              
                  ),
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
                    controller: phoneController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text("Phone Number"),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Phone";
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
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: isHidden?true :  false,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text("Confirm Password"),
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
                      if (value != passwordController.text) {
                        return "Passwords do not match";
                      }
                      return null;
                    },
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
                        padding: const EdgeInsets.all(13.0),
                        child: Text("Create Account",style: TextStyle(color: Colors.white,fontSize: 22),),
                      )
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account?",style: TextStyle(fontSize: 18),),
                      TextButton(onPressed: (){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                      }, child: Text("Login",style: TextStyle(color: Colors.redAccent,fontSize: 18,fontWeight: FontWeight.bold),))
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

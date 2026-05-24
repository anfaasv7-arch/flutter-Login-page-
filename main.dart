import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Page',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Login Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  var emailText = TextEditingController();
  var passText = TextEditingController();
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        
        title: Text(widget.title),
        foregroundColor: Colors.white,
        backgroundColor: Colors.greenAccent,
      ),
      body:Center(
        child: Container(
          height:300,
          width:300,
          child: Column(
            children: [
              TextField(
                controller: emailText,
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon: Icon(Icons.email),
                  focusedBorder:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.redAccent,
                    width:2)
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.greenAccent,
                    width:2)
                  )
                )
                ),
          
                  SizedBox(height: 20,),
          
                  TextField(
                    controller: passText,
                      obscureText: _isObscured,
                      obscuringCharacter: "*",
                    decoration:InputDecoration(
                      hintText: "password",
                      suffixIcon: IconButton(
                        icon: Icon(Icons.remove_red_eye),
                        onPressed: (){
                          setState(() {
                            _isObscured = !_isObscured;
                          });
                        },
                      ),
                      focusedBorder:OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:BorderSide(color:Colors.redAccent,
                        width:2)
                      ),
                        enabledBorder:OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.greenAccent,
                          width:2
                           ) )
                    ),
                    ),
                    SizedBox(height: 20,),
                    ElevatedButton(onPressed: (){
                      print("Email: ${emailText.text}");
                      print("Password: ${passText.text}");
                    }, child: Text("Login"))
            ],
          
          
          ),
        ),
      
      ),
      );
      
  }
}

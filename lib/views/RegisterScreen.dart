import 'package:flutter/material.dart';

class RegScreen extends StatefulWidget {
  const RegScreen({Key? key}) : super(key: key);

  @override
  State<RegScreen> createState() => _RegScreenState();
}

class _RegScreenState extends State<RegScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneOrGmailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController usuario = TextEditingController();
  int currentStep = 0;
  final int totalSteps = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      //thanks for watching
      children: [
        Container(
          height: double.infinity,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
              Color.fromARGB(179, 2, 2, 91),
              Color(0xff281537),
            ]),
          ),
          // 'Create New\n Instructor',
          child: const Padding(
            padding: EdgeInsets.only(top: 40.0, left: 22),
            child: Text(
              'Create New Instructor',
              style: TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 100.0),
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40), topRight: Radius.circular(40)),
              color: Colors.white,
            ),
            height: double.infinity,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.only(left: 18.0, right: 18),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stepper(
                      currentStep: currentStep,
                      onStepContinue: () {
                        setState(() {
                          if (currentStep < totalSteps - 1) {
                            currentStep++;
                          }
                        });
                      },
                      onStepCancel: () {
                        setState(() {
                          if (currentStep > 0) {
                            currentStep--;
                          }
                        });
                      },
                      steps: [
                        Step(
                          title: Text('Datos del Instructor'),
                          content: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextField(
                                controller: fullNameController,
                                decoration: InputDecoration(
                                  suffixIcon: Icon(
                                    Icons.check,
                                    color: Colors.grey,
                                  ),
                                  labelText: 'Full Name',
                                  labelStyle: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(179, 2, 2, 91),
                                  ),
                                ),
                              ),
                              TextField(
                                controller: fullNameController,
                                decoration: InputDecoration(
                                  suffixIcon: Icon(
                                    Icons.check,
                                    color: Colors.grey,
                                  ),
                                  labelText: 'Full Name',
                                  labelStyle: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(179, 2, 2, 91),
                                  ),
                                ),
                              ),
                              TextField(
                                controller: fullNameController,
                                decoration: InputDecoration(
                                  suffixIcon: Icon(
                                    Icons.check,
                                    color: Colors.grey,
                                  ),
                                  labelText: 'Full Name',
                                  labelStyle: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(179, 2, 2, 91),
                                  ),
                                ),
                              ),
                              TextField(
                                controller: fullNameController,
                                decoration: InputDecoration(
                                  suffixIcon: Icon(
                                    Icons.check,
                                    color: Colors.grey,
                                  ),
                                  labelText: 'Full Name',
                                  labelStyle: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(179, 2, 2, 91),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Step(
                          title: Text('Datos de Contacto'),
                          content: TextField(
                            controller: phoneOrGmailController,
                            decoration: InputDecoration(
                              suffixIcon: Icon(
                                Icons.check,
                                color: Colors.grey,
                              ),
                              labelText: 'Phone or Gmail',
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(179, 2, 2, 91),
                              ),
                            ),
                          ),
                        ),
                        Step(
                          title: Text('Denominacionales'),
                          content: TextField(
                            controller: passwordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              suffixIcon: Icon(
                                Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              labelText: 'Password',
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(179, 2, 2, 91),
                              ),
                            ),
                          ),
                        ),
                        Step(
                          title: Text('Datos del Discipulos'),
                          content: TextField(
                            controller: confirmPasswordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              suffixIcon: Icon(
                                Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              labelText: 'Confirm Password',
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(179, 2, 2, 91),
                              ),
                            ),
                          ),
                        ),
                        Step(
                          title: Text('Finalizado'),
                          content: TextField(
                            // controller: confirmPasswordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              suffixIcon: Icon(
                                Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              labelText: 'Confirm Password',
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(179, 2, 2, 91),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // const SizedBox(height: 10),
                    /* const TextField(
                    decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.check,
                          color: Colors.grey,
                        ),
                        label: Text(
                          'Full Name',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(179, 2, 2, 91),
                          ),
                        )),
                  ),
                  const TextField(
                    decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.check,
                          color: Colors.grey,
                        ),
                        label: Text(
                          'Phone or Gmail',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(179, 2, 2, 91),
                          ),
                        )),
                  ),
                  const TextField(
                    decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        label: Text(
                          'Password',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(179, 2, 2, 91),
                          ),
                        )),
                  ),
                  const TextField(
                    // controller: ,
                    decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        label: Text(
                          'Conform Password',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(179, 2, 2, 91),
                          ),
                        )),
                  ),
                  const SizedBox(
                    height: 10,
                  ),*/
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                        height: 55,
                        width: 300,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(colors: [
                            Color.fromARGB(179, 2, 2, 91),
                            Color(0xff281537),
                          ]),
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            // login(usuario.text.toString(), password.text.toString());
                          },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                              Colors.transparent,
                            ),
                            overlayColor: MaterialStateProperty.all<Color>(
                              Colors.transparent,
                            ),
                            foregroundColor: MaterialStateProperty.all<Color>(
                              Colors.white,
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              'REGISTER',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Color.fromARGB(255, 255, 255, 255)),
                            ),
                          ),
                        )
                        ),
                    /* const SizedBox(height: 80,),
                      const Align(
                        alignment: Alignment.bottomRight,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text("Don't have account?",style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey
                            ),),
                            Text("Sign up",style: TextStyle(///done login page
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                                color: Colors.black
                            ),),
                          ],
                        ),
                      )*/
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    ));
  }
}

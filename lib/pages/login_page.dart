import 'package:keyo/widgets/mychekbox_widget.dart';
import 'package:keyo/widgets/textfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _gap10 = SizedBox(height: 10);
  final _gap15 = SizedBox(height: 15);
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0x00131313),

      body: Form(
        child: SafeArea(
          child: Padding(
            padding: const .all(20),
            child: Column(
              mainAxisAlignment: .spaceEvenly,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Column(
                            children: [
                              Text(
                                "Welcome Back",
                                style: TextStyle(
                                  color: Color(0xFFDEDEDE),
                                  fontSize: .tryParse("30"),
                                  fontWeight: .w600,
                                ),
                              ),
                              _gap10,
                              Padding(
                                padding: const EdgeInsets.only(left: 1),
                                child: Text(
                                  "Sign in to keep your fleet moving",
                                  style: TextStyle(
                                    color: Color(0xFFDEDEDE),
                                    fontSize: .tryParse("14"),
                                  ),
                                ),
                              ),
                              _gap15,
                            ],
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          SizedBox(
                            height: 60,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "Email Address",
                            style: TextStyle(
                              color: Color(0xFFDEDEDE),
                              fontSize: .tryParse("14"),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          MyTextField(
                            hintText: "Email",
                          ),

                          _gap15,
                          Text(
                            "Password",
                            style: TextStyle(
                              color: Color(0xFFDEDEDE),
                              fontSize: .tryParse("14"),
                            ),
                          ),
                          _gap10,
                          MyTextField(
                            hintText: "********",
                            isObscure: true,
                            inputIcon: const Icon(
                              Icons.remove_red_eye_outlined,
                            ),
                          ),

                          _gap10,

                          Row(
                            children: [
                              MyCheckbox(
                                rememberMe: _rememberMe,
                                onChanged: (value) {
                                  setState(() {
                                    _rememberMe = value;
                                  });
                                },
                              ),
                              Text(
                                "Remember me",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Color(0xFFDEDEDE),
                                ),
                              ),
                            ],
                          ),

                          _gap15,
                        ],
                      ),
                      SizedBox(
                        width: .infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF68A4EC),
                            foregroundColor: Color(0xFF101C2D),
                            shape: RoundedRectangleBorder(
                              borderRadius: .circular(12),
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .w800,
                              color: Color(0xFF101C2D),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

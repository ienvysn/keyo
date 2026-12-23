import 'package:keyo/pages/dashboard_page.dart';
import 'package:keyo/utils/app_snackbar.dart';
import 'package:keyo/widgets/blue_button_widget.dart';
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

  static const Color _backgroundColor = Color(0xFF131313);
  static const Color _textColor = Color(0xFFDEDEDE);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: Form(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                                  color: _textColor,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              _gap10,
                              Padding(
                                padding: const EdgeInsets.only(left: 1),
                                child: Text(
                                  "Sign in to keep your fleet moving",
                                  style: TextStyle(
                                    color: _textColor,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              _gap15,
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 60,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Email Address",
                            style: TextStyle(
                              color: _textColor,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const MyTextField(
                            hintText: "Email",
                          ),
                          _gap15,
                          Text(
                            "Password",
                            style: TextStyle(
                              color: _textColor,
                              fontSize: 14,
                            ),
                          ),
                          _gap10,
                          const MyTextField(
                            hintText: "********",
                            isObscure: true,
                            inputIcon: Icon(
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
                                  color: _textColor,
                                ),
                              ),
                            ],
                          ),
                          _gap15,
                        ],
                      ),
                      BlueButton(
                        lable: "Sign In",
                        onPressed: () {
                          AppSnackbar.show(
                            context,
                            title: 'Welcome back',
                            message: 'Signing you in...',
                            type: SnackbarType.success,
                          );
                          Future.delayed(const Duration(milliseconds: 800), () {
                            if (!context.mounted) return;
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const DashboardPage(),
                              ),
                            );
                          });
                        },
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

import 'package:keyo/pages/dashboard_page.dart';
import 'package:keyo/theme/app_colors.dart';
import 'package:keyo/utils/app_snackbar.dart';
import 'package:keyo/utils/credential_storage.dart';
import 'package:keyo/widgets/blue_button_widget.dart';
import 'package:keyo/widgets/my_checkbox_widget.dart';
import 'package:keyo/widgets/textfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _credentialStorage = CredentialStorage();
  final _gap10 = SizedBox(height: 10);
  final _gap15 = SizedBox(height: 15);
  bool _rememberMe = false;

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    final credentials = await _credentialStorage.loadCredentials();
    if (!mounted || credentials == null) return;
    setState(() {
      _rememberMe = true;
      _emailController.text = credentials.email;
      _passwordController.text = credentials.password;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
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
                                  color: AppColors.textPrimary,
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
                                    color: AppColors.textPrimary,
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
                              color: AppColors.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          MyTextField(
                            controller: _emailController,
                            hintText: "Email",
                            validationMessage: 'Please enter your email',
                          ),
                          _gap15,
                          Text(
                            "Password",
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                          _gap10,
                          MyTextField(
                            controller: _passwordController,
                            hintText: "********",
                            isObscure: true,
                            validationMessage: 'Please enter your password',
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
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          _gap15,
                        ],
                      ),
                      BlueButton(
                        lable: "Sign In",
                        onPressed: () async {
                          if (_rememberMe) {
                            await _credentialStorage.saveCredentials(
                              email: _emailController.text,
                              password: _passwordController.text,
                            );
                          } else {
                            await _credentialStorage.clearCredentials();
                          }
                          if (!context.mounted) return;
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

import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class LoginPages extends StatefulWidget {
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPagesState();
}

class _LoginPagesState extends State<LoginPages> {

  final _formkey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final bool _obscurePassword = true;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/Gunung.jpeg",
            fit: BoxFit.cover,
            alignment: const Alignment(0, .25),
          ),
          Container(
            color: kWhite.withValues(alpha: .18),
          ),
          LayoutBuilder(
            builder: (context, constraints) => ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                children: [
                  //Header Text
                  Expanded(
                    child: Center(
                      child: Text(
                        "Travia",
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: kWhite,
                          letterSpacing: 1.2,
                          shadows: [
                            Shadow(
                              color: KBlack54,
                              blurRadius: 14,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.fromLTRB(16, 24, 16, 16),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: kWhite,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: EdgeInsets.fromLTRB(16, 24, 16, 24),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 440),
                        child: Form(
                          key: _formkey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text("Masuk", 
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 24,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text("Lanjutkan Perjalananmu",
                                style: TextStyle(
                                  color: KBlack54,
                                ),
                              ),
                              const SizedBox(height: 16),
                              //label Email
                              Text("Email", 
                              style: TextStyle(fontWeight: FontWeight.w600)
                              ),
                              const SizedBox(height: 8),
                              //Input Email
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autofillHints: [AutofillHints.email],
                              decoration: InputDecoration(
                                hint: Text("nama@mail.com"),
                                icon: Icon(Icons.mail_outline_outlined),
                              ),
                            ),
                            const SizedBox(height: 12),
                              //label Password
                              Text("Password",
                              style: TextStyle(fontWeight: FontWeight.w400),
                              ),
                              const SizedBox(height: 8),
                              // Input Password
                              TextFormField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.next,
                                autofillHints: [AutofillHints.password],
                                decoration: InputDecoration(
                                  hint: Text("Masukkan kata sandi"),
                                  icon: Icon(Icons.lock_outline_rounded),
                                ),
                              ),
                              const SizedBox(height: 12),
                              // label lupa password
                                Align(
                                  alignment: AlignmentGeometry.centerRight,
                                  child: TextButton(
                                    onPressed: () {},
                                    child: Text("Lupa kata sandi?"),
                                  ),
                                ),
                                SizedBox(height: 12),
                                // Button Masuk
                                SizedBox(
                                  height: 54,
                                  child: FilledButton(
                                    onPressed: () {
                                      Navigator.pushNamed(context, '/home');
                                    },
                                    style: FilledButton.styleFrom(
                                      backgroundColor: kPrimary,
                                      foregroundColor: kWhite,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Masuk",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 16),
                                // label daftar
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text("Belum punya akun?"),
                                    TextButton(
                                      onPressed: () {}, 
                                      child: Text("Daftar"),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
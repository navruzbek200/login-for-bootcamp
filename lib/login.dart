import 'package:flutter/material.dart';
import 'widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final emailF = FocusNode();
  final passF = FocusNode();

  bool isLogin = true;
  bool obscure = true;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    emailF.addListener(() => setState(() {}));
    passF.addListener(() => setState(() {}));
    emailC.addListener(() => setState(() {}));
    passC.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    emailC.dispose();
    passC.dispose();
    emailF.dispose();
    passF.dispose();
    super.dispose();
  }

  Future<void> onSubmit() async {
    FocusScope.of(context).unfocus();
    setState(() => loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AppVignetteBackground(),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 430),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // back arrow
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.arrow_back_ios_new_rounded),
                          color: AppColors.purple,
                        ),
                      ),
                      const SizedBox(height: 10),

                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SegmentedPill(
                              leftText: "Log in",
                              rightText: "Register",
                              leftSelected: isLogin,
                              onChanged: (v) => setState(() => isLogin = v),
                            ),
                            const SizedBox(height: 18),

                            const FieldLabel("Email address"),
                            const SizedBox(height: 8),
                            GlassTextField(
                              controller: emailC,
                              focusNode: emailF,
                              hintText: "you@example.com",
                              trailing: emailC.text.isEmpty
                                  ? null
                                  : IconSquare(
                                icon: Icons.close_rounded,
                                onTap: () => emailC.clear(),
                              ),
                            ),

                            const SizedBox(height: 16),
                            const FieldLabel("Password"),
                            const SizedBox(height: 8),
                            GlassTextField(
                              controller: passC,
                              focusNode: passF,
                              hintText: "Your password",
                              obscureText: obscure,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (passC.text.isNotEmpty) ...[
                                    IconSquare(
                                      icon: Icons.close_rounded,
                                      onTap: () => passC.clear(),
                                    ),
                                    const SizedBox(width: 10),
                                  ],
                                  IconSquare(
                                    icon: obscure
                                        ? Icons.visibility_off_rounded
                                        : Icons.visibility_rounded,
                                    onTap: () => setState(() => obscure = !obscure),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 18),
                            PrimaryPurpleButton(
                              text: "Sign In",
                              loading: loading,
                              onTap: loading ? null : onSubmit,
                            ),

                            const SizedBox(height: 14),
                            Center(
                              child: TextButton(
                                onPressed: () {},
                                child: const Text(
                                  "Forgot password",
                                  style: TextStyle(
                                    color: AppColors.purple,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 8),
                            Opacity(
                              opacity: 0.55,
                              child: Column(
                                children: const [
                                  Text("Sign in with", style: TextStyle(fontSize: 12)),
                                  SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SocialSquare(icon: Icons.apple),
                                      SizedBox(width: 12),
                                      SocialSquare(icon: Icons.facebook),
                                      SizedBox(width: 12),
                                      SocialSquare(icon: Icons.close_rounded), // X logo o‘rniga
                                    ],
                                  ),
                                  SizedBox(height: 6),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

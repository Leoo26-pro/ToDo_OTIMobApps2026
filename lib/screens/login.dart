import 'package:flutter/material.dart';
import 'package:oprec_mob/theme.dart';
import 'package:oprec_mob/widgets/background.dart';
import 'package:oprec_mob/screens/register.dart';
import 'package:oprec_mob/screens/dashboard.dart';
import 'package:oprec_mob/services/services.dart';

class LoginScreen extends StatefulWidget {
    const LoginScreen({super.key});

    @override
    State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    bool _obscurePassword = true;

    @override
    void dispose() {
        _emailController.dispose();
        _passwordController.dispose();
        super.dispose();
    }

    Future<void> _handleLogin() async {
        final res = await ApiService.login(
            _emailController.text.trim(),
            _passwordController.text,
        );
        if (!mounted) return;
        if (res['statusCode'] == 200) {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardScreen()),
            );
        } else {
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(res['data']['message'] ?? 'Login gagal')),
            );
        }
    }

    @override
    Widget build(BuildContext context) {
        return Background(
            child: Center(
                child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 24),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                            // Teks Masuk
                            const Text(
                                'Masuk',
                                style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: ColorPalette.textBlack,
                                ),
                            ),
                            const SizedBox(height: 6),

                            //teks belum punya akun
                            Row(
                                children: [
                                    const Text(
                                        'Belum punya akun? ',
                                        style: TextStyle(color: ColorPalette.textBlack, fontSize: 14),
                                    ),
                                    GestureDetector(
                                        onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(builder: (_) => const RegisterScreen()),
                                            );
                                        },
                                        child: const Text(
                                            'Buat',
                                            style: TextStyle(
                                                color: ColorPalette.link,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                            ),
                                        ),
                                    ),
                                ],
                            ),
                            const SizedBox(height: 24),

                            // Input Email
                            SizedBox(
                                height: 52,
                                child: TextField(
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: const InputDecoration(
                                        hintText: 'Alamat email',
                                    ),
                                ),
                            ),
                            const SizedBox(height: 16),

                            //input password
                            SizedBox(
                                height: 52,
                                child: TextField(
                                    controller: _passwordController,
                                    obscureText: _obscurePassword,
                                    decoration: InputDecoration(
                                        hintText: 'Password',
                                        suffixIcon: IconButton(
                                            icon: Icon(
                                                _obscurePassword
                                                    ? Icons.visibility_off_outlined
                                                    : Icons.visibility_outlined,
                                                color: ColorPalette.textMuted,
                                            ),
                                            onPressed: () {
                                                setState(() => _obscurePassword = !_obscurePassword);
                                            },
                                        ),
                                    ),
                                ),
                            ),
                            const SizedBox(height: 12),

                            // lupa password
                            GestureDetector(
                                onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Fitur Lupa Password')),
                                    );
                                },
                                child: const Text(
                                    'Lupa Password?',
                                    style: TextStyle(
                                        color: ColorPalette.link,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                    ),
                                ),
                            ),
                            const SizedBox(height: 20),

                            //tombol masuk
                            Align(
                                alignment: Alignment.centerRight,
                                child: SizedBox(
                                    width: 120,
                                    height: 44,
                                    child: ElevatedButton(
                                        onPressed: _handleLogin,
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor: ColorPalette.primary,
                                            foregroundColor: ColorPalette.white,
                                            elevation: 0,
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(25),
                                            ),
                                        ),
                                        child: const Text(
                                            'Masuk',
                                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                                        ),  
                                    ),
                                ),
                            ),
                        ],
                    ),
                ),
            ),
        );
    }
    
}
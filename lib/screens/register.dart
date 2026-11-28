import 'package:flutter/material.dart';
import 'package:oprec_mob/theme.dart';
import 'package:oprec_mob/widgets/background.dart';
import 'package:oprec_mob/services/services.dart';

class RegisterScreen extends StatefulWidget {
    const RegisterScreen({super.key});

    @override
    State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
    final _nameController = TextEditingController();
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    final _confirmPasswordController = TextEditingController();
    bool _obscurePassword = true;
    bool _obscureConfirm = true;

    @override
    void dispose() {
        _nameController.dispose();
        _emailController.dispose();
        _passwordController.dispose();
        _confirmPasswordController.dispose();
        super.dispose();
    }

    Future<void> _handleRegister() async {
        print('TOMBOL BUAT DITEKAN!');
        try {
            final res = await ApiService.register(
                _nameController.text.trim(), // Pastikan sesuai nama controller namamu
                _emailController.text.trim(),
                _passwordController.text,
            );
            print('RESPON SERVER: $res');
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(res['data']['message'] ?? 'Selesai')),
            );
            if (res['statusCode'] == 201) {
                Navigator.pop(context);
            }
        } catch (e) {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Gagal terhubung ke server: $e')),
            );
        }
    } 

    @override
    Widget build(BuildContext context) {
        return Background(
            flipCircles: false,
            child: Column(
                children: [
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                            padding: const EdgeInsets.only(left: 16, top: 8),
                            child: IconButton(
                                icon: const Icon(Icons.arrow_back, color: ColorPalette.textBlack),
                                onPressed: () => Navigator.pop(context),
                            ),
                        ),
                    ),
                    Expanded(
                        child: Center(
                            child: SingleChildScrollView(
                                padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 12),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [

                                        //teks buat
                                        const Text(
                                            'Buat',
                                            style: TextStyle(
                                                fontSize: 28,
                                                fontWeight: FontWeight.bold,
                                                color: ColorPalette.textBlack,
                                            ),
                                        ),
                                        const SizedBox(height: 6),

                                        //Teks sudah punya akun
                                        Row(
                                            children: [
                                                const Text(
                                                    'Sudah punya akun? ',
                                                    style: TextStyle(color: ColorPalette.textBlack, fontSize: 14),
                                                ),
                                                GestureDetector(
                                                    onTap: () => Navigator.pop(context),
                                                    child: const Text(
                                                        'Masuk',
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

                                        //input nama
                                        SizedBox(
                                            height: 52,
                                            child: TextField(
                                                controller: _nameController,
                                                decoration: const InputDecoration(hintText: 'Nama'),
                                            ),
                                        ),
                                        const SizedBox(height: 16),

                                        //input email
                                        SizedBox(
                                            height: 52,
                                            child: TextField(
                                                controller: _emailController,
                                                keyboardType: TextInputType.emailAddress,
                                                decoration: const InputDecoration(hintText: 'Alamat email'),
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
                                        const SizedBox(height: 16),

                                        //konfirmasi password
                                        SizedBox(
                                            height: 52,
                                            child: TextField(
                                                controller: _confirmPasswordController,
                                                obscureText: _obscureConfirm,
                                                decoration: InputDecoration(
                                                    hintText: 'Konfirmasi Password',
                                                    suffixIcon: IconButton(
                                                        icon: Icon(
                                                            _obscureConfirm
                                                                ? Icons.visibility_off_outlined
                                                                : Icons.visibility_outlined,
                                                            color: ColorPalette.textMuted,
                                                        ),
                                                        onPressed: () {
                                                            setState(() => _obscureConfirm = !_obscureConfirm);
                                                        },
                                                    ),
                                                ),
                                            ),
                                        ),
                                        const SizedBox(height: 24),

                                        //tombol buat
                                        Align(
                                            alignment: Alignment.centerRight,
                                            child: SizedBox(
                                                width: 120,
                                                height: 44,
                                                child: ElevatedButton(
                                                    onPressed: _handleRegister,
                                                    style: ElevatedButton.styleFrom(
                                                        backgroundColor: ColorPalette.primary,
                                                        foregroundColor: ColorPalette.white,
                                                        elevation: 0,
                                                        shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(25),
                                                        ),
                                                    ),
                                                    child: const Text(
                                                        'Buat',
                                                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                                                    ),
                                                ),
                                            ),
                                        ),
                                    ],
                                ),
                            ),
                        ),
                    ),
                ],
            ),
        );
    }
}
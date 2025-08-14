import 'package:flutter/material.dart';
import 'package:submission6/widgets/custom_nav_bar.dart';
import 'package:submission6/widgets/custom_text.dart';
import 'package:submission6/widgets/screen_title.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomNavBar(),
              SizedBox(height: 16),
              ScreenTitle(
                title: 'Register',
                subTitle: 'And start taking notes',
              ),
              SizedBox(height: 32),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomRegularText(text: 'Full Name'),
                    SizedBox(height: 8),
                    TextFormField(
                      decoration: InputDecoration(
                        hint: Text('Example: John Doe'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),

                    CustomRegularText(text: 'Email Address'),
                    SizedBox(height: 8),
                    TextFormField(
                      decoration: InputDecoration(
                        hint: Text('Example: johndoe@gmail.com'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    CustomRegularText(text: 'Password'),
                    SizedBox(height: 12),
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hint: Text('********'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    SizedBox(height: 22, width: 155),
                    SizedBox(height: 40),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF394675),
                              fixedSize: Size.fromHeight(46),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {},
                            child: Text(
                              'Register',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                alignment: Alignment.center,
                height: 52,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: CustomRegularText(
                    text: 'Already have an account? Login here',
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

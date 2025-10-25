import 'package:flutter/material.dart'; 
import 'package:google_fonts/google_fonts.dart';

class WelcomeYouPage extends StatelessWidget {
  const WelcomeYouPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                                                                                                            //Welcome, Cynthia
              Text(
                'Welcome',
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),

                                                                                                            // Sub-t
              Text(
                'Start by entering your phone number to continue',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 30),

                                                                                                          // Phone number portion
              Text(
                'Phone Number',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '+234 800 000 0000',
                  hintStyle: GoogleFonts.inter(color: Colors.grey[500]),
                  contentPadding: const EdgeInsets.symmetric(
                      vertical: 16.0, horizontal: 12.0),
                  filled: true,
                  fillColor: Colors.grey.shade200,                                                      //fill
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade200),                               //fill
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade200),                               //seamless
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade400, width: 1.2),
                  ),
                ),
              ),
              const SizedBox(height: 25),

                                                                                                        // ContinueButton
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade600,                              //I think shade700 is better, but 600 is closer to sample
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Continue',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

                                                                                                // T & P Policy
              Center(
                child: Text.rich(
                  TextSpan(
                    text: 'By continuing, you agree to our ',
                    style:
                        GoogleFonts.inter(fontSize: 13, color: Colors.black54),
                    children: [
                      TextSpan(
                        text: 'Terms & Privacy Policy',
                        style: GoogleFonts.inter(
                          color: Colors.blueAccent,                                           //this simulates the hyperlink
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.underline,                                
                          decorationColor: Colors.blueAccent,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


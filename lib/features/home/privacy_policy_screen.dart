import 'dart:ui';
import 'package:flutter/material.dart';

import '../../widgets/gradient_background.dart';


class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [

              /// AppBar
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [

                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),

                    const SizedBox(width: 10),

                    const Text(
                      "Privacy Policy",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                  ],
                ),
              ),

              /// Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    padding: const EdgeInsets.all(20),

                    child: const SingleChildScrollView(
                      child: Text(
                        '''
Privacy Policy for Dua App (Islamic Khazana)

Effective Date: [Add Date]

Thank you for using our Dua App. Your privacy is important to us, and we are committed to protecting it. This Privacy Policy explains how our application handles user information.

---

1.⁠ ⁠Information Collection

Our app is designed with privacy in mind.

•⁠  ⁠We do not collect any personal information from users.
•⁠  ⁠We do not require account registration.
•⁠  ⁠We do not track, store, or share any user data.

---

2.⁠ ⁠Offline Usage

This app works completely offline.
All content including:

•⁠  ⁠99 Names of Allah
•⁠  ⁠Wazu (Ablution) method
•⁠  ⁠Duas and Islamic guidance

is stored داخل the app and does not require internet access.

---

3.⁠ ⁠Third-Party Services

We do not use any third-party services or SDKs, including:

•⁠  ⁠No Google AdMob
•⁠  ⁠No analytics tools
•⁠  ⁠No external APIs

---

4.⁠ ⁠Advertisements

This app contains no advertisements.

---

5.⁠ ⁠Data Sharing

Since we do not collect any data:

•⁠  ⁠We do not share any user information with anyone.

---

6.⁠ ⁠Security

Because no data is collected or stored, there is no risk of user data leakage from our app.

---

7.⁠ ⁠Children’s Privacy

Our app is safe for all age groups, including children, because:

•⁠  ⁠No personal data is collected
•⁠  ⁠No online interaction is required

---

8.⁠ ⁠Changes to This Policy

We may update this Privacy Policy in the future. Any changes will be reflected داخل the app or on the Google Play listing.

---

9.⁠ ⁠Contact Us

If you have any questions or concerns about this Privacy Policy, you can contact us at our Gmail



---

Summary

•⁠  ⁠No Data Collection
•⁠  ⁠No Ads
•⁠  ⁠No Third-Party SDKs
•⁠  ⁠Fully Offline App


This Privacy Policy is fully compliant with Google Play Developer Policies and ensures complete user privacy.
''',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          height: 1.6,
                        ),
                      ),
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
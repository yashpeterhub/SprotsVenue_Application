import 'package:application/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Privacy Policy',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'Last Updated: Jan 2026',
              style: TextStyle(color: AppColors.textSec(context)),
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              '1. Introduction',
              'Welcome to OnlyTurf. We respect your privacy and are committed to protecting your personal data. This privacy policy explains how we collect, use, and safeguard your information when you use our sports venue booking application.',
            ),
            _buildSection(
              context,
              '2. Data We Collect',
              '- Contact Information: Name, email address, phone number.\n'
                  '- Usage Data: Booking history, app interactions, search preferences.\n'
                  '- Location Data: Your city preference and GPS location (when permitted) to show nearby venues.\n'
                  '- Payment Data: Payment is processed securely through Cashfree; we do not store card details.',
            ),
            _buildSection(
              context,
              '3. How We Use Your Data',
              'We use your data to:\n'
                  '- Process and manage your venue bookings.\n'
                  '- Personalize your experience with relevant venue recommendations.\n'
                  '- Send booking confirmations and reminders.\n'
                  '- Improve our services based on anonymized usage analytics.\n'
                  '- Communicate important updates about your account.',
            ),
            _buildSection(
              context,
              '4. Data Security',
              'We implement industry-standard security measures including encryption and secure protocols (HTTPS/TLS) to prevent your personal data from being accidentally lost, used, or accessed in an unauthorized way. All authentication is handled through Supabase with row-level security.',
            ),
            _buildSection(
              context,
              '5. Third-Party Services',
              'We use the following third-party services:\n'
                  '- Supabase: Authentication and secure data storage.\n'
                  '- Cashfree: Payment processing (PCI-DSS compliant).\n'
                  '- Google Maps: Location and geocoding services.\n\n'
                  'Each service has their own privacy policies governing data handling.',
            ),
            _buildSection(
              context,
              '6. Data Retention',
              'We retain your personal data only for as long as necessary to fulfill the purposes outlined in this policy. Booking records are kept for accounting and dispute resolution purposes. You may request deletion of your account at any time.',
            ),
            _buildSection(
              context,
              '7. Your Rights',
              'You have the right to:\n'
                  '- Access your personal data stored with us.\n'
                  '- Correct inaccurate data through the Edit Profile screen.\n'
                  '- Request deletion of your account and associated data.\n'
                  '- Opt out of promotional notifications through Settings.\n'
                  '- Withdraw consent for location access at any time.',
            ),
            _buildSection(
              context,
              '8. Notifications',
              'We may send push notifications about booking reminders and venue recommendations. You can disable these at any time through the app Settings or your device notification preferences.',
            ),
            _buildSection(
              context,
              '9. Contact Us',
              'If you have any questions about this privacy policy or wish to exercise your data rights, please contact us at hello@onlyturf.in.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textMain(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: AppColors.textSec(context),
            ),
          ),
        ],
      ),
    );
  }
}

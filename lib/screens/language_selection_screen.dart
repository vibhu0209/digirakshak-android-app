import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({Key? key}) : super(key: key);

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String? _selectedLanguageCode;
  bool _isButtonEnabled = false;

  // Language list matching the Android app
  final List<Language> _languages = [
    Language(code: 'en', name: 'English', nativeName: 'English'),
    Language(code: 'hi', name: 'Hindi', nativeName: 'हिंदी'),
    Language(code: 'pa', name: 'Punjabi', nativeName: 'ਪੰਜਾਬੀ'),
    Language(code: 'ta', name: 'Tamil', nativeName: 'தமிழ்'),
    Language(code: 'te', name: 'Telugu', nativeName: 'తెలుగు'),
    Language(code: 'kn', name: 'Kannada', nativeName: 'ಕನ್ನಡ'),
    Language(code: 'ml', name: 'Malayalam', nativeName: 'മലയാളം'),
    Language(code: 'bn', name: 'Bengali', nativeName: 'বাংলা'),
    Language(code: 'gu', name: 'Gujarati', nativeName: 'ગુજરાતી'),
    Language(code: 'bh', name: 'Bhojpuri', nativeName: 'भोजपुरी'),
    Language(code: 'hr', name: 'Haryanvi', nativeName: 'हरियाणवी'),
    Language(code: 'mr', name: 'Marathi', nativeName: 'मराठी'),
    Language(code: 'or', name: 'Odia', nativeName: 'ଓଡ଼ିଆ'),
    Language(code: 'as', name: 'Assamese', nativeName: 'অসমীয়া'),
    Language(code: 'ur', name: 'Urdu', nativeName: 'اردو'),
    Language(code: 'sa', name: 'Sanskrit', nativeName: 'संस्कृतम्'),
    Language(code: 'kok', name: 'Konkani', nativeName: 'कोंकणी'),
    Language(code: 'mni', name: 'Manipuri', nativeName: 'ꯃꯤꯇꯩꯂꯣꯟ'),
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLang = prefs.getString('selected_language');
    if (savedLang != null && mounted) {
      setState(() {
        _selectedLanguageCode = savedLang;
        _isButtonEnabled = true;
      });
    }
  }

  Future<void> _saveLanguageAndNavigate() async {
    if (_selectedLanguageCode == null) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selected_language', _selectedLanguageCode!);
      await prefs.setBool('language_selected', true);

      if (mounted) {
        // Navigate to next screen (Dashboard or Home)
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const NextScreen(), // Placeholder screen
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving language: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _onLanguageSelected(String languageCode) {
    setState(() {
      _selectedLanguageCode = languageCode;
      _isButtonEnabled = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF7), // background_light
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo and Title Section
              const SizedBox(height: 20),
              _buildHeaderSection(),
              const SizedBox(height: 30),

              // Language Selection Card
              _buildLanguageSelectionCard(),
              const SizedBox(height: 20),

              // Continue Button
              _buildContinueButton(),
              const SizedBox(height: 20),

              // Info Text
              _buildInfoText(),
              const SizedBox(height: 20),

              // Feature Cards
              _buildFeatureCards(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      children: [
        // App Logo (placeholder - replace with actual logo)
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: const Color(0xFF0891B2), // primary_cyan
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            Icons.shield_outlined,
            size: 50,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'DigiRakshak',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A), // text_primary_light
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'AI-Powered Fraud Detection',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF64748B), // text_secondary_light
          ),
        ),
        const SizedBox(height: 4),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Protecting India from digital fraud with multilingual support',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF64748B), // text_secondary_light
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLanguageSelectionCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: const Color(0xFFFEF9E7), // yellow_light
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with icon
            Row(
              children: [
                const Icon(
                  Icons.language,
                  color: Color(0xFF0891B2), // primary_cyan
                  size: 24,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Select Your Language',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A), // text_primary_light
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Multi-language header text
            const Center(
              child: Text(
                'भाषा चुनें | ਭਾਸ਼ਾ ਚੁਣੋ | మీ భాషను ఎంచుకోండి',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B), // text_secondary_light
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Language Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 2.2,
              ),
              itemCount: _languages.length,
              itemBuilder: (context, index) {
                final language = _languages[index];
                final isSelected = _selectedLanguageCode == language.code;
                return _buildLanguageCard(language, isSelected);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageCard(Language language, bool isSelected) {
    return InkWell(
      onTap: () => _onLanguageSelected(language.code),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF0891B2) // primary_cyan when selected
              : const Color(0xFFFFFFFF), // card_light when not selected
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              language.nativeName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? Colors.white
                    : const Color(0xFF0F172A), // text_primary_light
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              language.code.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                color: isSelected
                    ? Colors.white.withOpacity(0.8)
                    : const Color(0xFF64748B), // text_secondary_light
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: _isButtonEnabled ? _saveLanguageAndNavigate : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0891B2), // primary_cyan
          disabledBackgroundColor: const Color(0xFF64748B).withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: _isButtonEnabled ? 4 : 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Continue',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward,
              color: _isButtonEnabled ? Colors.white : Colors.white.withOpacity(0.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoText() {
    return const Text(
      '16+ Indian languages supported | Voice alerts in your language',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 12,
        color: Color(0xFF64748B), // text_secondary_light
      ),
    );
  }

  Widget _buildFeatureCards() {
    return Row(
      children: [
        Expanded(
          child: _buildFeatureCard('85%+', 'Detection\nAccuracy'),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildFeatureCard('16+', 'Languages'),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildFeatureCard('24/7', 'Protection'),
        ),
      ],
    );
  }

  Widget _buildFeatureCard(String value, String label) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: const Color(0xFFFFFFFF), // card_light
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0891B2), // primary_cyan
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B), // text_secondary_light
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Language model class
class Language {
  final String code;
  final String name;
  final String nativeName;

  Language({
    required this.code,
    required this.name,
    required this.nativeName,
  });
}

// Placeholder Next Screen (Dashboard/Home)
class NextScreen extends StatelessWidget {
  const NextScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF7),
      appBar: AppBar(
        title: const Text('Welcome'),
        backgroundColor: const Color(0xFF0891B2),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle,
              size: 100,
              color: Color(0xFF0891B2),
            ),
            SizedBox(height: 20),
            Text(
              'Language Saved Successfully!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'You can now proceed with the app.',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


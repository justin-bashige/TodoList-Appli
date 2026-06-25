import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/gestures.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = const Color(0xFF4A87B9);
    final bg = const Color(0xFF001027);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: primary,
        title: Text('Politique de confidentialité'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8),
                      Text(
                        'Introduction',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Cette application ("Task") respecte votre vie privée. Cette politique explique quelles données nous collectons, pourquoi nous les utilisons et les choix dont vous disposez.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 16),
                      Text(
                        'Données collectées',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '- Données de compte: uniquement si vous en créez (courriel, nom).\n- Données techniques: utilisation anonyme, crash logs, ou données météo si vous consultez la météo.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 12),
                      Text(
                        'Utilisation des données',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Nous utilisons les données pour: fournir et améliorer l\'application, synchroniser vos notes si une sauvegarde est active, diagnostiquer des problèmes, et personnaliser l\'expérience utilisateur.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 12),
                      Text(
                        'Partage et tierces parties',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Nous ne vendons pas vos données. Certaines fonctionnalités peuvent utiliser des services tiers (ex: météo via OpenWeather). Ces services ont leurs propres politiques de confidentialité.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 12),
                      Text(
                        'Sécurité',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Nous appliquons des mesures raisonnables pour protéger vos données. Aucun système n\'est parfait; en cas d\'incident, nous vous informerons conformément aux lois applicables.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 12),
                      Text(
                        'Vos droits',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Vous pouvez demander l\'accès, la rectification ou la suppression des données vous concernant en contactant le support. Certaines données peuvent être conservées pour des obligations légales.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 24),
                      Text(
                        'Contact',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          text:
                              'Pour toute question sur cette politique, contactez-nous via ',
                          style: TextStyle(color: Colors.white70),
                          children: [
                            TextSpan(
                              text: 'notre email de support',
                              style: TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () async {
                                  final url = 'mailto:bashigejustin0@gmail.com';
                                  try {
                                    if (await canLaunchUrl(Uri.parse(url))) {
                                      await launchUrl(Uri.parse(url));
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Impossible d\'ouvrir le lien',
                                          ),
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'erreur lors de l\'ouverture du lien: $e',
                                        ),
                                      ),
                                    );
                                  }
                                },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    padding: EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('J\'ai compris', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

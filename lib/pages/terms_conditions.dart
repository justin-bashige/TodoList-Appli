import 'package:flutter/material.dart';

class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = const Color(0xFF4A87B9);
    final bg = const Color(0xFF001027);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: primary,
        title: Text('Conditions générales'),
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
                        '1. Objet',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Ces conditions régissent l\'utilisation de l\'application Task et décrivent les droits et obligations des utilisateurs et de l\'éditeur.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 12),
                      Text(
                        '2. Accès et usage',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'L\'application est fournie \u00ab telle quelle \u00bb. L\'utilisateur s\'engage à ne pas utiliser l\'application à des fins illégales.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 12),
                      Text(
                        '3. Propriété intellectuelle',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Tous les contenus et éléments graphiques restent la propriété de l\'éditeur ou de ses fournisseurs.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 12),
                      Text(
                        '4. Responsabilités',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'L\'éditeur ne peut être tenu responsable des dommages indirects. Pour toute interruption de service (ex: API météo), l\'éditeur fera ses meilleurs efforts pour rétablir le service.',
                        style: TextStyle(color: Colors.white70),
                      ),

                      SizedBox(height: 24),
                      Text(
                        '5. Modifications',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Ces conditions peuvent être mises à jour. L\'utilisation continue après modification vaut acceptation.',
                        style: TextStyle(color: Colors.white70),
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
                  child: Text('Fermer', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

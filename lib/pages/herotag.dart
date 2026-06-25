import 'package:db_exos/pages/privacy_policy.dart';
import 'package:db_exos/pages/terms_conditions.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class herotage extends StatelessWidget {
  final double hauteur = 100;
  final double largeur = 200;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 0, 16, 39),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      backgroundColor: Color.fromARGB(255, 0, 16, 39),
      body: ListView(
        shrinkWrap: true,
        children: [
          Container(
            height: 150,
            width: 500,
            child: Hero(
              tag: "tag",
              child: Image.asset(
                "assets/images/notifimage.png",
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(height: 18),
          Center(
            child: Text(
              'TASK',
              style: TextStyle(
                color: const Color.fromARGB(255, 194, 220, 255),
                fontSize: 26,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
          ),
          SizedBox(height: 18),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Text(
              'TASK est une application mobile pour organiser vos tâches quotidiennes. Modifiez, supprimez ou marquez-les comme achevées pour mieux gérer votre journée.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 6),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 74, 135, 185),
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
              ),
              onPressed: () {
                Share.share(
                  'Avez-vous déjà TASK istallé dans votre appareil? C\'est une application de gestion de tâches simple et efficace. Téléchargez-la maintenant pour organiser votre journée! ',
                );
              },
              icon: Icon(Icons.share, color: Colors.white),
              label: Text(
                'Partager l\'app',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 6),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 74, 135, 185),
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
              ),
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Vous êtes à jour')));
              },
              icon: Icon(Icons.update_outlined, color: Colors.white),
              label: Text(
                'Mettre à jour',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 6),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
              ),
              onPressed: () {
                () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => PrivacyPolicyPage()));
              },
              icon: Icon(Icons.policy, color: Colors.white),
              label: Text(
                'Politique de confidentialité',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 6),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
              ),
              onPressed: () {
                () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => TermsConditionsPage()),
                );
              },
              icon: Icon(Icons.description_outlined, color: Colors.white),
              label: Text(
                'Conditions d\'utilisation',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Nous Contacter', style: TextStyle(color: Colors.white)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                onTap: () async {
                  final url = 'mailto:bashigejustin0@gmail.com';
                  try {
                    if (await canLaunchUrl(Uri.parse(url))) {
                      await launchUrl(Uri.parse(url));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Impossible d\'ouvrir le lien')),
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
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(
                  //     content: Text('Cette fonctionnalié vous arrive bientot'),
                  //   ),
                  // );
                },
                child: CircleAvatar(
                  backgroundColor: Colors.deepPurple,
                  child: FaIcon(FontAwesomeIcons.envelope, color: Colors.white),
                ),
              ),
              InkWell(
                onTap: () async {
                  final url =
                      'https://www.facebook.com/justin.bashigeheritier.5';
                  try {
                    if (await canLaunchUrl(Uri.parse(url))) {
                      await launchUrl(Uri.parse(url));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Impossible d\'ouvrir le lien')),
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
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(
                  //     content: Text('Cette fonctionnalié vous arrive bientot'),
                  //   ),
                  // );
                },
                child: CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: FaIcon(FontAwesomeIcons.facebook, color: Colors.white),
                ),
              ),
              InkWell(
                onTap: () async {
                  final url = 'https://wa.me/+243973853163';
                  try {
                    if (await canLaunchUrl(Uri.parse(url))) {
                      await launchUrl(Uri.parse(url));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Impossible d\'ouvrir le lien')),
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
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(
                  //     content: Text('Cette fonctionnalié vous arrive bientot'),
                  //   ),
                  // );
                },
                child: CircleAvatar(
                  backgroundColor: Colors.green,
                  child: FaIcon(FontAwesomeIcons.whatsapp, color: Colors.white),
                ),
              ),
              InkWell(
                onTap: () async {
                  final url =
                      'https://www.linkedin.com/in/justin-bashige-%F0%9F%A7%91%E2%80%8D%F0%9F%92%BB-984b82340?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app';
                  try {
                    if (await canLaunchUrl(Uri.parse(url))) {
                      await launchUrl(Uri.parse(url));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Impossible d\'ouvrir le lien')),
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
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(
                  //     content: Text('Cette fonctionnalié vous arrive bientot'),
                  //   ),
                  // );
                },
                child: CircleAvatar(
                  backgroundColor: Colors.indigo,
                  child: FaIcon(FontAwesomeIcons.linkedin, color: Colors.white),
                ),
              ),
              InkWell(
                onTap: () async {
                  final url = 'https://github.com/justin-bashige/MyTasksApp';
                  try {
                    if (await canLaunchUrl(Uri.parse(url))) {
                      await launchUrl(Uri.parse(url));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Impossible d\'ouvrir le lien')),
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
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(
                  //     content: Text('Cette fonctionnalié vous arrive bientot'),
                  //   ),
                  // );
                },
                child: CircleAvatar(
                  backgroundColor: Colors.black,
                  child: FaIcon(FontAwesomeIcons.github, color: Colors.white),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.only(left: 120, right: 20, bottom: 10),
            child: Text('v1.02.26', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

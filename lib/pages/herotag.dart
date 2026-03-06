import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:url_launcher/url_launcher.dart';

class herotage extends StatelessWidget {
  double hauteur = 100;
  double largeur = 200;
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
          Padding(
            padding: EdgeInsets.only(
              left: 100,
              right: 100,
              top: 30,
              bottom: 20,
            ),
            child: Text(
              'TASK :',
              style: TextStyle(
                color: const Color.fromARGB(255, 194, 220, 255),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 7, right: 7, bottom: 20),
            child: Text(
              'est une application mobile vous permettant de répertorier toutes vos taches de la journée avec possibilité de les modifier ou les supprimer quand et comme bon vous semble,vous pouvez aussi marquer certaines taches comme achevées et ainsi mieux organiser vos activités quotidienne,car une journée mal planifiée, un agenda mal organisé peut valoir toute une journée perdue',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          Card(
            elevation: 10,
            color: Colors.blue,
            child: TextButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Cette fonctionnalié vous arrive bientot'),
                  ),
                );
                // Share.share(
                //   'Tu as déjà utilisé l\'app \'TASK\'?\n Va sur Googgle PlayStore ou sur AppStore and enjoy it',
                // );
              },
              label: Text(
                'Partager L\'app',
                style: TextStyle(color: Colors.white),
              ),
              icon: Icon(Icons.share, color: Colors.white),
            ),
          ),
          Card(
            elevation: 10,
            color: Colors.blue,
            child: TextButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Vous etes à jour')));
              },
              label: Text(
                'Mettre à Jour',
                style: TextStyle(color: Colors.white),
              ),
              icon: Icon(Icons.update_outlined, color: Colors.white),
            ),
          ),
          Card(
            elevation: 10,
            color: Colors.blue,
            child: TextButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Cette fonctionnalié vous arrive bientot'),
                  ),
                );
              },
              label: Text(
                'Privacy Policy',
                style: TextStyle(color: Colors.white),
              ),
              icon: Icon(Icons.policy, color: Colors.white),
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
              IconButton(
                onPressed: () async {
                  // final url = 'mailto:bashigejustin0@gmail.com';
                  // try {
                  //   if (await canLaunchUrl(Uri.parse(url))) {
                  //     await launchUrl(Uri.parse(url));
                  //   } else {
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       SnackBar(content: Text('Impossible d\'ouvrir le lien')),
                  //     );
                  //   }
                  // } catch (e) {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(
                  //       content: Text(
                  //         'erreur lors de l\'ouverture du lien: $e',
                  //       ),
                  //     ),
                  //   );
                  // }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Cette fonctionnalié vous arrive bientot'),
                    ),
                  );
                },
                icon: FaIcon(FontAwesomeIcons.envelope, color: Colors.blueGrey),
              ),
              IconButton(
                onPressed: () async {
                  // final url =
                  //     'https://www.facebook.com/justin.bashigeheritier.5';
                  // try {
                  //   if (await canLaunchUrl(Uri.parse(url))) {
                  //     await launchUrl(Uri.parse(url));
                  //   } else {
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       SnackBar(content: Text('Impossible d\'ouvrir le lien')),
                  //     );
                  //   }
                  // } catch (e) {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(
                  //       content: Text(
                  //         'erreur lors de l\'ouverture du lien: $e',
                  //       ),
                  //     ),
                  //   );
                  // }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Cette fonctionnalié vous arrive bientot'),
                    ),
                  );
                },
                icon: FaIcon(FontAwesomeIcons.facebook, color: Colors.blue),
              ),
              IconButton(
                onPressed: () async {
                  // final url = 'https://wa.me/+243973853163';
                  // try {
                  //   if (await canLaunchUrl(Uri.parse(url))) {
                  //     await launchUrl(Uri.parse(url));
                  //   } else {
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       SnackBar(content: Text('Impossible d\'ouvrir le lien')),
                  //     );
                  //   }
                  // } catch (e) {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(
                  //       content: Text(
                  //         'erreur lors de l\'ouverture du lien: $e',
                  //       ),
                  //     ),
                  //   );
                  // }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Cette fonctionnalié vous arrive bientot'),
                    ),
                  );
                },
                icon: FaIcon(FontAwesomeIcons.whatsapp, color: Colors.green),
              ),
              IconButton(
                onPressed: () async {
                  // final url =
                  //     'https://www.linkedin.com/in/justin-bashige-%F0%9F%A7%91%E2%80%8D%F0%9F%92%BB-984b82340?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app';
                  // try {
                  //   if (await canLaunchUrl(Uri.parse(url))) {
                  //     await launchUrl(Uri.parse(url));
                  //   } else {
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       SnackBar(content: Text('Impossible d\'ouvrir le lien')),
                  //     );
                  //   }
                  // } catch (e) {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(
                  //       content: Text(
                  //         'erreur lors de l\'ouverture du lien: $e',
                  //       ),
                  //     ),
                  //   );
                  // }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Cette fonctionnalié vous arrive bientot'),
                    ),
                  );
                },
                icon: FaIcon(FontAwesomeIcons.linkedin, color: Colors.blue),
              ),
              IconButton(
                onPressed: () async {
                  // final url = 'https://github.com/justin-bashige/MyTasksApp';
                  // try {
                  //   if (await canLaunchUrl(Uri.parse(url))) {
                  //     await launchUrl(Uri.parse(url));
                  //   } else {
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       SnackBar(content: Text('Impossible d\'ouvrir le lien')),
                  //     );
                  //   }
                  // } catch (e) {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(
                  //       content: Text(
                  //         'erreur lors de l\'ouverture du lien: $e',
                  //       ),
                  //     ),
                  //   );
                  // }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Cette fonctionnalié vous arrive bientot'),
                    ),
                  );
                },
                icon: FaIcon(FontAwesomeIcons.github, color: Colors.white),
              ),
            ],
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.only(left: 120, right: 20, bottom: 10),
            child: Text(
              'Version: 001.02.26',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

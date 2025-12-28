import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// Assure-toi que ces imports existent ou remplace-les par tes widgets
import 'package:starbuck/utils/hoverbutton.dart';
import 'package:starbuck/utils/navbarbutton.dart';

// 1. MODÈLE DE DONNÉES : Pour gérer le contenu proprement
class CoffeeItem {
  final String imagePath;
  final Color backgroundColor;
  final Color buttonColor;

  const CoffeeItem({
    required this.imagePath,
    required this.backgroundColor,
    required this.buttonColor,
  });
}

class Index extends StatefulWidget {
  const Index({super.key});

  @override
  State<Index> createState() => _IndexState();
}

class _IndexState extends State<Index> {
  // 2. ÉTAT SIMPLIFIÉ : On ne garde que l'index actif
  int _currentIndex = 0;

  // Liste des données (facilement extensible)
  final List<CoffeeItem> _items = [
    CoffeeItem(
      imagePath: 'assets/coffee01.png',
      backgroundColor: Color(0xFFffc8dd),
      buttonColor: Color(0xFFffc8dd),
    ),
    CoffeeItem(
      imagePath: 'assets/coffee02.png',
      backgroundColor: Colors.purple,
      buttonColor: Colors.purple.shade700,
    ),
    CoffeeItem(
      imagePath: 'assets/coffee03.png',
      backgroundColor: Color(0xFFbc6c25),
      buttonColor: Color.fromARGB(255, 250, 152, 65),
    ),
  ];

  void _onHover(int index) {
    if (_currentIndex != index) {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Variables pour la responsivité
    final size = MediaQuery.of(context).size;
    final currentItem = _items[_currentIndex];

    return Scaffold(
      body: Stack(
        children: [
          // --- A. FOND ANIMÉ ---
          _buildBackgroundCircle(size, currentItem.backgroundColor),

          // --- B. IMAGES ANIMÉES (Génération dynamique) ---
          ..._items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            // Si c'est l'index actif, position 200, sinon hors écran (-1000)
            final double rightPosition = _currentIndex == index
                ? 200.0
                : -size.width;

            return AnimatedPositioned(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOutCubic, // Courbe plus élégante
              right: rightPosition,
              bottom: size.height * 0.15, // S'adapte à la hauteur
              child: SizedBox(
                height: size.height * 0.55, // Taille relative à l'écran
                child: Image.asset(item.imagePath, fit: BoxFit.contain),
              ),
            );
          }),

          // --- C. CONTENU TEXTE & MENU ---
          Positioned.fill(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildNavBar(),
                const Spacer(), // Pousse le contenu vers le centre verticalement
                _buildMainText(context),
                _buildDescription(),
                _buildActionButton(currentItem.buttonColor),
                const Spacer(flex: 2), // Espace en bas
              ],
            ),
          ),

          // --- D. SÉLECTEUR (THUMBNAILS) ---
          Positioned(
            bottom: 20,
            left: size.width * 0.4, // Centré ou décalé proprement
            child: Row(
              children: _items.asMap().entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Hoverbutton(
                    image: entry.value.imagePath,
                    hover: () => _onHover(entry.key),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS EXTRAITS (Pour la clarté) ---

  Widget _buildBackgroundCircle(Size size, Color color) {
    return Positioned(
      bottom: -size.height * 0.1,
      right: -size.height * 0.2,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOut,
        height: size.height * 0.9,
        width: size.height * 0.9,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }

  Widget _buildNavBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 30.0),
      child: Row(
        children: [
          SizedBox(height: 60, child: Image.asset('assets/logo.png')),
          const Spacer(),
          // Utilisation d'un Wrap pour éviter l'overflow sur petits écrans
          Wrap(
            spacing: 20,
            children: const [
              Navbarbutton(title: "What's new"),
              Navbarbutton(title: "Home"),
              Navbarbutton(title: "Contact"),
              Navbarbutton(title: "Menu"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMainText(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 60.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "It's not just a coffee",
            style: GoogleFonts.rubik(
              fontSize: 50, // Légèrement réduit pour éviter l'overflow
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
          Row(
            children: [
              Text(
                "It's ",
                style: GoogleFonts.rubik(
                  fontSize: 50,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
              Text(
                "Starbucks",
                style: GoogleFonts.montserrat(
                  fontSize: 50,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Container(
      padding: const EdgeInsets.only(left: 60.0, top: 20, right: 20),
      width: 600, // Largeur max pour la lisibilité
      child: Text(
        "Cela se produit des millions de fois chaque semaine chez Starbucks : un barista sert une boisson à un client. Chaque contact reste pour autant unique.",
        style: GoogleFonts.montserrat(
          fontSize: 18,
          height: 1.5, // Meilleur espacement des lignes
          fontWeight: FontWeight.w300,
          color: Colors.grey[800],
        ),
      ),
    );
  }

  Widget _buildActionButton(Color buttonColor) {
    return Padding(
      padding: const EdgeInsets.only(left: 60.0, top: 30.0),
      child: InkWell(
        onTap: () {}, // Action future
        borderRadius: BorderRadius.circular(30),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.0), // Plus arrondi (moderne)
            color: buttonColor,
            boxShadow: [
              BoxShadow(
                color: buttonColor.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            "LEARN MORE",
            style: GoogleFonts.montserrat(
              fontSize: 14.0,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}

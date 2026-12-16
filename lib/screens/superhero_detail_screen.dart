import 'package:material_ui/material_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:superhero_app/core/app_colors.dart';
import 'package:superhero_app/data/models/superhero_detail_response.dart';

class SuperheroDetailScreen extends StatefulWidget {
  final SuperheroDetailResponse superhero;

  const SuperheroDetailScreen({super.key, required this.superhero});

  @override
  State<SuperheroDetailScreen> createState() => _SuperheroDetailScreenState();
}

class _SuperheroDetailScreenState extends State<SuperheroDetailScreen> {
  int _selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 15, 17, 38),
      body: SafeArea(
        child: Stack(
          children: [
            // Fondo degradado
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF164A8A),
                    Color(0xFF164A8A),
                    Color(0xFF080F1C),
                  ],
                ),
              ),
            ),

            SingleChildScrollView(
              child: Column(
                children: [
                  // Cabecera
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 15,
                      bottom: 2,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            textAlign: TextAlign.center,
                            widget.superhero.name.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Imagen y círculo
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 18,
                        top: 10,
                        right: 18,
                        bottom: 10,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(16),
                        child: Image.network(
                          widget.superhero.url,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.broken_image,
                              color: Colors.white,
                              size: 80,
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  // Información inferior
                  _buildTabContent(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomHudBar(),
    );
  }

  Padding biografy() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.superhero.realName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Lugar de Nacimiento: ",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.superhero.placeOfBirth,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Ocupación:",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.superhero.ocupation,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Familia:",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.superhero.family,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget bottomButton(String title) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xff00e5ed).withOpacity(0.7)),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomHudBar() {
    const tabs = ['BIOGRAFIA', 'POWERSTATS'];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      child: SizedBox(
        height: 54,
        width: double.infinity,
        child: CustomPaint(
          painter: _ChamferedBarPainter(
            borderColor: AppColors.primary,
            fillColor: const Color.fromARGB(230, 11, 13, 26),
          ),
          child: Row(
            children: List.generate(tabs.length, (index) {
              final isSelected = _selectedTab == index;
              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => _selectedTab = index),
                  child: Center(
                    child: Text(
                      tabs[index],
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                        fontSize: 11.5,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildPowerStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          _buildStat(
            "Inteligencia",
            widget.superhero.statsResponse.intelligence,
          ),
          _buildStat("Combate", widget.superhero.statsResponse.combat),
          _buildStat("Resistencia", widget.superhero.statsResponse.durability),
          _buildStat("Poder", widget.superhero.statsResponse.power),
          _buildStat("Velocidad", widget.superhero.statsResponse.speed),
          _buildStat("Fuerza", widget.superhero.statsResponse.strength),
        ],
      ),
    );
  }

  Widget _buildStat(String title, String value) {
    final double statValue = (double.tryParse(value) ?? 0).clamp(0, 100);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                title,
                style: TextStyle(color: AppColors.textPrimary, fontSize: 17),
              ),
              const Spacer(),
              Text(
                "${statValue.toInt()}/100",
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: statValue / 100,
              minHeight: 8,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.secondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 0:
        return biografy();

      case 1:
        return _buildPowerStats();

      default:
        return biografy();
    }
  }
}

class _ChamferedBarPainter extends CustomPainter {
  final Color borderColor;
  final Color fillColor;

  _ChamferedBarPainter({required this.borderColor, required this.fillColor});

  @override
  void paint(Canvas canvas, Size size) {
    const cut = 14.0;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - cut)
      ..lineTo(size.width - cut, size.height)
      ..lineTo(cut, size.height)
      ..lineTo(0, size.height - cut)
      ..close();

    canvas.drawPath(
      path,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      path,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
  }

  @override
  bool shouldRepaint(covariant _ChamferedBarPainter oldDelegate) =>
      oldDelegate.borderColor != borderColor ||
      oldDelegate.fillColor != fillColor;
}

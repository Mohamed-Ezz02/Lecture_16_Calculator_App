import 'package:flutter/material.dart';
import 'widgets/round_icon_button.dart';
import 'result_screen.dart';


enum Gender { male, female }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Gender? selectedGender;
  int height = 150;
  int weight = 60;
  int age = 26;

  static const Color darkCard = Color(0xFF24263B);
  static const Color midCard = Color(0xFF333244);
  static const Color accentPink = Color(0xFFE83D67);
  static const Color mutedText = Color(0xFF8B8C9E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: darkCard,
        elevation: 4,
        centerTitle: true,
        title: const Text('BMI Calculator',style:TextStyle(
          color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  _buildGenderCard(
                    gender: Gender.male,
                    icon: Icons.male,
                    label: 'Male',
                    activeColor: Colors.blue,
                    baseColor: darkCard,
                  ),
                  const SizedBox(width: 12),
                  _buildGenderCard(
                    gender: Gender.female,
                    icon: Icons.female,
                    label: 'Female',
                    activeColor: Colors.pinkAccent,
                    baseColor: midCard,
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                decoration: BoxDecoration(color: midCard, borderRadius: BorderRadius.circular(12)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Height', style: TextStyle(fontSize: 18, color: mutedText)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '$height',
                          style: const TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(width: 4),
                        const Text('cm', style: TextStyle(fontSize: 16, color: Colors.white)),
                      ],
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: accentPink,
                        inactiveTrackColor: Colors.white,
                        thumbColor: accentPink,
                        overlayColor: accentPink.withAlpha(40),
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7.0),
                        trackHeight: 2.0,
                      ),
                      child: Slider(
                        value: height.toDouble(),
                        min: 100.0,
                        max: 220.0,
                        onChanged: (v) => setState(() => height = v.round()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  _buildCounterCard(
                    label: 'Weight',
                    value: weight,
                    cardColor: darkCard,
                    onDecrement: () => setState(() {
                      if (weight > 1) weight--;
                    }),
                    onIncrement: () => setState(() => weight++),
                  ),
                  const SizedBox(width: 12),
                  _buildCounterCard(
                    label: 'Age',
                    value: age,
                    cardColor: midCard,
                    onDecrement: () => setState(() {
                      if (age > 1) age--;
                    }),
                    onIncrement: () => setState(() => age++),
                  ),
                ],
              ),
            ),
          ),


          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultScreen(
                    height: height,
                    weight: weight,
                    age: age,
                    gender: selectedGender,
                  ),
                ),
              );
            },
            child: Container(
              height: 75,
              color: accentPink,
              alignment: Alignment.center,
              child: const Text(
                'Calculate',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenderCard({
    required Gender gender,
    required IconData icon,
    required String label,
    required Color activeColor,
    required Color baseColor,
  }) {
    final isSelected = selectedGender == gender;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedGender = gender),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? activeColor : baseColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 90, color: Colors.white),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(fontSize: 18, color: isSelected ? Colors.white : mutedText),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCounterCard({
    required String label,
    required int value,
    required Color cardColor,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: const TextStyle(fontSize: 18, color: mutedText)),
            const SizedBox(height: 4),
            Text(
              '$value',
              style: const TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                RoundIconButton(icon: Icons.remove, onPressed: onDecrement),
                RoundIconButton(icon: Icons.add, onPressed: onIncrement),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
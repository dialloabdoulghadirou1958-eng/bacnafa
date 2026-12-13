import 'package:material_ui/material_ui.dart';
import 'package:bac_nafa/features/subjects/domain/models/subject.dart';
import 'package:bac_nafa/features/subjects/domain/repositories/subject_repository.dart';

class MockSubjectRepository implements SubjectRepository {
  final List<Subject> _subjects = [
    const Subject(
      id: 'sub_1',
      name: 'Mathématiques',
      description: 'Algèbre, Analyse et Géométrie',
      icon: Icons.calculate_rounded,
      category: 'Sciences',
      svgAsset: 'assets/subjects/math.svg',
      accentColor: Color(0xFFB33F0E),
    ),
    const Subject(
      id: 'sub_2',
      name: 'Physique-Chimie',
      description: 'Mécanique, Électricité et Chimie',
      icon: Icons.science_rounded,
      category: 'Sciences',
      svgAsset: 'assets/subjects/physique.svg',
      accentColor: Color(0xFF0F766E),
    ),
    const Subject(
      id: 'sub_3',
      name: 'SVT',
      description: 'Sciences de la Vie et de la Terre',
      icon: Icons.biotech_rounded,
      category: 'Sciences',
      svgAsset: 'assets/subjects/svt.svg',
      accentColor: Color(0xFF1E7A4C),
    ),
    const Subject(
      id: 'sub_4',
      name: 'Philosophie',
      description: 'Réflexion critique et dissertation',
      icon: Icons.menu_book_rounded,
      category: 'Lettres',
      svgAsset: 'assets/subjects/philosophie.svg',
      accentColor: Color(0xFF17130C),
    ),
    const Subject(
      id: 'sub_5',
      name: 'Français',
      description: 'Langue, littérature et expression écrite',
      icon: Icons.translate_rounded,
      category: 'Lettres',
      svgAsset: 'assets/subjects/francais.svg',
      accentColor: Color(0xFFB3261E),
    ),
    const Subject(
      id: 'sub_6',
      name: 'Anglais',
      description: 'Compréhension, grammaire et expression',
      icon: Icons.language_rounded,
      category: 'Lettres',
      svgAsset: 'assets/subjects/anglais.svg',
      accentColor: Color(0xFFA16207),
    ),
    const Subject(
      id: 'sub_7',
      name: 'Histoire-Géographie',
      description: 'Histoire universelle et géographie humaine',
      icon: Icons.public_rounded,
      category: 'Sciences Humaines',
      svgAsset: 'assets/subjects/histoire.svg',
      accentColor: Color(0xFFE85D1A),
    ),
  ];

  @override
  Future<List<Subject>> getSubjects() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _subjects;
  }

  @override
  Future<Subject> getSubjectById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _subjects.firstWhere((s) => s.id == id);
  }
}

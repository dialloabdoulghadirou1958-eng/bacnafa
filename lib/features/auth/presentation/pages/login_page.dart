import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/routes.dart';
import 'package:bac_nafa/app/theme/app_colors.dart';
import 'package:bac_nafa/app/theme/app_text_styles.dart';
import 'package:bac_nafa/app/theme/app_theme.dart';
import 'package:bac_nafa/core/data/local_profile_repository.dart';
import 'package:bac_nafa/core/design/app_radius.dart';
import 'package:bac_nafa/core/design/app_shadows.dart';
import 'package:bac_nafa/core/models/student_profile.dart';
import 'package:bac_nafa/core/providers/local_profile_providers.dart';
import 'package:bac_nafa/core/widgets/app_backdrop.dart';
import 'package:bac_nafa/core/widgets/app_button.dart';
import 'package:bac_nafa/core/widgets/app_fields.dart';
import 'package:bac_nafa/core/widgets/app_entrance.dart';
import 'package:bac_nafa/core/widgets/app_responsive.dart';
import 'package:bac_nafa/core/widgets/app_sheets.dart';
import 'package:bac_nafa/features/auth/providers/auth_provider.dart';
import 'package:bac_nafa/features/onboarding/providers/onboarding_provider.dart';

/// Création du profil élève — le « pass » vers les révisions.
/// Aucune donnée factice : tout est enregistré localement (drift).
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _schoolController = TextEditingController();

  SelectionItem<void>? _selectedCity;
  bool _hasTriedSubmit = false;

  static final _cities = <SelectionItem<void>>[
    const SelectionItem(id: 'conakry_ratoma', label: 'Conakry - Ratoma', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_matam', label: 'Conakry - Matam', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_dixinn', label: 'Conakry - Dixinn', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_kaloum', label: 'Conakry - Kaloum', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_matoto', label: 'Conakry - Matoto', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_kassa', label: 'Conakry - Kassa', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_gbessia', label: 'Conakry - Gbessia', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_tombolia', label: 'Conakry - Tombolia', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_lambagni', label: 'Conakry - Lambagni', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_sonfonia', label: 'Conakry - Sonfonia', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_kagbelen', label: 'Conakry - Kagbelen', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_maneah', label: 'Conakry - Manéah', group: 'Communes de Conakry'),
    const SelectionItem(id: 'conakry_sanoyah', label: 'Conakry - Sanoyah', group: 'Communes de Conakry'),
    const SelectionItem(id: 'kindia', label: 'Kindia', group: 'Région de Kindia'),
    const SelectionItem(id: 'coyah', label: 'Coyah', group: 'Région de Kindia'),
    const SelectionItem(id: 'dubreka', label: 'Dubréka', group: 'Région de Kindia'),
    const SelectionItem(id: 'forecariah', label: 'Forécariah', group: 'Région de Kindia'),
    const SelectionItem(id: 'telimele', label: 'Télimélé', group: 'Région de Kindia'),
    const SelectionItem(id: 'boke', label: 'Boké', group: 'Région de Boké'),
    const SelectionItem(id: 'boffa', label: 'Boffa', group: 'Région de Boké'),
    const SelectionItem(id: 'fria', label: 'Fria', group: 'Région de Boké'),
    const SelectionItem(id: 'gaoual', label: 'Gaoual', group: 'Région de Boké'),
    const SelectionItem(id: 'koundara', label: 'Koundara', group: 'Région de Boké'),
    const SelectionItem(id: 'mamou', label: 'Mamou', group: 'Région de Mamou'),
    const SelectionItem(id: 'dalaba', label: 'Dalaba', group: 'Région de Mamou'),
    const SelectionItem(id: 'pita', label: 'Pita', group: 'Région de Mamou'),
    const SelectionItem(id: 'labe', label: 'Labé', group: 'Région de Labé'),
    const SelectionItem(id: 'koubia', label: 'Koubia', group: 'Région de Labé'),
    const SelectionItem(id: 'lelouma', label: 'Lélouma', group: 'Région de Labé'),
    const SelectionItem(id: 'mali', label: 'Mali', group: 'Région de Labé'),
    const SelectionItem(id: 'tougue', label: 'Tougué', group: 'Région de Labé'),
    const SelectionItem(id: 'faranah', label: 'Faranah', group: 'Région de Faranah'),
    const SelectionItem(id: 'dabola', label: 'Dabola', group: 'Région de Faranah'),
    const SelectionItem(id: 'dinguiraye', label: 'Dinguiraye', group: 'Région de Faranah'),
    const SelectionItem(id: 'kissidougou', label: 'Kissidougou', group: 'Région de Faranah'),
    const SelectionItem(id: 'kankan', label: 'Kankan', group: 'Région de Kankan'),
    const SelectionItem(id: 'kerouane', label: 'Kérouané', group: 'Région de Kankan'),
    const SelectionItem(id: 'kouroussa', label: 'Kouroussa', group: 'Région de Kankan'),
    const SelectionItem(id: 'mandiana', label: 'Mandiana', group: 'Région de Kankan'),
    const SelectionItem(id: 'siguiri', label: 'Siguiri', group: 'Région de Kankan'),
    const SelectionItem(id: 'nzerekore', label: 'N’Zérékoré', group: 'Région de N’Zérékoré'),
    const SelectionItem(id: 'beyla', label: 'Beyla', group: 'Région de N’Zérékoré'),
    const SelectionItem(id: 'gueckedou', label: 'Guéckédou', group: 'Région de N’Zérékoré'),
    const SelectionItem(id: 'lola', label: 'Lola', group: 'Région de N’Zérékoré'),
    const SelectionItem(id: 'macenta', label: 'Macenta', group: 'Région de N’Zérékoré'),
    const SelectionItem(id: 'yomou', label: 'Yomou', group: 'Région de N’Zérékoré'),
  ];

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _schoolController.dispose();
    super.dispose();
  }

  bool get _isFormValid =>
      _firstNameController.text.trim().isNotEmpty &&
      _lastNameController.text.trim().isNotEmpty &&
      _selectedCity != null;

  Future<void> _submit() async {
    setState(() => _hasTriedSubmit = true);
    if (!_isFormValid) return;

    final authNotifier = ref.read(authProvider.notifier);
    await authNotifier.loginMock();

    if (!mounted) return;
    final onboarding = ref.read(onboardingProvider);
    final profile = StudentProfile(
      localId: createLocalId(),
      serverId: null,
      syncStatus: ProfileSyncStatus.pending,
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      city: _selectedCity!.label,
      school: _schoolController.text.trim(),
      bacSeries: onboarding.selectedSeries,
      bacYear: DateTime.now().year,
      goals: onboarding.selectedGoals,
      progress: 0,
    );

    try {
      await ref.read(localProfileRepositoryProvider).saveProfile(profile);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible d’enregistrer ton profil.')),
      );
      debugPrint('Profile save failed: $error');
      return;
    }

    if (!mounted) return;
    ref.invalidate(currentUserProvider);
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final authStatus = ref.watch(authProvider);
    final isLoading = authStatus == AuthStatus.loading;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.lightOnDarkStatusBar,
      child: Scaffold(
        body: Column(
          children: [
            // Hero compact : bienvenue + promesse.
            AppBackdrop(
              shapePositions: const [Alignment(-0.8, -0.9), Alignment(1.1, 0.5)],
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 14, 24, 26),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.9),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                              spreadRadius: -6,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/branding/app_icon.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bienvenue sur BacNafa',
                              style: AppTextStyles.displaySmall.copyWith(
                                color: Colors.white,
                                fontSize: 21,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Ton espace simple et motivant pour préparer le Bac.',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: Colors.white.withValues(alpha: 0.78),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Formulaire.
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                child: AppResponsiveContent(
                  maxWidth: 520,
                  padding: EdgeInsets.zero,
                  child: _buildFormCard(isLoading: isLoading)
                      .withStaggeredEntrance(index: 0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormCard({required bool isLoading}) {
    final palette = context.colors;
    final cityMissing = _hasTriedSubmit && _selectedCity == null;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: palette.borderSubtle),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: palette.primaryContainer,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  Icons.person_add_alt_1_rounded,
                  color: palette.primaryDeep,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ton profil élève', style: AppTextStyles.titleLarge),
                    const SizedBox(height: 2),
                    Text(
                      'On personnalise ton parcours en 1 minute.',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Prénom',
            hintText: 'Ex : Mariame',
            prefixIcon: Icons.person_outline_rounded,
            controller: _firstNameController,
            textCapitalization: TextCapitalization.words,
            errorText:
                _hasTriedSubmit && _firstNameController.text.trim().isEmpty
                ? 'Ton prénom est requis.'
                : null,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          AppTextField(
            label: 'Nom',
            hintText: 'Ex : Diallo',
            prefixIcon: Icons.person_outline_rounded,
            controller: _lastNameController,
            textCapitalization: TextCapitalization.words,
            errorText: _hasTriedSubmit && _lastNameController.text.trim().isEmpty
                ? 'Ton nom est requis.'
                : null,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          AppPickerField(
            label: 'Ville / Commune',
            hint: 'Ex : Conakry - Ratoma',
            icon: Icons.location_on_outlined,
            value: _selectedCity?.label,
            hasError: cityMissing,
            errorText: cityMissing
                ? 'Sélectionne ta ville ou ta commune.'
                : null,
            onTap: () async {
              FocusScope.of(context).unfocus();
              final selected = await showAppSelectionSheet(
                context: context,
                title: 'Sélectionne ta ville',
                searchHint: 'Recherche une ville…',
                items: _cities,
                initialSelection: _selectedCity,
              );
              if (selected != null) setState(() => _selectedCity = selected);
            },
          ),
          const SizedBox(height: 14),
          AppTextField(
            label: 'Nom du lycée (optionnel)',
            hintText: 'Ex : Lycée Donka',
            prefixIcon: Icons.school_outlined,
            controller: _schoolController,
            textCapitalization: TextCapitalization.words,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 22),
          AppPrimaryButton(
            text: 'Accéder aux révisions',
            icon: Icons.arrow_forward_rounded,
            isLoading: isLoading,
            onPressed: isLoading ? null : _submit,
          ),
          const SizedBox(height: 10),
          Text(
            'Tes informations restent privées et servent uniquement à adapter tes révisions.',
            style: AppTextStyles.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

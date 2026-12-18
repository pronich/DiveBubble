import 'package:flutter/material.dart';

import '../../../../domain/certification_level.dart';
import '../../../../domain/entities/specialty_certification.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/widgets/pick_image.dart';
import '../view_models/profile_view_model.dart';
import 'add_specialty_sheet.dart';
import 'level_card.dart';
import 'specialty_card.dart';
import 'update_level_sheet.dart';

String specialtyName(SpecialtyCertification s) =>
    s.specialty == 'Other' && (s.customLabel?.isNotEmpty ?? false) ? s.customLabel! : s.specialty;

void openUpdateLevel(BuildContext context, ProfileViewModel viewModel) {
  final p = viewModel.profile;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => UpdateLevelSheet(
      viewModel: viewModel,
      initialLevel: p?.certificationLevel,
      initialAgency: p?.certificationAgency,
      initialNumber: p?.certificationNumber,
    ),
  );
}

void openAddSpecialty(BuildContext context, ProfileViewModel viewModel) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => AddSpecialtySheet(viewModel: viewModel),
  );
}

void openCertifications(BuildContext context, ProfileViewModel viewModel) =>
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => CertificationsPage(viewModel: viewModel)));

/// Level and specialty cards with their numbers and photos, as a dive center would check them.
class CertificationsPage extends StatefulWidget {
  const CertificationsPage({super.key, required this.viewModel});

  final ProfileViewModel viewModel;

  @override
  State<CertificationsPage> createState() => _CertificationsPageState();
}

class _CertificationsPageState extends State<CertificationsPage> {
  ProfileViewModel get _vm => widget.viewModel;

  Future<void> _upload(Future<bool> Function(String path) send) async {
    final path = await pickImage(context);
    if (path == null || !mounted) return;
    final ok = await send(path);
    if (!mounted || ok) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(_vm.error ?? AppLocalizations.of(context).couldNotUploadPhoto)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.certificationsSectionTitle)),
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          final p = _vm.profile;
          final hasLevel = p?.certificationLevel?.isNotEmpty ?? false;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SubHeader(
                title: l10n.level,
                trailing: hasLevel
                    ? TextButton(onPressed: () => openUpdateLevel(context, _vm), child: Text(l10n.update))
                    : null,
              ),
              hasLevel
                  ? LevelCard(
                      level: certificationLevelAbbreviation(p!.certificationLevel),
                      agency: p.certificationAgency,
                      number: p.certificationNumber,
                      verified: p.certificationVerified,
                      photoUrl: p.certificationPhotoUrl,
                      onPhotoTap: () => _upload(_vm.uploadCertificationPhoto),
                      isUploadingPhoto: _vm.isUploadingPhoto,
                    )
                  : AddLevelCard(onTap: () => openUpdateLevel(context, _vm)),
              const SizedBox(height: 20),
              _SubHeader(
                title: l10n.specialtiesSectionTitle,
                trailing: _vm.specialties.isNotEmpty
                    ? IconButton(
                        onPressed: () => openAddSpecialty(context, _vm),
                        icon: const Icon(Icons.add_circle_outline),
                        visualDensity: VisualDensity.compact,
                      )
                    : null,
              ),
              if (_vm.specialties.isEmpty)
                AddSpecialtyCard(onTap: () => openAddSpecialty(context, _vm))
              else
                for (final s in _vm.specialties)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SpecialtyCard(
                      specialty: s,
                      onRemove: () => _vm.removeSpecialty(s.id),
                      onPhotoTap: () => _upload((path) => _vm.uploadSpecialtyPhoto(s.id, path)),
                      isUploadingPhoto: _vm.uploadingSpecialtyId == s.id,
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}

/// An optional trailing action ("Update" text button or "+" icon).
class _SubHeader extends StatelessWidget {
  const _SubHeader({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}


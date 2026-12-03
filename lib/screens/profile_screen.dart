import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(milliseconds: 1600),
          content: Text(message),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListenableBuilder(
          listenable: Listenable.merge([
            FavoritesStore.instance,
            SettingsStore.instance,
          ]),
          builder: (context, child) {
            final settings = SettingsStore.instance;

            return ListView(
              padding: const EdgeInsets.only(bottom: 32),
              physics: const BouncingScrollPhysics(),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Profile',
                              style: AppText.heading(30, letterSpacing: -0.6),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Your account and preferences',
                              style: AppText.body(
                                13,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      RoundIconButton(
                        icon: Icons.settings_outlined,
                        tooltip: 'Settings',
                        onTap: () => _showMessage(
                          context,
                          'Your preferences are saved automatically',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _buildProfileCard(context),
                const SizedBox(height: 24),
                _sectionLabel('PREFERENCES'),
                const SizedBox(height: 10),
                _buildPreferencesCard(context, settings),
                const SizedBox(height: 24),
                _sectionLabel('MORE'),
                const SizedBox(height: 10),
                _buildMenuCard(context),
                const SizedBox(height: 26),
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Newsly · Version 1.0.0',
                        style: AppText.label(
                          10.5,
                          color: AppColors.muted,
                          weight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Made with care for curious readers',
                        style: AppText.body(
                          10.5,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.navy, AppColors.ink],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.18),
            blurRadius: 26,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          children: [
            Positioned(
              right: -40,
              top: -52,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accent.withValues(alpha: 0.55),
                ),
              ),
            ),
            Positioned(
              right: 30,
              bottom: -60,
              child: Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: 0.18),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 62,
                        height: 62,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [AppColors.accent, AppColors.gold],
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.5),
                            width: 2,
                          ),
                        ),
                        child: Text(
                          'A',
                          style: AppText.heading(
                            25,
                            color: Colors.white,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Arafa Mohamed',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.heading(
                                21,
                                color: Colors.white,
                                letterSpacing: -0.2,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'News enthusiast · Cairo, Egypt',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.label(
                                10.5,
                                color: Colors.white.withValues(alpha: 0.68),
                                weight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _showMessage(
                          context,
                          'Profile editing is coming soon',
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.18),
                            ),
                          ),
                          child: Text(
                            'Edit',
                            style: AppText.label(
                              10.5,
                              color: Colors.white,
                              weight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _ProfileStat(
                        value: '${FavoritesStore.instance.count}',
                        label: 'Saved',
                      ),
                      _divider(),
                      const _ProfileStat(value: '24', label: 'Read'),
                      _divider(),
                      const _ProfileStat(value: '12', label: 'Following'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 30,
      color: Colors.white.withValues(alpha: 0.14),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Text(
        text,
        style: AppText.label(
          10,
          weight: FontWeight.w900,
          color: AppColors.muted,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildPreferencesCard(BuildContext context, SettingsStore settings) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          SwitchListTile.adaptive(
            value: settings.breakingAlerts,
            onChanged: (value) {
              settings.update(breakingAlerts: value);
              _showMessage(
                context,
                value
                    ? 'Breaking news alerts turned on'
                    : 'Breaking news alerts turned off',
              );
            },
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
            secondary: _iconBox(Icons.notifications_active_outlined),
            title: Text(
              'Breaking news alerts',
              style: AppText.body(
                13.5,
                weight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            subtitle: Text(
              'Get notified about major stories',
              style: AppText.body(11, color: AppColors.muted),
            ),
          ),
          const Divider(indent: 62, endIndent: 14),
          SwitchListTile.adaptive(
            value: settings.weeklyDigest,
            onChanged: (value) {
              settings.update(weeklyDigest: value);
              _showMessage(
                context,
                value ? 'Weekly digest turned on' : 'Weekly digest turned off',
              );
            },
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
            secondary: _iconBox(Icons.mark_email_read_outlined),
            title: Text(
              'Weekly digest',
              style: AppText.body(
                13.5,
                weight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            subtitle: Text(
              'The best stories, every Sunday',
              style: AppText.body(11, color: AppColors.muted),
            ),
          ),
          const Divider(indent: 62, endIndent: 14),
          SwitchListTile.adaptive(
            value: settings.compactCards,
            onChanged: (value) {
              settings.update(compactCards: value);
              _showMessage(
                context,
                value ? 'Compact cards enabled' : 'Compact cards disabled',
              );
            },
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
            secondary: _iconBox(Icons.view_agenda_outlined),
            title: Text(
              'Compact cards',
              style: AppText.body(
                13.5,
                weight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            subtitle: Text(
              'Fit more headlines on the screen',
              style: AppText.body(11, color: AppColors.muted),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context) {
    const items = <_MenuItem>[
      _MenuItem(
        icon: Icons.language_rounded,
        title: 'Language',
        trailing: 'English',
        message: 'English is the only language available right now',
      ),
      _MenuItem(
        icon: Icons.help_outline_rounded,
        title: 'Help & support',
        message: 'Support centre is coming soon',
      ),
      _MenuItem(
        icon: Icons.shield_outlined,
        title: 'Privacy policy',
        message: 'We never sell your personal data',
      ),
      _MenuItem(
        icon: Icons.info_outline_rounded,
        title: 'About Newsly',
        message: 'Newsly · A clean, modern reading experience',
      ),
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          for (int index = 0; index < items.length; index++) ...[
            if (index > 0) const Divider(indent: 62, endIndent: 14),
            ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
              leading: _iconBox(items[index].icon),
              title: Text(
                items[index].title,
                style: AppText.body(
                  13.5,
                  weight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (items[index].trailing != null)
                    Text(
                      items[index].trailing!,
                      style: AppText.label(
                        11,
                        color: AppColors.muted,
                        weight: FontWeight.w700,
                      ),
                    ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 19,
                    color: AppColors.muted,
                  ),
                ],
              ),
              onTap: () => _showMessage(context, items[index].message),
            ),
          ],
        ],
      ),
    );
  }

  Widget _iconBox(IconData icon) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: AppColors.accentSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 18, color: AppColors.accent),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: AppText.heading(
              20,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppText.label(
              10,
              color: Colors.white.withValues(alpha: 0.65),
              weight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  const _MenuItem({
    required this.icon,
    required this.title,
    required this.message,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? trailing;
}

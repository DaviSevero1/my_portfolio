import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/theme/theme_bloc.dart';
import '../blocs/theme/theme_event.dart';
import '../blocs/theme/theme_state.dart';
import '../blocs/language/language_bloc.dart';
import '../blocs/language/language_event.dart';
import '../blocs/language/language_state.dart';
import '../utils/constants.dart';

import '../widgets/sections/hero_section.dart';
import '../widgets/sections/about_section.dart';
import '../widgets/sections/skills_section.dart';
import '../widgets/sections/projects_section.dart';
import '../widgets/sections/contact_section.dart';
import '../widgets/navigation/app_bar_widget.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: AppConstants.animationDurationSlow,
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _toggleTheme() {
    context.read<ThemeBloc>().add(const ThemeToggled());
  }

  void _toggleLanguage() {
    final currentLocale = context.read<LanguageBloc>().state.locale;
    final newLocale = currentLocale.languageCode == 'en'
        ? LanguageState.portugueseLocale
        : LanguageState.englishLocale;
    context.read<LanguageBloc>().add(LanguageChanged(newLocale));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return Scaffold(
          body: Stack(
            children: [
              // Main content
              CustomScrollView(
                controller: _scrollController,
                slivers: [
                  // Hero Section
                  SliverToBoxAdapter(
                    child: Container(key: _heroKey, child: const HeroSection()),
                  ),

                  // About Section
                  SliverToBoxAdapter(
                    child: Container(
                      key: _aboutKey,
                      child: const AboutSection(),
                    ),
                  ),

                  // Skills Section
                  SliverToBoxAdapter(
                    child: Container(
                      key: _skillsKey,
                      child: const SkillsSection(),
                    ),
                  ),

                  // Projects Section
                  SliverToBoxAdapter(
                    child: Container(
                      key: _projectsKey,
                      child: const ProjectsSection(),
                    ),
                  ),

                  // Contact Section
                  SliverToBoxAdapter(
                    child: Container(
                      key: _contactKey,
                      child: const ContactSection(),
                    ),
                  ),
                ],
              ),

              // Floating App Bar
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: AppBarWidget(
                  onNavigateToSection: _scrollToSection,
                  onToggleTheme: _toggleTheme,
                  onToggleLanguage: _toggleLanguage,
                  heroKey: _heroKey,
                  aboutKey: _aboutKey,
                  skillsKey: _skillsKey,
                  projectsKey: _projectsKey,
                  contactKey: _contactKey,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

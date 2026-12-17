import 'package:flutter/material.dart';
import 'package:sui/sui.dart';

void main() => runApp(const SuiDemoApp());

class SuiDemoApp extends StatelessWidget {
  const SuiDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Row(
        children: [
          Expanded(child: _ThemePanel(dark: false)),
          Expanded(child: _ThemePanel(dark: true)),
        ],
      ),
    );
  }
}

class _ThemePanel extends StatefulWidget {
  const _ThemePanel({required this.dark});

  final bool dark;

  @override
  State<_ThemePanel> createState() => _ThemePanelState();
}

class _ThemePanelState extends State<_ThemePanel> {
  bool _agreed = true;
  bool _notifications = true;
  String _name = 'Strela';

  @override
  Widget build(BuildContext context) {
    return SuiTheme(
      darkTheme: widget.dark,
      child: Builder(
        builder: (context) {
          final theme = SuiTheme.of(context);
          final colors = theme.colors;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.dark ? 'Dark' : 'Light',
                      style: theme.textStyles.headline1.copyWith(
                        color: colors.onBackground,
                      ),
                    ),
                    SuiBadge(
                      text: 'sui_flutter',
                      background: colors.primary,
                      color: colors.onPrimary,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SuiCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SuiSectionTitle(
                        text: 'Inputs',
                        icon: const Icon(Icons.tune),
                      ),
                      const SizedBox(height: 12),
                      SuiTextField(
                        initialValue: _name,
                        placeholder: 'Your name',
                        leading: Icon(
                          Icons.person_outline,
                          size: 20,
                          color: colors.onSurfaceContainerVariant,
                        ),
                        onChanged: (value) => setState(() => _name = value),
                      ),
                      const SizedBox(height: 12),
                      SuiCheckbox(
                        value: _agreed,
                        onChanged: (value) => setState(() => _agreed = value),
                        label: Text(
                          'I agree to the terms',
                          style: theme.textStyles.body2.copyWith(
                            color: colors.onSurfaceContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Notifications',
                              style: theme.textStyles.body1.copyWith(
                                color: colors.onSurfaceContainer,
                              ),
                            ),
                          ),
                          SuiSwitch(
                            value: _notifications,
                            onChanged: (value) =>
                                setState(() => _notifications = value),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SuiCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SuiSectionTitle(text: 'Actions'),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          SuiButton(label: 'Continue', onPressed: () {}),
                          SuiButton(
                            label: 'Secondary',
                            variant: SuiButtonVariant.secondary,
                            onPressed: () {},
                          ),
                          SuiButton(label: 'Disabled', onPressed: null),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SuiInlineMessage(
                        text: 'Hello, $_name',
                        icon: const Icon(Icons.info_outline),
                        color: colors.onSurfaceContainerVariant,
                      ),
                      const SizedBox(height: 12),
                      const SuiLinearProgressIndicator(value: 0.6),
                      const SizedBox(height: 12),
                      const SuiInfiniteProgressIndicator(),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

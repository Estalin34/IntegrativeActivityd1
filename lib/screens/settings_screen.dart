
import 'package:material_ui/material_ui.dart';

import '../theme/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  final ThemeController themeController;

  const SettingsScreen({
    super.key,
    required this.themeController,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Configuración',
          style: Theme.of(context).textTheme.headlineSmall,
        ),

        const SizedBox(height: 8),

        const Text(
          'Personaliza la apariencia de Mi Tienda.',
        ),

        const SizedBox(height: 20),

        Card(
          child: AnimatedBuilder(
            animation: themeController,
            builder: (context, child) {
              return SwitchListTile(
                secondary: Icon(
                  themeController.isDarkMode
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),

                title: const Text('Tema oscuro'),

                subtitle: Text(
                  themeController.isDarkMode
                      ? 'Modo oscuro activado'
                      : 'Modo claro activado',
                ),

                value: themeController.isDarkMode,

                onChanged: (value) {
                  themeController.setDarkMode(value);
                },
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        const Card(
          child: ListTile(
            leading: Icon(Icons.store),
            title: Text('Mi Tienda'),
            subtitle: Text(
              'Catálogo desarrollado con Flutter y Dart.',
            ),
          ),
        ),

        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Información'),
            subtitle: Text(
              'Aplicación académica de Programación IV.',
            ),
          ),
        ),
      ],
    );
  }
}

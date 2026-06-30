import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/localization/app_localizations.dart';
import '../core/widgets/custom_app_bar.dart';
import '../core/widgets/custom_form_section.dart';
import '../core/widgets/custom_contact_card.dart';
import '../core/widgets/custom_floating_action_button_modern.dart';
import '../core/widgets/custom_floating_menu_option.dart';
import '../viewmodel/contacto_viewmodel.dart';
import '../viewmodel/theme_viewmodel.dart';
import '../viewmodel/language_viewmodel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TextEditingController nombre, telefono, correo;
  late AnimationController anim;
  bool showTheme = false, showLang = false;

  @override
  void initState() {
    super.initState();
    nombre = TextEditingController();
    telefono = TextEditingController();
    correo = TextEditingController();
    anim = AnimationController(duration: const Duration(milliseconds: 300), vsync: this);
    context.read<ContactoViewModel>().cargarContactos();
  }

  @override
  void dispose() {
    nombre.dispose();
    telefono.dispose();
    correo.dispose();
    anim.dispose();
    super.dispose();
  }

  void _toggleMenu(bool isTheme) {
    setState(() {
      if (isTheme) {
        showTheme = !showTheme;
        showLang = false;
      } else {
        showLang = !showLang;
        showTheme = false;
      }
      showTheme || showLang ? anim.forward() : anim.reverse();
    });
  }

  void _snack(BuildContext ctx, String msg) => ScaffoldMessenger.of(ctx).showSnackBar(
    SnackBar(content: Text(msg), duration: const Duration(seconds: 2), behavior: SnackBarBehavior.floating),
  );

  @override
  Widget build(BuildContext context) {
    final contactos = context.watch<ContactoViewModel>();
    final tema = context.watch<ThemeViewModel>();
    final idioma = context.watch<LanguageViewModel>();
    final isDark = tema.isDark;
    final lang = idioma.isSpanish ? 'es' : 'en';
    String t(String k) => AppLocalizations.translate(k, lang);

    return Scaffold(
      appBar: const CustomAppBar(title: "CRUD Contactos"),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CustomFormSection(
                    title: t('crud_contactos'),
                    nombreController: nombre,
                    telefonoController: telefono,
                    correoController: correo,
                    nombreLabel: t('nombre'),
                    telefonoLabel: t('telefono'),
                    correoLabel: t('correo'),
                    crearLabel: t('crear'),
                    actualizarLabel: t('actualizar'),
                    isDark: isDark,
                    onCrear: () async {
                      if (nombre.text.isEmpty || telefono.text.isEmpty || correo.text.isEmpty) {
                        _snack(context, t('campos_requeridos'));
                        return;
                      }
                      await contactos.crearContacto(nombre: nombre.text, telefono: telefono.text, correo: correo.text);
                      nombre.clear();
                      telefono.clear();
                      correo.clear();
                      _snack(context, t('contacto_creado'));
                    },
                    onActualizar: () async {
                      await contactos.actualizarContacto(nombre: nombre.text, telefono: telefono.text, correo: correo.text);
                      nombre.clear();
                      telefono.clear();
                      correo.clear();
                      _snack(context, t('contacto_actualizado'));
                    },
                  ),
                  const SizedBox(height: 30),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(t('contactos'), style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 15),
                  contactos.contactos.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(40),
                          child: Column(children: [
                            Icon(Icons.contacts_outlined, size: 80, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            Text(t('no_contactos'), style: TextStyle(fontSize: 16, color: Colors.grey[600])),
                          ]),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: contactos.contactos.length,
                          itemBuilder: (ctx, i) {
                            final c = contactos.contactos[i];
                            return CustomContactCard(
                              nombre: c.nombre,
                              telefono: c.telefono,
                              correo: c.correo,
                              editLabel: t('editar'),
                              deleteLabel: t('eliminar'),
                              isDark: isDark,
                              onEdit: () {
                                contactos.seleccionarContacto(c);
                                nombre.text = c.nombre;
                                telefono.text = c.telefono;
                                correo.text = c.correo;
                                _snack(context, t('editar'));
                              },
                              onDelete: () async {
                                await contactos.eliminarContacto(c.id);
                                _snack(context, t('contacto_eliminado'));
                              },
                            );
                          },
                        ),
                ],
              ),
            ),
            if (showTheme || showLang)
              Positioned.fill(
                child: GestureDetector(onTap: () => _toggleMenu(showTheme), child: Container(color: Colors.black.withOpacity(0.3))),
              ),
            Positioned(
              bottom: 30,
              right: 20,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ScaleTransition(
                    scale: Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutBack)),
                    alignment: Alignment.bottomRight,
                    child: Visibility(
                      visible: showTheme,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomFloatingMenuOption(
                            icon: Icons.light_mode_rounded,
                            label: t('tema_claro'),
                            isSelected: !isDark,
                            onTap: () {
                              tema.cambiarTema(ThemeMode.light);
                              _toggleMenu(true);
                            },
                          ),
                          const SizedBox(height: 12),
                          CustomFloatingMenuOption(
                            icon: Icons.dark_mode_rounded,
                            label: t('tema_oscuro'),
                            isSelected: isDark,
                            onTap: () {
                              tema.cambiarTema(ThemeMode.dark);
                              _toggleMenu(true);
                            },
                          ),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
                  ScaleTransition(
                    scale: Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutBack)),
                    alignment: Alignment.bottomRight,
                    child: Visibility(
                      visible: showLang,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomFloatingMenuOption(
                            icon: Icons.language_rounded,
                            label: t('espanol'),
                            isSelected: idioma.isSpanish,
                            onTap: () {
                              idioma.cambiarIdioma('es');
                              _toggleMenu(false);
                            },
                          ),
                          const SizedBox(height: 12),
                          CustomFloatingMenuOption(
                            icon: Icons.translate_rounded,
                            label: t('ingles'),
                            isSelected: !idioma.isSpanish,
                            onTap: () {
                              idioma.cambiarIdioma('en');
                              _toggleMenu(false);
                            },
                          ),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
                  CustomFloatingActionButtonModern(
                    icon: isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                    colors: [Colors.orange, Colors.deepOrange],
                    onPressed: () => _toggleMenu(true),
                  ),
                  const SizedBox(height: 12),
                  CustomFloatingActionButtonModern(
                    icon: Icons.language_rounded,
                    colors: [Colors.green, Colors.teal],
                    onPressed: () => _toggleMenu(false),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
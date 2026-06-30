import 'package:flutter/material.dart';
import 'custom_modern_button.dart';

class CustomFormSection extends StatelessWidget {
  final String title;
  final TextEditingController nombreController;
  final TextEditingController telefonoController;
  final TextEditingController correoController;
  final String nombreLabel;
  final String telefonoLabel;
  final String correoLabel;
  final String crearLabel;
  final String actualizarLabel;
  final VoidCallback onCrear;
  final VoidCallback onActualizar;
  final bool isDark;

  const CustomFormSection({
    Key? key,
    required this.title,
    required this.nombreController,
    required this.telefonoController,
    required this.correoController,
    required this.nombreLabel,
    required this.telefonoLabel,
    required this.correoLabel,
    required this.crearLabel,
    required this.actualizarLabel,
    required this.onCrear,
    required this.onActualizar,
    required this.isDark,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: isDark
              ? [Colors.grey[850]!, Colors.grey[900]!]
              : [Colors.blue[50]!, Colors.purple[50]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          CustomTextField(label: nombreLabel, controller: nombreController),
          const SizedBox(height: 15),
          CustomTextField(
            label: telefonoLabel,
            controller: telefonoController,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 15),
          CustomTextField(
            label: correoLabel,
            controller: correoController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 25),
          Row(
            children: [
              Expanded(
                child: CustomModernButton(
                  label: crearLabel,
                  icon: Icons.add_circle_outline,
                  colors: [Colors.blue, Colors.cyan],
                  onPressed: onCrear,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomModernButton(
                  label: actualizarLabel,
                  icon: Icons.update,
                  colors: [Colors.green, Colors.teal],
                  onPressed: onActualizar,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const CustomTextField({
    Key? key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

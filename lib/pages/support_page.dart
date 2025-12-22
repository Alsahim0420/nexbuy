import 'package:flutter/material.dart';
import 'package:pablito_ds/pablito_ds.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BaseLayout(
        header: AppHeader(
          title: 'Soporte y Contacto',
        ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 1200;
          final padding = isDesktop ? 32.0 : 16.0;

          return SingleChildScrollView(
            padding: EdgeInsets.all(padding),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildContactInfo(),
                      ),
                      const SizedBox(width: 32),
                      Expanded(
                        child: _buildContactForm(),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildContactInfo(),
                      const SizedBox(height: 32),
                      _buildContactForm(),
                    ],
                  ),
          );
        },
      ),
    ),
    );
  }

  Widget _buildContactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Heading(
          text: 'Información de Contacto',
          level: HeadingLevel.h2,
        ),
        const SizedBox(height: 24),

        SimpleCard(
          title: 'Horarios de Atención',
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BodyText(
                text: 'Lunes - Viernes: 9:00 AM - 6:00 PM',
                size: BodyTextSize.medium,
              ),
              BodyText(
                text: 'Sábados: 10:00 AM - 4:00 PM',
                size: BodyTextSize.medium,
              ),
              BodyText(
                text: 'Domingos: Cerrado',
                size: BodyTextSize.medium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        SimpleCard(
          title: 'Email',
          content: Row(
            children: [
              Icon(Icons.email, color: DesignTokens.primary),
              const SizedBox(width: 8),
              BodyText(
                text: 'soporte@nexbuy.com',
                size: BodyTextSize.medium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        SimpleCard(
          title: 'Teléfono',
          content: Row(
            children: [
              Icon(Icons.phone, color: DesignTokens.primary),
              const SizedBox(width: 8),
              BodyText(
                text: '+1 (555) 123-4567',
                size: BodyTextSize.medium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        SimpleCard(
          title: 'Dirección',
          content: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.location_on, color: DesignTokens.primary),
              const SizedBox(width: 8),
              Expanded(
                child: BodyText(
                  text: '123 Calle Principal\nCiudad, Estado 12345',
                  size: BodyTextSize.medium,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactForm() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final messageController = TextEditingController();

    return SimpleCard(
      title: 'Envíanos un Mensaje',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BodyText(
            text: 'Completa el formulario y nos pondremos en contacto contigo',
            size: BodyTextSize.medium,
          ),
          const SizedBox(height: 24),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BodyText(
                text: 'Nombre',
                size: BodyTextSize.small,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: 'Tu nombre completo',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(DesignTokens.radiusMD),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BodyText(
                text: 'Email',
                size: BodyTextSize.small,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'tu@email.com',
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(DesignTokens.radiusMD),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BodyText(
                text: 'Mensaje',
                size: BodyTextSize.small,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: messageController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Escribe tu mensaje aquí...',
                  prefixIcon: const Icon(Icons.message),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(DesignTokens.radiusMD),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          Builder(
            builder: (context) => PrimaryButton(
              label: 'Enviar Mensaje',
              icon: Icons.send,
              onPressed: () {
                // Simulación de envío
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Mensaje enviado. Te contactaremos pronto.'),
                  ),
                );
                nameController.clear();
                emailController.clear();
                messageController.clear();
              },
            ),
          ),
        ],
      ),
    );
  }
}


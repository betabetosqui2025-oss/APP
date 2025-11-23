import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:application_lfarma/presentation/theme/colors.dart';
import 'package:application_lfarma/presentation/providers/auth_provider.dart';
import 'package:application_lfarma/presentation/pages/notifications/notification_settings_page.dart';
import 'package:application_lfarma/presentation/pages/location/address_management_page.dart'; // ✅ NUEVA IMPORTACIÓN

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    // Si no hay usuario autenticado, mostrar loading
    if (user == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Mi Perfil'),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    // Datos del usuario real + algunos mock para las estadísticas
    final userData = {
      'name': _capitalizeName(user.username), // ✅ Nombre real del usuario
      'email': '${user.username}@lfarma.com', // ✅ Email basado en username
      'phone': '+57 300 123 4567',
      'memberSince': '2024-01-15',
      'totalOrders': 8,
      'points': 1250,
      'role': _getRoleDisplayName(user.role), // ✅ Rol del usuario
    };

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              // TODO: Navegar a edición de perfil
              _showEditProfileDialog(context, userData);
            },
            tooltip: 'Editar perfil',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header del perfil con datos reales
            _buildProfileHeader(userData, context),
            
            const SizedBox(height: 24),
            
            // Estadísticas del usuario
            _buildUserStats(userData, context),
            
            const SizedBox(height: 24),
            
            // Opciones del perfil
            _buildProfileOptions(context),
            
            const SizedBox(height: 24),
            
            // Sección de configuración
            _buildSettingsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(Map<String, dynamic> userData, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // ✅ AVATAR CORREGIDO - ÍCONO CENTRADO
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: _getRoleGradient(userData['role']),
              shape: BoxShape.circle,
            ),
            child: Stack(
              alignment: Alignment.center, // ✅ CENTRAR EL ÍCONO
              children: [
                const Icon(
                  Icons.person_rounded,
                  size: 40,
                  color: Colors.white,
                ),
                // Badge del rol
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _getRoleIcon(userData['role']),
                      size: 16,
                      color: _getRoleColor(userData['role']),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Información del usuario REAL
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userData['name'],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                
                const SizedBox(height: 4),
                
                // ✅ Rol del usuario
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _getRoleColor(userData['role']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    userData['role'],
                    style: TextStyle(
                      fontSize: 12,
                      color: _getRoleColor(userData['role']),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                
                const SizedBox(height: 6),
                
                Text(
                  userData['email'],
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                
                const SizedBox(height: 4),
                
                Text(
                  userData['phone'],
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                
                const SizedBox(height: 8),
                
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Miembro desde ${userData['memberSince']}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserStats(Map<String, dynamic> userData, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            icon: Icons.shopping_bag_outlined,
            value: userData['totalOrders'].toString(),
            label: 'Pedidos',
            color: AppColors.primary,
          ),
          
          _buildStatItem(
            icon: Icons.loyalty_outlined,
            value: userData['points'].toString(),
            label: 'Puntos',
            color: AppColors.secondary,
          ),
          
          _buildStatItem(
            icon: Icons.star_outlined,
            value: '4.8',
            label: 'Rating',
            color: AppColors.accent,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 24,
            color: color,
          ),
        ),
        
        const SizedBox(height: 8),
        
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileOptions(BuildContext context) {
    final options = [
      {
        'icon': Icons.history_outlined,
        'title': 'Historial de Pedidos',
        'subtitle': 'Revisa tus compras anteriores',
        'color': AppColors.primary,
        'onTap': () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Historial de pedidos - Próximamente'),
              backgroundColor: AppColors.info,
            ),
          );
        },
      },
      {
        'icon': Icons.location_on_outlined,
        'title': 'Direcciones',
        'subtitle': 'Gestiona tus direcciones de entrega',
        'color': AppColors.secondary,
        'onTap': () {
          // ✅ ACTUALIZADO: NAVEGAR A GESTIÓN DE DIRECCIONES CON UBICACIÓN
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AddressManagementPage(),
            ),
          );
        },
      },
      {
        'icon': Icons.favorite_outline,
        'title': 'Favoritos',
        'subtitle': 'Tus productos guardados',
        'color': AppColors.accent,
        'onTap': () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Productos favoritos - Próximamente'),
              backgroundColor: AppColors.info,
            ),
          );
        },
      },
      {
        'icon': Icons.card_giftcard_outlined,
        'title': 'Cupones y Promociones',
        'subtitle': 'Tus descuentos disponibles',
        'color': AppColors.info,
        'onTap': () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Cupones y promociones - Próximamente'),
              backgroundColor: AppColors.info,
            ),
          );
        },
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: options.map((option) {
          return Column(
            children: [
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (option['color'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    option['icon'] as IconData,
                    size: 24,
                    color: option['color'] as Color,
                  ),
                ),
                title: Text(
                  option['title'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                subtitle: Text(
                  option['subtitle'] as String,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: AppColors.textDisabled,
                ),
                onTap: option['onTap'] as VoidCallback,
              ),
              if (option != options.last)
                Divider(
                  height: 1,
                  color: AppColors.border,
                  indent: 72,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    final settings = [
      {
        'icon': Icons.notifications_outlined,
        'title': 'Notificaciones',
        'onTap': () {
          // ✅ NAVEGAR A CONFIGURACIÓN DE NOTIFICACIONES
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const NotificationSettingsPage(),
            ),
          );
        },
      },
      {
        'icon': Icons.security_outlined,
        'title': 'Privacidad y Seguridad',
        'onTap': () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Privacidad y seguridad - Próximamente'),
              backgroundColor: AppColors.info,
            ),
          );
        },
      },
      {
        'icon': Icons.help_outline,
        'title': 'Centro de Ayuda',
        'onTap': () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Centro de ayuda - Próximamente'),
              backgroundColor: AppColors.info,
            ),
          );
        },
      },
      {
        'icon': Icons.info_outline,
        'title': 'Acerca de L-Farma',
        'onTap': () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Acerca de L-Farma - Próximamente'),
              backgroundColor: AppColors.info,
            ),
          );
        },
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Configuración',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          
          ...settings.map((setting) {
            return Column(
              children: [
                ListTile(
                  leading: Icon(
                    setting['icon'] as IconData,
                    size: 24,
                    color: AppColors.textSecondary,
                  ),
                  title: Text(
                    setting['title'] as String,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: AppColors.textDisabled,
                  ),
                  onTap: setting['onTap'] as VoidCallback,
                ),
                if (setting != settings.last)
                  Divider(
                    height: 1,
                    color: AppColors.border,
                    indent: 16,
                  ),
              ],
            );
          }),
          
          const SizedBox(height: 8),
          
          // Botón de cerrar sesión REAL
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _showLogoutConfirmation(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error.withOpacity(0.1),
                  foregroundColor: AppColors.error,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Cerrar Sesión',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Estás seguro de que quieres cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // ✅ CORREGIDO: CERRAR SESIÓN CON CONTEXT
              final authProvider = context.read<AuthProvider>();
              authProvider.logout(context); // ✅ Pasar el context aquí
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text(
              'Cerrar Sesión',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, Map<String, dynamic> userData) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar Perfil'),
        content: const Text('La edición de perfil estará disponible próximamente.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // ✅ FUNCIONES AUXILIARES PARA LOS ROLES

  String _capitalizeName(String username) {
    if (username.isEmpty) return 'Usuario';
    return username[0].toUpperCase() + username.substring(1);
  }

  String _getRoleDisplayName(String role) {
    switch (role.toUpperCase()) {
      case 'ADMIN':
        return 'Administrador';
      case 'EMPLEADO':
        return 'Empleado';
      case 'CLIENTE':
        return 'Cliente';
      default:
        return 'Usuario';
    }
  }

  Color _getRoleColor(String role) {
    switch (role.toUpperCase()) {
      case 'ADMIN':
        return Colors.red;
      case 'EMPLEADO':
        return Colors.orange;
      case 'CLIENTE':
        return AppColors.primary;
      default:
        return AppColors.textSecondary;
    }
  }

  LinearGradient _getRoleGradient(String role) {
    switch (role.toUpperCase()) {
      case 'ADMIN':
        return const LinearGradient(
          colors: [Colors.red, Colors.redAccent],
        );
      case 'EMPLEADO':
        return const LinearGradient(
          colors: [Colors.orange, Colors.orangeAccent],
        );
      case 'CLIENTE':
        return const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
        );
      default:
        return const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
        );
    }
  }

  IconData _getRoleIcon(String role) {
    switch (role.toUpperCase()) {
      case 'ADMIN':
        return Icons.security_rounded;
      case 'EMPLEADO':
        return Icons.badge_rounded;
      case 'CLIENTE':
        return Icons.person_rounded;
      default:
        return Icons.person_rounded;
    }
  }
}
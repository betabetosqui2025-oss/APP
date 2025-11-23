import 'package:flutter/material.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:application_lfarma/presentation/theme/colors.dart';
import 'package:application_lfarma/core/services/notification_service.dart';

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  bool _generalNotifications = true;
  bool _promoNotifications = true;
  bool _orderNotifications = true;
  bool _systemNotifications = true;
  bool _notificationsAllowed = false;

  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _loadNotificationSettings();
  }

  void _loadNotificationSettings() async {
    final allowed = await _notificationService.areNotificationsAllowed();
    setState(() {
      _notificationsAllowed = allowed;
      _generalNotifications = allowed;
      _promoNotifications = allowed;
      _orderNotifications = allowed;
      _systemNotifications = allowed;
    });
  }

  void _requestPermissions() async {
    final allowed = await _notificationService.requestPermissions();
    setState(() {
      _notificationsAllowed = allowed;
    });
    
    if (allowed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Permisos de notificaciones concedidos ✅'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Los permisos de notificaciones fueron denegados ❌'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _testNotification() async {
    if (!_notificationsAllowed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Primero habilita los permisos de notificaciones'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    await _notificationService.showNotification(
      title: 'Notificación de prueba 🧪',
      body: '¡Las notificaciones de L-Farma están funcionando perfectamente! 🎉',
    );
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notificación de prueba enviada ✅'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _testPromoNotification() async {
    if (!_notificationsAllowed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Primero habilita los permisos de notificaciones'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    await _notificationService.showPromoNotification(
      '🎊 Oferta Especial 🎊',
      '¡20% de descuento en vitaminas esta semana! No te lo pierdas.',
    );
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notificación promocional enviada ✅'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Configuración de Notificaciones'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Estado de permisos
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _notificationsAllowed 
                    ? AppColors.success.withOpacity(0.1)
                    : AppColors.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _notificationsAllowed 
                      ? AppColors.success.withOpacity(0.3)
                      : AppColors.warning.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _notificationsAllowed 
                        ? Icons.notifications_active_rounded
                        : Icons.notifications_off_rounded,
                    color: _notificationsAllowed ? AppColors.success : AppColors.warning,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _notificationsAllowed 
                              ? 'Notificaciones habilitadas ✅'
                              : 'Notificaciones deshabilitadas ❌',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _notificationsAllowed 
                                ? AppColors.success 
                                : AppColors.warning,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _notificationsAllowed
                              ? 'Recibirás alertas importantes y promociones'
                              : 'Habilita los permisos para recibir notificaciones',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!_notificationsAllowed)
                    ElevatedButton(
                      onPressed: _requestPermissions,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                      child: const Text('Habilitar'),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Tarjeta de configuración
            Container(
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
                children: [
                  _buildNotificationSwitch(
                    title: 'Notificaciones Generales',
                    subtitle: 'Alertas importantes y actualizaciones del sistema',
                    value: _generalNotifications && _notificationsAllowed,
                    onChanged: _notificationsAllowed ? (value) {
                      setState(() {
                        _generalNotifications = value;
                      });
                    } : null,
                    icon: Icons.notifications_active_outlined,
                  ),
                  
                  _buildNotificationSwitch(
                    title: 'Promociones y Ofertas',
                    subtitle: 'Descuentos especiales y ofertas exclusivas',
                    value: _promoNotifications && _notificationsAllowed,
                    onChanged: _notificationsAllowed ? (value) {
                      setState(() {
                        _promoNotifications = value;
                      });
                    } : null,
                    icon: Icons.local_offer_outlined,
                  ),
                  
                  _buildNotificationSwitch(
                    title: 'Estado de Pedidos',
                    subtitle: 'Actualizaciones sobre tus compras y entregas',
                    value: _orderNotifications && _notificationsAllowed,
                    onChanged: _notificationsAllowed ? (value) {
                      setState(() {
                        _orderNotifications = value;
                      });
                    } : null,
                    icon: Icons.shopping_bag_outlined,
                  ),
                  
                  _buildNotificationSwitch(
                    title: 'Notificaciones del Sistema',
                    subtitle: 'Mantenimiento y actualizaciones técnicas',
                    value: _systemNotifications && _notificationsAllowed,
                    onChanged: _notificationsAllowed ? (value) {
                      setState(() {
                        _systemNotifications = value;
                      });
                    } : null,
                    icon: Icons.settings_outlined,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Botones de prueba
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _testNotification,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.notifications_outlined),
                        SizedBox(width: 8),
                        Text(
                          'Probar Notificación General',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 12),
                
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _testPromoNotification,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.local_offer_rounded),
                        SizedBox(width: 8),
                        Text(
                          'Probar Notificación Promocional',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Información
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.info.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.info.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: AppColors.info,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Funciona en móvil y web 📱🖥️',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.info,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Las notificaciones funcionan en dispositivos móviles (Android/iOS) '
                          'y navegadores web compatibles. En móvil recibirás notificaciones push '
                          'incluso cuando la app esté en segundo plano.',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSwitch({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool>? onChanged,
    required IconData icon,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 24,
              color: onChanged != null ? AppColors.primary : AppColors.textDisabled,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: onChanged != null ? AppColors.textPrimary : AppColors.textDisabled,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              color: onChanged != null ? AppColors.textSecondary : AppColors.textDisabled,
              fontSize: 12,
            ),
          ),
          trailing: Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
            inactiveTrackColor: AppColors.textDisabled.withOpacity(0.3),
          ),
        ),
        if (onChanged != null) const Divider(height: 1, indent: 72),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:awesome_notifications/awesome_notifications.dart'; //Target of URI doesn't exist: 'package:awesome_notifications/awesome_notifications.dart'. Try creating the file referenced by the URI, or try using a URI for a file that does exist.

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  // Inicializar notificaciones
  Future<void> initialize() async {
    await AwesomeNotifications().initialize(   
      null, // Usar icono por defecto de la app
      [
        NotificationChannel(
          channelKey: 'basic_channel',
          channelName: 'Notificaciones Básicas',
          channelDescription: 'Canal para notificaciones de la farmacia',
          defaultColor: const Color(0xFF00A859),
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'promo_channel',
          channelName: 'Promociones',
          channelDescription: 'Canal para promociones y ofertas',
          defaultColor: const Color(0xFF00A859),
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'order_channel',
          channelName: 'Estado de Pedidos',
          channelDescription: 'Actualizaciones sobre tus pedidos',
          defaultColor: const Color(0xFF00A859),
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          playSound: true,
        ),
      ],
    );

    // Solicitar permisos
    await AwesomeNotifications().isNotificationAllowed().then( 
      
      (isAllowed) async {
        if (!isAllowed) {
          await AwesomeNotifications().requestPermissionToSendNotifications();
        }
      },
    );
  }

  // Mostrar notificación local
  Future<void> showNotification({
    required String title,
    required String body,
    String channelKey = 'basic_channel',
    Map<String, String>? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        channelKey: channelKey,
        title: title,
        body: body,
        payload: payload,
        notificationLayout: NotificationLayout.Default,
      ),
    );
  }

  // Mostrar notificación de promoción
  Future<void> showPromoNotification(String title, String body) async {
    await showNotification(
      title: title,
      body: body,
      channelKey: 'promo_channel',
      payload: {'type': 'promotion'},
    );
  }

  // Mostrar notificación de pedido
  Future<void> showOrderNotification(String status, String orderId) async {
    await showNotification(
      title: 'Estado de tu pedido',
      body: 'Tu pedido #$orderId está $status',
      channelKey: 'order_channel',
      payload: {'type': 'order', 'orderId': orderId},
    );
  }

  // Notificación de bienvenida
  Future<void> showWelcomeNotification(String username) async {
    await showNotification(
      title: '¡Bienvenido a L-Farma! 🎉',
      body: 'Hola $username, gracias por usar nuestra aplicación de farmacia.',
      channelKey: 'basic_channel',
      payload: {'type': 'welcome'},
    );
  }

  // Configurar listeners para interacciones
  void setNotificationListeners() {
    AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceived,
      onNotificationCreatedMethod: onNotificationCreated,
      onNotificationDisplayedMethod: onNotificationDisplayed,
      onDismissActionReceivedMethod: onDismissActionReceived,
    );
  }

  static Future<void> onActionReceived(ReceivedAction receivedAction) async {
    // Manejar cuando el usuario toca la notificación
    debugPrint('Notificación tocada: ${receivedAction.payload}');
    
    // Navegar a la pantalla correspondiente basado en el payload
    final payload = receivedAction.payload;
    if (payload != null && payload['type'] == 'order') {
      // Navegar a detalles del pedido
      debugPrint('Navegar a pedido: ${payload['orderId']}');
    } else if (payload != null && payload['type'] == 'promotion') {
      // Navegar a promociones
      debugPrint('Navegar a promociones');
    }
  }

  static Future<void> onNotificationCreated(ReceivedNotification receivedNotification) async {
    debugPrint('Notificación creada: ${receivedNotification.id}');
  }

  static Future<void> onNotificationDisplayed(ReceivedNotification receivedNotification) async {
    debugPrint('Notificación mostrada: ${receivedNotification.id}');
  }

  static Future<void> onDismissActionReceived(ReceivedAction receivedAction) async {
    debugPrint('Notificación descartada: ${receivedAction.id}');
  }

  // Verificar si las notificaciones están permitidas
  Future<bool> areNotificationsAllowed() async {
    return await AwesomeNotifications().isNotificationAllowed();
  }

  // Solicitar permisos manualmente
  Future<bool> requestPermissions() async {
    return await AwesomeNotifications().requestPermissionToSendNotifications();
  }

  // Cancelar todas las notificaciones
  Future<void> cancelAllNotifications() async {
    await AwesomeNotifications().cancelAll();
  }

  // Obtener token FCM (para notificaciones push remotas)
  Future<String?> getFCMToken() async {
    // Para Firebase Cloud Messaging (opcional para el futuro)
    return null;
  }
}
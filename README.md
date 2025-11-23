# 🏥 L-Farma - Sistema de Farmacia

Una aplicación Flutter moderna con backend Spring Boot para la gestión de farmacias, con autenticación JWT y base de datos híbrida (MySQL + MongoDB).

## 🚀 Características Principales

### 🔐 Autenticación y Seguridad
- **Login JWT** con tokens seguros
- **Roles de usuario**: Admin, Empleado, Cliente
- **Persistencia de sesión** con SharedPreferences
- **Logout seguro** con limpieza de tokens
- **Modales de error modernos** para credenciales incorrectas

### 🛒 Sistema de Carrito de Compras
- **Carrito en tiempo real** con MongoDB
- **Sincronización automática** entre MySQL (usuarios) y MongoDB (carrito)
- **Gestión de cantidades** (incrementar/decrementar)
- **Cálculo automático** de totales y subtotales
- **Badge contador** en el navigation bar

### 📱 Interfaz de Usuario
- **Design System completo** con tema personalizado
- **Arquitectura limpia** (presentation, domain, data)
- **Responsive design** para todos los dispositivos
- **Modales y diálogos modernos**
- **Navegación fluida** con BottomNavigationBar

### 🏗️ Arquitectura Técnica

#### Frontend (Flutter)
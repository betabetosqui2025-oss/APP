import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:application_lfarma/presentation/theme/colors.dart';
import 'package:application_lfarma/presentation/pages/home/home_page.dart';
import 'package:application_lfarma/presentation/providers/auth_provider.dart';
import 'package:application_lfarma/core/errors/exceptions.dart'; // ✅ AGREGAR
import 'package:application_lfarma/presentation/widgets/auth_error_modal.dart'; // ✅ AGREGAR

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  bool _isLoading = false;
  bool _isLogin = true;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      
      try {
        // ✅ USAR AUTH PROVIDER REAL
        final authProvider = context.read<AuthProvider>();
        final success = await authProvider.login(
          _emailController.text.trim(),
          _passwordController.text,
        );
        
        // ✅ VERIFICAR SI EL WIDGET SIGUE MONTADO
        if (!mounted) return;
        
        setState(() {
          _isLoading = false;
        });
        
        if (success) {
          // ✅ Navegar al Home Page después del login exitoso
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const HomePage(),
            ),
          );
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                _isLogin 
                    ? '¡Bienvenido a L-Farma!' 
                    : '¡Cuenta creada exitosamente!',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        } else {
          // ❌ MOSTRAR MODAL MODERNO EN LUGAR DE SNACKBAR
          AuthErrorModal.show(
            context: context,
            title: 'Error de Autenticación',
            message: _getFriendlyErrorMessage(authProvider.error ?? 'Error desconocido'),
          );
        }
      } on ServerException catch (e) {
        // ✅ CAPTURAR ERROR ESPECÍFICO DEL SERVIDOR
        if (!mounted) return;
        
        setState(() {
          _isLoading = false;
        });
        
        // ✅ MOSTRAR MODAL MODERNO PARA ERRORES DEL SERVIDOR
        AuthErrorModal.show(
          context: context,
          title: 'Error de Autenticación',
          message: _getFriendlyErrorMessage(e.message),
        );
        
      } catch (e) {
        // ✅ CAPTURAR CUALQUIER ERROR INESPERADO
        if (!mounted) return;
        
        setState(() {
          _isLoading = false;
        });
        
        // ✅ MODAL PARA ERRORES GENÉRICOS
        AuthErrorModal.show(
          context: context,
          title: 'Error de Conexión',
          message: 'No pudimos conectarnos al servidor. Verifica tu conexión a internet.',
        );
      }
    }
  }

  // ✅ MÉTODO PARA MEJORAR LOS MENSAJES DE ERROR
  String _getFriendlyErrorMessage(String errorMessage) {
    if (errorMessage.toLowerCase().contains('credenciales') ||
        errorMessage.toLowerCase().contains('inválidas') ||
        errorMessage.toLowerCase().contains('erróneas') ||
        errorMessage.toLowerCase().contains('incorrectas')) {
      return 'Las credenciales ingresadas no son válidas. Por favor, verifica tu usuario y contraseña.';
    }
    
    if (errorMessage.toLowerCase().contains('usuario no encontrado') ||
        errorMessage.toLowerCase().contains('user not found')) {
      return 'El usuario no existe en nuestro sistema. Verifica que el nombre de usuario sea correcto.';
    }
    
    if (errorMessage.toLowerCase().contains('contraseña') ||
        errorMessage.toLowerCase().contains('password')) {
      return 'La contraseña ingresada es incorrecta. Intenta nuevamente.';
    }
    
    if (errorMessage.toLowerCase().contains('servidor') ||
        errorMessage.toLowerCase().contains('server')) {
      return 'Error del servidor. Por favor, intenta nuevamente en unos minutos.';
    }
    
    if (errorMessage.toLowerCase().contains('conexión') ||
        errorMessage.toLowerCase().contains('connection') ||
        errorMessage.toLowerCase().contains('timeout')) {
      return 'No pudimos conectarnos al servidor. Verifica tu conexión a internet.';
    }
    
    // Mensaje original si no coincide con ninguno
    return errorMessage;
  }

  void _toggleAuthMode() {
    setState(() {
      _isLogin = !_isLogin;
      // Limpiar confirmación al cambiar modo
      _confirmPasswordController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Botón de retroceso (opcional)
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.arrow_back_rounded, size: 24),
                color: AppColors.textSecondary,
              ),
              
              const SizedBox(height: 20),
              
              // Header con logo y título
              Center(
                child: Column(
                  children: [
                    // Logo container con gradiente
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.primary, AppColors.primaryDark],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.medical_services_rounded,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Títulos
                    Text(
                      _isLogin ? 'Bienvenido' : 'Crear Cuenta',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    
                    const SizedBox(height: 8),
                    
                    Text(
                      _isLogin 
                          ? 'Inicia sesión en tu cuenta' 
                          : 'Comienza tu experiencia con L-Farma',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 48),
              
              // Card del formulario
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Campo Usuario/Email
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Usuario',
                          prefixIcon: Icon(Icons.person_rounded),
                          hintText: 'Ingresa tu usuario',
                        ),
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor ingresa tu usuario';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Campo Contraseña
                      TextFormField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          prefixIcon: const Icon(Icons.lock_rounded),
                          hintText: 'Mínimo 6 caracteres',
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword 
                                  ? Icons.visibility_off_rounded 
                                  : Icons.visibility_rounded,
                              color: AppColors.textDisabled,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        obscureText: _obscurePassword,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor ingresa tu contraseña';
                          }
                          if (value.length < 6) {
                            return 'La contraseña debe tener al menos 6 caracteres';
                          }
                          return null;
                        },
                      ),
                      
                      // Campo Confirmar Contraseña (solo en registro)
                      if (!_isLogin) ...[
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _confirmPasswordController,
                          decoration: InputDecoration(
                            labelText: 'Confirmar contraseña',
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConfirmPassword 
                                    ? Icons.visibility_off_rounded 
                                    : Icons.visibility_rounded,
                                color: AppColors.textDisabled,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword = !_obscureConfirmPassword;
                                });
                              },
                            ),
                          ),
                          obscureText: _obscureConfirmPassword,
                          validator: !_isLogin ? (value) {
                            if (value == null || value.isEmpty) {
                              return 'Por favor confirma tu contraseña';
                            }
                            if (value != _passwordController.text) {
                              return 'Las contraseñas no coinciden';
                            }
                            return null;
                          } : null,
                        ),
                      ],
                      
                      const SizedBox(height: 8),
                      
                      // Enlace "Olvidé mi contraseña" (solo en login)
                      if (_isLogin)
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              // ✅ AHORA ABRE EL MODAL DE RECUPERACIÓN
                              AuthErrorModal.show(
                                context: context,
                                title: 'Recuperar Contraseña',
                                message: 'Por favor, contacta al administrador del sistema para recuperar tu contraseña.',
                              );
                            },
                            child: Text(
                              '¿Olvidaste tu contraseña?',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      
                      const SizedBox(height: 24),
                      
                      // Botón principal
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : Text(
                                  _isLogin ? 'Iniciar Sesión' : 'Crear Cuenta',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Divisor
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.border,
                              thickness: 1,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'o',
                              style: TextStyle(
                                color: AppColors.textDisabled,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: AppColors.border,
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Botón de acceso demo
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: OutlinedButton(
                          onPressed: _isLoading ? null : () {
                            // ✅ USAR CREDENCIALES REALES QUE FUNCIONAN
                            _emailController.text = 'Resay'; 
                            _passwordController.text = 'Halo12345.'; 
                            
                            if (!_isLogin) {
                              _confirmPasswordController.text = 'Halo12345.';
                            }
                            // Llamar al método de login real
                            _submitForm();
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: BorderSide(color: AppColors.primary),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Acceso Demo Rápido',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Cambiar entre login y registro
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isLogin 
                                ? '¿No tienes una cuenta?' 
                                : '¿Ya tienes una cuenta?',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: _isLoading ? null : _toggleAuthMode,
                            child: Text(
                              _isLogin ? 'Regístrate' : 'Inicia Sesión',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Footer
              const Center(
                child: Text(
                  'L-Farma - Tu salud es nuestra prioridad',
                  style: TextStyle(
                    color: AppColors.textDisabled,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
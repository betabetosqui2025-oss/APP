#!/bin/bash

# Script para crear estructura de carpetas adicionales para Flutter
# Solo crea lo que no viene por defecto en un proyecto nuevo

echo "🏗️ Creando estructura adicional para Alma Diaria..."

# Estructura de carpetas adicionales dentro de lib
mkdir -p lib/src
mkdir -p lib/core
mkdir -p lib/data
mkdir -p lib/domain
mkdir -p lib/presentation
mkdir -p lib/utils

# Subcarpetas de core
mkdir -p lib/core/constants
mkdir -p lib/core/errors
mkdir -p lib/core/services
mkdir -p lib/core/utils
mkdir -p lib/core/widgets

# Subcarpetas de data
mkdir -p lib/data/datasources
mkdir -p lib/data/models
mkdir -p lib/data/repositories

# Subcarpetas de domain
mkdir -p lib/domain/entities
mkdir -p lib/domain/repositories
mkdir -p lib/domain/usecases

# Subcarpetas de presentation
mkdir -p lib/presentation/pages
mkdir -p lib/presentation/widgets
mkdir -p lib/presentation/providers
mkdir -p lib/presentation/controllers
mkdir -p lib/presentation/theme

# Carpetas específicas para módulos
mkdir -p lib/presentation/pages/auth
mkdir -p lib/presentation/pages/products
mkdir -p lib/presentation/pages/profile
mkdir -p lib/presentation/pages/home
mkdir -p lib/presentation/pages/cart

# Carpetas de assets adicionales (si no existen)
mkdir -p assets/images/icons
mkdir -p assets/images/illustrations
mkdir -p assets/fonts
mkdir -p assets/translations

# Crear archivos core esenciales
touch lib/core/constants/app_constants.dart
touch lib/core/constants/api_constants.dart
touch lib/core/errors/exceptions.dart
touch lib/core/errors/failures.dart
touch lib/core/utils/validators.dart

# Crear archivos para autenticación (MySQL)
touch lib/domain/entities/user.dart
touch lib/data/models/user_model.dart
touch lib/data/repositories/auth_repository_impl.dart
touch lib/domain/repositories/auth_repository.dart
touch lib/domain/usecases/login_user.dart
touch lib/data/datasources/auth_remote_datasource.dart

# Crear archivos para productos (MongoDB)
touch lib/domain/entities/product.dart
touch lib/data/models/product_model.dart
touch lib/data/repositories/product_repository_impl.dart
touch lib/domain/repositories/product_repository.dart
touch lib/domain/usecases/get_products.dart

# Crear providers/controllers
touch lib/presentation/providers/auth_provider.dart
touch lib/presentation/providers/product_provider.dart
touch lib/presentation/providers/cart_provider.dart

# Crear archivos de tema
touch lib/presentation/theme/app_theme.dart
touch lib/presentation/theme/colors.dart
touch lib/presentation/theme/text_styles.dart

# Crear archivos utils
touch lib/utils/routes.dart
touch lib/utils/navigation_service.dart

echo "✅ Estructura adicional creada exitosamente!"
echo ""
echo "📁 Carpetas creadas:"
find lib -type d | sort
echo ""
echo "📊 Resumen:"
echo "   📂 Carpetas en lib: $(find lib -type d | wc -l)"
echo "   📄 Archivos creados: $(find lib -type f | wc -l)"
echo ""
echo "🎯 Estructura lista para:"
echo "   🔐 Autenticación con MySQL"
echo "   📦 Productos con MongoDB"
echo "   🏗️ Arquitectura limpia"
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  try {
    // Cargar variables de entorno
    await dotenv.load(fileName: ".env");
    
    print('🔑 Credenciales cargadas:');
    print('URL: ${dotenv.env['URL']}');
    print('Anon Key: ${dotenv.env['Anon key']?.substring(0, 20)}...');
    
    // Inicializar Supabase
    await Supabase.initialize(
      url: dotenv.env['URL'] ?? '',
      anonKey: dotenv.env['Anon key'] ?? '',
    );
    
    final supabase = Supabase.instance.client;
    
    print('\n✅ Supabase inicializado correctamente');
    
    // Verificar conexión intentando obtener la sesión actual
    final session = supabase.auth.currentSession;
    print('📱 Sesión actual: ${session == null ? "No autenticado" : "Autenticado"}');
    
    // Intentar verificar la tabla profiles
    print('\n🔍 Verificando tabla profiles...');
    try {
      final response = await supabase
          .from('profiles')
          .select('id')
          .limit(1);
      print('✅ Tabla profiles existe y es accesible');
      print('   Registros encontrados: ${response.length}');
    } catch (e) {
      print('❌ Error con tabla profiles: $e');
      print('   → Necesitas ejecutar el quickstart "User Management Starter" en SQL Editor');
    }
    
    // Verificar bucket avatars
    print('\n🔍 Verificando bucket avatars...');
    try {
      final buckets = await supabase.storage.listBuckets();
      final avatarBucket = buckets.where((b) => b.name == 'avatars').firstOrNull;
      
      if (avatarBucket != null) {
        print('✅ Bucket avatars existe');
        print('   Público: ${avatarBucket.public}');
        if (!avatarBucket.public) {
          print('   ⚠️  El bucket debe ser público para las imágenes de perfil');
        }
      } else {
        print('❌ Bucket avatars no existe');
        print('   → Debes crear un bucket llamado "avatars" en Storage (marcar como Public)');
      }
    } catch (e) {
      print('❌ Error verificando buckets: $e');
    }
    
    // Verificar redirect URLs
    print('\n📋 Configuración pendiente en Supabase Dashboard:');
    print('   1. Authentication → URL Configuration → Redirect URLs:');
    print('      - Agregar: io.supabase.flutterquickstart://login-callback/');
    print('   2. SQL Editor → Quickstarts → "User Management Starter" (si no existe tabla profiles)');
    print('   3. Storage → Create bucket "avatars" (marcar como Public)');
    
  } catch (e, stackTrace) {
    print('❌ Error: $e');
    print('Stack trace: $stackTrace');
  }
}

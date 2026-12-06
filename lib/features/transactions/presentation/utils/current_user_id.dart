import 'package:monex/core/di/injection_container.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The existing add flow takes `userId` explicitly, so the Add screens need to
String resolveCurrentUserId() {
  return getIt<SupabaseClient>().auth.currentUser?.id ?? '';
}

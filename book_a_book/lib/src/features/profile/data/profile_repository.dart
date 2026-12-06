import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/supabase/supabase_adapter.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../../core/supabase/tables.dart';
import '../domain/profile.dart';

class ProfileRepository {
  ProfileRepository(this._db);

  final SupabaseAdapter _db;

  Future<Profile?> fetchCurrent() {
    final userId = _db.currentUserId;
    if (userId == null) return Future.value();

    return _db.run(() async {
      final row = await _db
          .from(Tables.profile)
          .select()
          .eq('uuid', userId)
          .maybeSingle();

      return row == null ? null : Profile.fromMap(row);
    });
  }

  Future<Profile?> ensureCurrent() {
    final user = _db.auth.currentUser;
    if (user == null) return Future.value();

    return _db.run(() async {
      final existing = await _db
          .from(Tables.profile)
          .select()
          .eq('uuid', user.id)
          .maybeSingle();

      final hasEmail =
          (existing?['email_address'] as String?)?.isNotEmpty ?? false;
      if (existing != null && hasEmail) return Profile.fromMap(existing);

      final name =
          (user.userMetadata?['name'] as String?) ??
          (existing?['name'] as String? ?? '');
      final email = user.email ?? '';

      final row = await _db
          .from(Tables.profile)
          .upsert({
            'uuid': user.id,
            'name': name,
            'email_address': email,
          }, onConflict: 'uuid')
          .select()
          .single();

      return Profile.fromMap(row);
    });
  }

  Future<Profile> fetchById(int id) {
    return _db.run(() async {
      final row = await _db.from(Tables.profile).select().eq('id', id).single();

      return Profile.fromMap(row);
    });
  }

  Future<Profile> updateLocation({
    required int profileId,
    double? lat,
    double? lng,
    required String label,
  }) {
    return _db.run(() async {
      final locationValue = (lat != null && lng != null)
          ? "POINT($lng $lat)"
          : null;

      final row = await _db
          .from(Tables.profile)
          .update({'location_text': label, 'location': locationValue})
          .eq('id', profileId)
          .select()
          .single();

      return Profile.fromMap(row);
    });
  }

  Future<Profile> update(int id, Map<String, dynamic> changes) {
    return _db.run(() async {
      final row = await _db
          .from(Tables.profile)
          .update(changes)
          .eq('id', id)
          .select()
          .single();

      return Profile.fromMap(row);
    });
  }


  Future<String> uploadAvatar({
    required int profileId,
    required Uint8List bytes,
    required String fileExtension,
  }) {
    return _db.run(() async {
      final path = '$profileId/avatar.$fileExtension';

      await _db.storage
          .from(Buckets.avatars)
          .uploadBinary(
            path,
            bytes,
            fileOptions: const FileOptions(upsert: true),
          );

      return _db.storage.from(Buckets.avatars).getPublicUrl(path);
    });
  }


}
 final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
    return ProfileRepository(ref.watch(supabaseAdapterProvider));
  });
final currentProfileProvider = FutureProvider<Profile?>((ref) {
    ref.watch(currentSessionProvider);
    return ref.watch(profileRepositoryProvider).ensureCurrent();
  });
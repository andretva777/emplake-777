import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/providers.dart';
import '../data/progress_repository.dart';

/// Avatares que o jogador pode escolher (imagens em `assets/avatars`).
enum AppAvatar {
  f1,
  f2,
  f3,
  f4,
  f5,
  m1,
  m2,
  m3,
  m4,
  m5;

  String get id => name;
  String get asset => 'assets/avatars/$name.svg';

  /// Posição (1 a 10), usada no rótulo para leitores de tela.
  int get number => index + 1;

  static AppAvatar? fromId(String? id) {
    for (final a in values) {
      if (a.id == id) return a;
    }
    return null;
  }
}

/// Avatar do usuário logado (`null` enquanto ele não escolhe um).
///
/// Aparece na hora com o valor guardado no aparelho e depois é conferido com
/// a nuvem, onde fica a escolha definitiva.
class AvatarController extends Notifier<AppAvatar?> {
  static String prefsKey(String uid) => 'account.avatar.$uid';

  /// O jogador já escolheu nesta sessão: a resposta da nuvem, se chegar
  /// depois, não deve desfazer a escolha.
  bool _chosen = false;

  @override
  AppAvatar? build() {
    _chosen = false;
    final user = ref.watch(currentUserProvider);
    if (user == null) return null;
    final repo = ref.watch(progressRepositoryProvider);
    final local = AppAvatar.fromId(
      ref.read(sharedPrefsProvider).getString(prefsKey(user.uid)),
    );
    if (repo != null) _syncFromCloud(repo, user.uid);
    return local;
  }

  Future<void> _syncFromCloud(ProgressRepository repo, String uid) async {
    final String? id;
    try {
      id = await repo.fetchAvatar();
    } catch (_) {
      return; // Sem rede: fica o valor do aparelho.
    }
    if (!ref.mounted || _chosen) return;
    final cloud = AppAvatar.fromId(id);
    if (cloud == null || cloud == state) return;
    state = cloud;
    ref.read(sharedPrefsProvider).setString(prefsKey(uid), cloud.id);
  }

  /// Troca o avatar. Retorna `false` se não deu para salvar na nuvem (a
  /// escolha continua valendo neste aparelho).
  Future<bool> select(AppAvatar avatar) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return false;
    _chosen = true;
    state = avatar;
    await ref
        .read(sharedPrefsProvider)
        .setString(prefsKey(user.uid), avatar.id);
    final repo = ref.read(progressRepositoryProvider);
    if (repo == null) return false;
    try {
      await repo.saveAvatar(avatar.id);
      return true;
    } catch (_) {
      return false;
    }
  }
}

final avatarProvider = NotifierProvider<AvatarController, AppAvatar?>(
  AvatarController.new,
);

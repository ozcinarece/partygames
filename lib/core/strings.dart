import 'models.dart';

/// MVP için basit UI sözlüğü. Oyun oturumunun dili neyse UI de o dilde akar.
/// İleride flutter_localizations + .arb yapısına taşınabilir.
class L {
  static const Map<String, Map<String, String>> _s = {
    'app_title': {'tr': 'Parti Oyunları', 'en': 'Party Games'},
    'players': {'tr': 'Oyuncular', 'en': 'Players'},
    'add_player': {'tr': 'Oyuncu ekle', 'en': 'Add player'},
    'player_name_hint': {'tr': 'İsim yaz...', 'en': 'Type a name...'},
    'start': {'tr': 'Başla', 'en': 'Start'},
    'next': {'tr': 'İleri', 'en': 'Next'},
    'done': {'tr': 'Tamam', 'en': 'Done'},
    'continue_': {'tr': 'Devam', 'en': 'Continue'},
    'language': {'tr': 'Dil', 'en': 'Language'},
    'category': {'tr': 'Kategori', 'en': 'Category'},
    'duration': {'tr': 'Süre', 'en': 'Duration'},
    'minutes_short': {'tr': 'dk', 'en': 'min'},
    'pass_phone_to': {'tr': 'Telefonu şuna ver:', 'en': 'Pass the phone to:'},
    'i_am': {'tr': 'Benim, göster', 'en': "It's me, show"},
    'hold_to_see': {'tr': 'Görmek için basılı tut', 'en': 'Hold to reveal'},
    'got_it': {'tr': 'Gördüm, sıradaki', 'en': 'Got it, next'},
    'everyone_ready': {'tr': 'Herkes rolünü gördü!', 'en': 'Everyone has seen their role!'},
    'start_discussion': {'tr': 'Tartışmayı başlat', 'en': 'Start discussion'},
    'time_up': {'tr': 'Süre doldu!', 'en': "Time's up!"},
    'vote_title': {'tr': 'Ajan kim? Oylayın!', 'en': 'Who is the spy? Vote!'},
    'vote_hint': {
      'tr': 'Sesli tartışıp en çok oyu alan kişiye dokunun.',
      'en': 'Discuss out loud, then tap the person with the most votes.'
    },
    'reveal_result': {'tr': 'Sonucu göster', 'en': 'Reveal result'},
    'spy_was': {'tr': 'Ajan', 'en': 'The spy was'},
    'word_was': {'tr': 'Kelime', 'en': 'The word was'},
    'crew_wins': {'tr': 'Masumlar kazandı! 🎉', 'en': 'The crew wins! 🎉'},
    'spy_wins': {'tr': 'Ajan kazandı! 🕵️', 'en': 'The spy wins! 🕵️'},
    'spy_escaped': {
      'tr': 'Yanlış kişiyi seçtiniz, ajan sıyrıldı!',
      'en': 'Wrong pick — the spy got away!'
    },
    'play_again': {'tr': 'Tekrar oyna', 'en': 'Play again'},
    'back_home': {'tr': 'Ana menü', 'en': 'Home'},
    'you_are_spy': {'tr': 'SEN AJANSIN', 'en': 'YOU ARE THE SPY'},
    'spy_hint': {
      'tr': 'Kelimeyi bilmiyorsun. Belli etmeden uyum sağla!',
      'en': "You don't know the word. Blend in!"
    },
    'secret_word': {'tr': 'Gizli kelime', 'en': 'Secret word'},
    'coming_soon': {'tr': 'Yakında', 'en': 'Coming soon'},
    'min_players': {'tr': 'kişi', 'en': 'players'},
  };

  static String t(String key, GameLang lang) =>
      _s[key]?[lang.code] ?? _s[key]?['tr'] ?? key;
}

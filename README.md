# 🎉 Party Games

Arkadaş buluşmaları için parti oyunları koleksiyonu. Flutter ile geliştiriliyor.

**Faz 1 (şu an):** Tek telefon, pass & play
**Faz 2:** Çok telefonlu mod (oda kodu + gerçek zamanlı senkron)

## Oyunlar

| Oyun | Durum | Açıklama |
|---|---|---|
| 🕵️ Ajan | ✅ Oynanabilir | Herkes gizli kelimeyi görür, ajan görmez. Soru-cevapla ajanı bulun. |
| 🚫 Tabu | 🔜 Yakında | Yasaklı kelimeleri kullanmadan anlat. |
| 🧛 Vampir Köylü | 🔜 Yakında | Rol dağıtımı ve gece/gündüz moderatörü. |

## Kurulum

```bash
git clone https://github.com/ozcinarece/partygames.git
cd partygames
flutter create .   # platform klasörlerini (android/ios) üretir
flutter pub get
flutter run
```

> Not: Repo'da platform klasörleri tutulmuyor; `flutter create .` mevcut `lib/` ve
> `pubspec.yaml`'a dokunmadan eksik android/ios iskeletini üretir.

## Mimari

Tüm oyunlar ortak bir "parti akışı" iskeletini paylaşır:

```
Oyuncu girişi → Oyun ayarları → Telefonu ver ekranı → Bas-tut ile gizli bilgi
→ Oyun fazı (timer / tur / oylama) → Sonuç
```

- `lib/core/` — ortak modeller, tema, UI sözlüğü (TR/EN), ortak widget'lar
  (`HoldToReveal`, `PassPhoneScreen`, `PlayerSetupScreen`)
- `lib/content/` — JSON içerik yükleyici
- `assets/content/` — çift dilli kelime havuzları; bir havuz birden çok oyunda
  kullanılabilir (`games` alanı)
- `lib/games/<oyun>/` — her oyunun kendi akışı

### İçerik şeması

```json
{
  "id": "locations",
  "name": { "tr": "Mekanlar", "en": "Locations" },
  "games": ["spy", "bomb"],
  "items": [ { "tr": "Havalimanı", "en": "Airport" } ]
}
```

Dile özgü içerik (ör. Tabu kartları) çeviri yerine dil başına ayrı set olarak
tutulabilir; `LocalizedText` eksik dilde mevcut dile düşer.

## Yol haritası

- [x] Proje iskeleti + ortak parti akışı
- [x] Ajan (Spy) — tam akış
- [ ] Tabu — takım skoru, tur süresi, pas hakkı
- [ ] Vampir Köylü — rol dağıtımı + gece/gündüz moderatörü
- [ ] Bukalemun / Farklı Soru (Ajan altyapısını yeniden kullanır)
- [ ] Bomba (kelime patates — Tabu/Ajan havuzlarını kullanır)
- [ ] Çok telefonlu mod (Firebase)

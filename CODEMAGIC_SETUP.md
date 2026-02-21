# Codemagic iOS App Store Yükleme Sorunu - Çözüm

## Sorun
Codemagic'te build başarılı oluyor ancak App Store'a IPA yüklenmiyor. Build çıktısında:
```
Skip publishing to App Store Connect: no IPAs or PKGs found
```

## Neden Oluyor?

### 1. **Export Options Dosyası Hatası** ✅ DÜZELTİLDİ
Eski `codemagic.yaml` dosyasında:
```yaml
flutter build ipa --release \
  --export-options-plist=/Users/builder/export_options.plist
```

**Sorun:** Bu dosya Codemagic sunucusunda mevcut değil, bu yüzden IPA oluşturulmuyor.

**Çözüm:** `--export-options-plist` parametresi kaldırıldı. Flutter otomatik olarak doğru export options'ı kullanacak.

---

## Yapılan Değişiklikler

### `codemagic.yaml` Güncellemesi
```yaml
- name: Flutter build ipa
  script: |
    flutter build ipa --release \
      --build-name=1.0.0 \
      --build-number=$(($(app-store-connect get-latest-testflight-build-number "$APP_STORE_APPLE_ID") + 1))
```

---

## Kontrol Edilmesi Gerekenler

### 1. Codemagic App Store Connect Entegrasyonu
Codemagic dashboard'da kontrol edin:

1. **Settings → Integrations → App Store Connect**
   - API Key eklendi mi?
   - Issuer ID doğru mu?
   - Key ID doğru mu?

2. **Integration İsmi:**
   - `codemagic.yaml` dosyasında: `app_store_connect: Codemagic`
   - Bu isim Codemagic'teki integration ismi ile AYNI olmalı

### 2. iOS Code Signing
Codemagic'te:

1. **Settings → Code signing identities**
   - Distribution Certificate (.p12) yüklendi mi?
   - App Store Provisioning Profile yüklendi mi?
   - Bundle ID: `com.ahwalli.booksThisYear` ile eşleşiyor mu?

2. **Certificate Password:**
   - Certificate şifresi doğru girildi mi?

### 3. Bundle Identifier Eşleşmesi
Şunlar AYNI olmalı:
- `codemagic.yaml`: `bundle_identifier: com.ahwalli.booksThisYear`
- `ios/Runner.xcodeproj/project.pbxproj`: `PRODUCT_BUNDLE_IDENTIFIER = com.ahwalli.booksThisYear;`
- App Store Connect'te oluşturulan App ID
- Provisioning Profile'daki Bundle ID

---

## Codemagic'te Build Başlatma

### 1. Git Push ile Otomatik
```bash
git add .
git commit -m "Fix iOS build configuration"
git push origin main
```

Codemagic otomatik olarak build'i başlatır.

### 2. Manuel Build
1. Codemagic → Applications → books-this-year
2. Start new build
3. Branch: `main` seçin
4. Workflow: `ios-release` seçin
5. Start build

---

## Build Loglarını Kontrol Etme

Build tamamlandıktan sonra:

### Başarılı Build ✅
```
Publishing artifact Runner.app.zip
Publishing artifact build/ios/ipa/Okuma Takip.ipa
Publishing to App Store Connect
Upload successful
```

### Başarısız Build ❌
```
Skip publishing to App Store Connect: no IPAs or PKGs found
```

**Bu durumda:**
1. Build log'unu açın
2. "Flutter build ipa" adımını kontrol edin
3. Hata mesajlarını arayın:
   - Code signing hataları
   - Provisioning profile hataları
   - Certificate hataları

---

## Sık Karşılaşılan Hatalar ve Çözümleri

### 1. "No matching provisioning profiles found"
**Çözüm:**
- Codemagic'te Code signing identities kontrol edin
- Provisioning Profile'ın Bundle ID'si doğru mu?
- Distribution certificate geçerli mi?

### 2. "App Store Connect API authentication failed"
**Çözüm:**
- App Store Connect API Key'i kontrol edin
- Issuer ID ve Key ID doğru mu?
- API Key'in gerekli izinleri var mı? (Admin veya App Manager)

### 3. "Build number already exists"
**Çözüm:**
`codemagic.yaml` otomatik build number artırıyor:
```yaml
--build-number=$(($(app-store-connect get-latest-testflight-build-number "$APP_STORE_APPLE_ID") + 1))
```

Eğer bu çalışmıyorsa, manuel artırın:
```yaml
--build-number=2
```

### 4. "Xcode project signing configuration error"
**Çözüm:**
Xcode projesinde signing ayarları:
```bash
# Local'de test edin:
cd ios
xcodebuild -workspace Runner.xcworkspace \
  -scheme Runner \
  -configuration Release \
  -showBuildSettings | grep CODE_SIGN
```

---

## App Store Connect'te Kontrol

Build başarılı olduktan sonra:

1. **App Store Connect'e Giriş:**
   https://appstoreconnect.apple.com

2. **TestFlight Sekmesi:**
   - My Apps → Okuma Takip → TestFlight
   - iOS builds bölümünde yeni build görünmeli
   - Processing... → Ready to Test (5-10 dakika sürer)

3. **Build Durumları:**
   - 🟡 Processing: Apple işliyor
   - 🟢 Ready to Test: Test edilebilir
   - ⚠️ Missing Compliance: Export compliance cevapla
   - 🔴 Invalid: Hata var, log'ları kontrol et

---

## Export Compliance (Şifreleme Uyumluluğu)

Eğer build "Missing Compliance" durumunda ise:

### Yöntem 1: App Store Connect'te
1. TestFlight → Build seç
2. Export Compliance Warning → Provide Export Compliance Information
3. Sorulara cevap ver (genelde "No" yeterli)

### Yöntem 2: Info.plist'e Ekle
`ios/Runner/Info.plist` dosyasına:
```xml
<key>ITSAppUsesNonExemptEncryption</key>
<false/>
```

---

## Codemagic Workflow Özellikleri

Mevcut yapılandırmanız:

✅ **Otomatik Build Number:** TestFlight'taki son build'den +1
✅ **TestFlight Yükleme:** Otomatik
✅ **Beta Tester Grupları:** "App Store Connect Users"
✅ **Artifacts:** IPA ve log dosyaları saklanıyor
✅ **M1 Instance:** Hızlı build (mac_mini_m1)

---

## Manuel Test (Local)

Codemagic'e push etmeden önce local'de test etmek için:

```bash
# Clean build
flutter clean
flutter pub get
cd ios && pod install && cd ..

# Release IPA oluştur
flutter build ipa --release --build-name=1.0.0 --build-number=999

# IPA dosyası burada:
ls -la build/ios/ipa/
```

Eğer local'de IPA oluşuyorsa, Codemagic'te de oluşur.

---

## Sonraki Adımlar

1. ✅ `codemagic.yaml` güncellendi
2. 🔄 GitHub'a push yapın:
   ```bash
   git add codemagic.yaml
   git commit -m "Fix iOS build: remove invalid export-options-plist"
   git push origin main
   ```
3. 📱 Codemagic'te build'i izleyin
4. ✈️ TestFlight'ta build'i kontrol edin

---

## Yardım ve Destek

- **Codemagic Docs:** https://docs.codemagic.io/yaml-publishing/app-store-connect/
- **Codemagic Support:** https://codemagic.io/support/
- **Build Logs:** Codemagic dashboard → Build → Logs

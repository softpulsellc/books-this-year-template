# Codemagic Code Signing Hatası - Çözüm

## Hata Mesajı
```
No matching profiles found for bundle identifier "com.ahwalli.booksThisYear" and distribution type "app_store"
```

## Sorun
Codemagic'te App Store Distribution için gerekli Certificate ve Provisioning Profile eksik veya yanlış yapılandırılmış.

---

## Çözüm Adımları

### 1. Apple Developer Portal'da Gerekli Dosyaları Hazırlayın

#### A) App Store Distribution Certificate (.p12)

1. **Mac'te Keychain Access açın:**
   - Applications → Utilities → Keychain Access

2. **Certificate isteği oluşturun:**
   - Keychain Access → Certificate Assistant → Request a Certificate from a Certificate Authority
   - Email: `ibrahimyavuznt@gmail.com`
   - Common Name: `Ibrahim Yavuz`
   - "Saved to disk" seçin → Save

3. **Apple Developer Portal'a gidin:**
   - https://developer.apple.com/account/resources/certificates
   - + (Create a Certificate)
   - **Apple Distribution** seçin (App Store için)
   - Certificate request dosyasını yükleyin
   - Download edin (.cer dosyası)

4. **Certificate'ı .p12'ye dönüştürün:**
   - .cer dosyasına double-click (Keychain'e eklenir)
   - Keychain Access'te "My Certificates" altında bulun
   - Right-click → Export "Apple Distribution: ..."
   - Format: **Personal Information Exchange (.p12)**
   - Şifre belirleyin (ÖNEMLİ: Bu şifreyi unutmayın!)
   - Save

#### B) App Store Provisioning Profile

1. **Apple Developer Portal'a gidin:**
   - https://developer.apple.com/account/resources/profiles

2. **App ID kontrolü:**
   - Identifiers → App IDs
   - `com.ahwalli.booksThisYear` var mı kontrol edin
   - Yoksa: + → App IDs → App → devam
     - Description: `Books This Year`
     - Bundle ID: `com.ahwalli.booksThisYear`
     - Capabilities: Push Notifications vb. seçin

3. **Provisioning Profile oluşturun:**
   - Profiles → + (Create)
   - **App Store** seçin
   - App ID: `com.ahwalli.booksThisYear` seçin
   - Certificate: Az önce oluşturduğunuz Distribution certificate seçin
   - Provisioning Profile Name: `Books This Year App Store`
   - Generate → Download (.mobileprovision dosyası)

---

### 2. Codemagic'e Yükleme

#### A) Code Signing Identity Yükleme

1. **Codemagic'e gidin:**
   - https://codemagic.io/teams

2. **Team Settings:**
   - Personal Account (veya team name) → Code signing identities

3. **iOS certificates ekleyin:**
   - + Add certificate
   - Upload certificate (.p12 dosyasını sürükleyin)
   - Certificate password: .p12 oluştururken belirlediğiniz şifre
   - Save

4. **Provisioning profiles ekleyin:**
   - + Add profile
   - Upload profile (.mobileprovision dosyasını sürükleyin)
   - Save

#### B) App Store Connect API Key

1. **App Store Connect'e gidin:**
   - https://appstoreconnect.apple.com/access/api

2. **API Key oluşturun:**
   - Keys → + (Generate API Key)
   - Name: `Codemagic`
   - Access: **Admin** veya **App Manager**
   - Generate
   - **Download** edin (.p8 dosyası) - SADECE BİR KEZ indirilebilir!
   - **Issuer ID** ve **Key ID** not alın

3. **Codemagic'e ekleyin:**
   - Codemagic → Teams → Integrations
   - App Store Connect → Add integration
   - Name: `Codemagic` (codemagic.yaml'daki isimle AYNI olmalı)
   - Issuer ID: App Store Connect'ten
   - Key ID: App Store Connect'ten
   - API key (.p8): Dosyayı yükleyin veya içeriğini yapıştırın
   - Save

---

### 3. Codemagic Ayarlarını Kontrol

#### codemagic.yaml Kontrolü

```yaml
integrations:
  app_store_connect: Codemagic  # Bu isim Integration ismi ile AYNI olmalı

environment:
  ios_signing:
    distribution_type: app_store
    bundle_identifier: com.ahwalli.booksThisYear  # App ID ile AYNI
```

---

### 4. Manuel Signing (Alternatif Yöntem)

Eğer otomatik signing çalışmazsa, manuel signing kullanın:

#### codemagic.yaml'ı güncelleyin:

```yaml
environment:
  ios_signing:
    distribution_type: app_store
    bundle_identifier: com.ahwalli.booksThisYear
  vars:
    CERTIFICATE_PRIVATE_KEY: Encrypted(...)  # Codemagic'te şifreleyin
    CERTIFICATE: Encrypted(...)
    PROVISIONING_PROFILE: Encrypted(...)
```

#### Değerleri şifrelemek için:
1. Codemagic → Application settings → Environment variables
2. + Add variable
3. Secure: ✓ işaretleyin
4. Değeri yapıştırın
5. Encrypted değeri kopyalayın

---

## Kontrol Listesi

Build'den önce şunları kontrol edin:

### Apple Developer Portal
- [ ] Distribution Certificate oluşturuldu
- [ ] App ID kayıtlı (`com.ahwalli.booksThisYear`)
- [ ] App Store Provisioning Profile oluşturuldu
- [ ] Team ID doğru (`B5PNRRJ586`)

### Codemagic
- [ ] Distribution Certificate (.p12) yüklendi
- [ ] Provisioning Profile (.mobileprovision) yüklendi
- [ ] App Store Connect API Key eklendi
- [ ] Integration ismi `Codemagic` (yaml ile eşleşiyor)

### App Store Connect
- [ ] Uygulama oluşturuldu (ID: 6757117663)
- [ ] Bundle ID: `com.ahwalli.booksThisYear`
- [ ] API Key oluşturuldu ve Codemagic'e eklendi

---

## Test Build

Tüm ayarlar tamamlandıktan sonra:

```bash
git add codemagic.yaml
git commit -m "Update Xcode version for better compatibility"
git push origin main
```

Codemagic'te:
1. Start new build
2. Branch: `main`
3. Workflow: `iOS Release`
4. Start build

Build log'unda şu satırları görmelisiniz:
```
✓ Set up code signing settings on Xcode project
✓ Found provisioning profile for com.ahwalli.booksThisYear
✓ Found certificate Apple Distribution: ...
```

---

## Sık Karşılaşılan Hatalar

### "Certificate has expired"
**Çözüm:** Apple Developer Portal'da yeni Distribution certificate oluşturun ve Codemagic'e yükleyin.

### "Profile doesn't include signing certificate"
**Çözüm:** 
1. Provisioning Profile'ı yeniden oluşturun
2. Bu sefer doğru Distribution certificate'ı seçtiğinizden emin olun
3. Yeni profile'ı Codemagic'e yükleyin

### "Bundle identifier doesn't match"
**Çözüm:** 
- Provisioning Profile'ın Bundle ID'si: `com.ahwalli.booksThisYear` olmalı
- Wildcard profile (`com.ahwalli.*`) çalışmaz, tam eşleşme gerekir

### "No App Store Connect integration found"
**Çözüm:**
- Codemagic'te Integration ismi: `Codemagic`
- codemagic.yaml'da: `app_store_connect: Codemagic`
- Büyük/küçük harf duyarlı, tam eşleşme gerekir

---

## Yardım

- **Apple Developer:** https://developer.apple.com/support/
- **Codemagic Docs:** https://docs.codemagic.io/yaml-code-signing/signing-ios/
- **Code Signing Guide:** https://docs.codemagic.io/code-signing-yaml/signing/

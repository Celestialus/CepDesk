<div align="center">
  <img src="CepDesk.png" alt="CepDesk Logo" width="220" />
  <h1>CepDesk</h1>
  <p><strong>Android cihazlar için Türkçe, tek komutla otomatik Linux masaüstü kurulum aracı</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Platform-Android%2012%2B-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android 12+" />
    <img src="https://img.shields.io/badge/Ortam-Termux%20%26%20X11-000000?style=for-the-badge&logo=gnubash&logoColor=white" alt="Termux" />
    <img src="https://img.shields.io/badge/Masaüstü-XFCE%20(Debian)-00A8E8?style=for-the-badge&logo=xfce&logoColor=white" alt="XFCE" />
    <img src="https://img.shields.io/badge/Durum-Geliştirme%20Aşamasında-orange?style=for-the-badge" alt="Geliştirme Aşamasında" />
  </p>
</div>

---

## 🎯 Projenin Amacı

**CepDesk**, İngilizce bilmeyen veya karmaşık Termux komutlarına aşina olmayan Android kullanıcılarının cihazlarına kolayca Linux masaüstü ortamı kurabilmesi için geliştirilmektedir. Temel hedef, uzun ve teknik kurulum süreçlerini tek bir otomatik adıma indirgeyerek herkesin Android telefon veya tabletinde tam bir masaüstü deneyimi yaşamasını sağlamaktır.

> [!NOTE]
> Proje aktif olarak geliştirilme aşamasındadır. Yeni özellikler ve iyileştirmeler düzenli olarak eklenmektedir.

---

## ✨ Özellikler

* **Otomatik Dağıtım Kurulumu:** `PRoot-Distro` altyapısı ile hızlı ve sorunsuz Debian kurulumu.
* **Hafif Masaüstü Ortamı:** Mobil cihazlarda yüksek performans sunan **XFCE** masaüstü arayüzü.
* **Görüntü ve Ses Desteği:** Akıcı görüntü için **Termux:X11** ve tam ses aktarımı için **PulseAudio** yapılandırması.
* **Native Desktop Desteği:** Doğrudan yerel masaüstü entegrasyonu.
* **Hazır Web Tarayıcısı:** Masaüstü deneyimine doğrudan başlamanız için ön yüklü **Chromium**.
* **Tek Komutla Başlatma:** Kurulum sonrası masaüstünü otomatik başlatma kolaylığı.

---

## 📋 Gereksinimler ve İndirmeler

Kuruluma başlamadan önce cihazınızın **Android 12 veya üzeri** bir sürüme sahip olduğundan emin olun ve aşağıdaki iki uygulamayı indirin:

| Uygulama | Açıklama | İndirme Bağlantısı |
| :--- | :--- | :--- |
| **Termux** | Ana terminal ortamı | [GitHub Releases](https://github.com/termux/termux-app/releases) |
| **Termux:X11** | Masaüstü görüntüleme istemcisi | [GitHub Releases (Nightly)](https://github.com/termux/termux-x11/releases/tag/nightly) |

> [!IMPORTANT]
> **APK İmza Uyumluluğu:** Termux ve Termux:X11 uygulamalarını **aynı kaynaktan** (ikisini de GitHub üzerinden veya ikisini de F-Droid üzerinden) indirin. Farklı kaynaklardan indirilen uygulamaların imza anahtarları uyuşmayacağı için kurulum sırasında hata alırsınız.

---

## 🚀 Kurulum ve Kullanım

Gerekli uygulamaları yükledikten sonra **Termux**'u açın ve aşağıdaki adımları sırasıyla uygulayın:

### 1. Kurulumu Başlatın
Aşağıdaki komutu kopyalayıp Termux'a yapıştırın ve çalıştırın:

```bash
wget -O install.sh https://raw.githubusercontent.com/Celestialus/CepDesk/refs/heads/main/install.sh && bash install.sh
```

### 2. Masaüstünü Başlatın (İlk Açılış)
Kurulum tamamlandıktan sonra başlatma betiğini indirip çalıştırmak için şu komutu girin:

```bash
wget -O start.sh https://raw.githubusercontent.com/Celestialus/CepDesk/refs/heads/main/start.sh && bash start.sh
```
*Komutu çalıştırdıktan sonra masaüstü ortamı otomatik olarak açılacaktır.*

### 3. Sonraki Açılışlar
Cihazınızı yeniden başlattığınızda veya Termux'u kapatıp tekrar açtığınızda kurulumu tekrarlamanıza gerek yoktur. Masaüstünü başlatmak için yalnızca şu komutu yazmanız yeterlidir:

```bash
./start.sh
```
*(Eğer izin hatası alırsanız `bash start.sh` komutunu kullanabilirsiniz.)*

---

## 🇬🇧 Project Purpose

**CepDesk** is being developed to help Android users who do not speak English or are unfamiliar with Termux commands easily install Linux desktop environments.

Our goal is to simplify complex installation commands into an automated setup, making the Linux desktop experience on Android accessible to everyone.

*This project is currently under active development.*

---

## 🙏 İlham ve Teşekkür

Bu proje, **LinuxDroidMaster** tarafından geliştirilen açık kaynaklı [Termux-Desktops](https://github.com/LinuxDroidMaster/Termux-Desktops) projesinden esinlenerek hazırlanmıştır.

* **GitHub:** [LinuxDroidMaster/Termux-Desktops](https://github.com/LinuxDroidMaster/Termux-Desktops)
* **YouTube:** [@LinuxDroidMaster](https://www.youtube.com/@LinuxDroidMaster)

Orijinal projenin geliştiricisine ve katkıda bulunan herkese teşekkürler.

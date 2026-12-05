&lt;div align=&quot;center&quot;&gt;
  &lt;img src=&quot;CepDesk.png&quot; alt=&quot;CepDesk Logo&quot; width=&quot;220&quot; /&gt;
  &lt;h1&gt;CepDesk&lt;/h1&gt;
  &lt;p&gt;&lt;strong&gt;Android cihazlar için Türkçe, tek komutla otomatik Linux masaüstü kurulum aracı&lt;/strong&gt;&lt;/p&gt;
  &lt;p&gt;
    &lt;img src=&quot;https://img.shields.io/badge/Platform-Android%2012%2B-3DDC84?style=for-the-badge&amp;logo=android&amp;logoColor=white&quot; alt=&quot;Android 12+&quot; /&gt;
    &lt;img src=&quot;https://img.shields.io/badge/Ortam-Termux%20%26%20X11-000000?style=for-the-badge&amp;logo=gnubash&amp;logoColor=white&quot; alt=&quot;Termux&quot; /&gt;
    &lt;img src=&quot;https://img.shields.io/badge/Masa%C3%BCst%C3%BC-XFCE%20(%C3%87oklu%20Da%C4%9F%C4%B1t%C4%B1m)-00A8E8?style=for-the-badge&amp;logo=xfce&amp;logoColor=white&quot; alt=&quot;XFCE&quot; /&gt;
    &lt;img src=&quot;https://img.shields.io/badge/Durum-Geli%C5%9Ftirme%20A%C5%9Famas%C4%B1nda-orange?style=for-the-badge&quot; alt=&quot;Geliştirme Aşamasında&quot; /&gt;
  &lt;/p&gt;
&lt;/div&gt;

---

## 🎯 Projenin Amacı

**CepDesk**, İngilizce bilmeyen veya karmaşık Termux komutlarına aşina olmayan Android kullanıcılarının cihazlarına kolayca Linux masaüstü ortamı kurabilmesi için geliştirilmektedir. Temel hedef, uzun ve teknik kurulum süreçlerini tek bir otomatik adıma indirgeyerek herkesin Android telefon veya tabletinde tam bir masaüstü deneyimi yaşamasını sağlamaktır.

> [!NOTE]
> Proje aktif olarak geliştirilme aşamasındadır. Yeni özellikler ve iyileştirmeler düzenli olarak eklenmektedir.

---

## ✨ Özellikler

* **Çoklu Dağıtım Desteği:** `PRoot-Distro` altyapısı ile **Debian**, **Ubuntu**, **Arch Linux**, **Fedora** ve **Alpine Linux** için tek tıkla otomatik kurulum.
* **Hafif Masaüstü Ortamı:** Tüm dağıtımlarda mobil cihazlarda yüksek performans sunan **XFCE** masaüstü arayüzü otomatik olarak kurulur.
* **Görüntü ve Ses Desteği:** Akıcı görüntü için **Termux:X11** ve tam ses aktarımı için **PulseAudio** yapılandırması.
* **Native Desktop Desteği:** Doğrudan yerel Termux XFCE masaüstü entegrasyonu (Chromium ile).
* **Tek Komutla Başlatma:** Kurulan dağıtımı otomatik algılayıp masaüstünü başlatan `./start.sh` betiği.

---

## 📋 Gereksinimler ve İndirmeler

Kuruluma başlamadan önce cihazınızın **Android 12 veya üzeri** bir sürüme sahip olduğundan emin olun ve aşağıdaki iki uygulamayı indirin:

| Uygulama | Açıklama | İndirme Bağlantısı |
| :--- | :--- | :--- |
| **Termux** | Ana terminal ortamı | [GitHub Releases](https://www.google.com/search?q=https%3A%2F%2Fgithub.com%2Ftermux%2Ftermux-app%2Freleases) |
| **Termux:X11** | Masaüstü görüntüleme istemcisi | [GitHub Releases (Nightly)](https://www.google.com/search?q=https%3A%2F%2Fgithub.com%2Ftermux%2Ftermux-x11%2Freleases%2Ftag%2Fnightly) |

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

Açılan menüden kurmak istediğiniz ortamı seçin:
1. **Native Desktop** (Termux XFCE)
2. **Debian** (XFCE)
3. **Ubuntu** (XFCE)
4. **Arch Linux** (XFCE)
5. **Fedora** (XFCE)
6. **Alpine Linux** (XFCE)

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

Bu proje, **LinuxDroidMaster** tarafından geliştirilen açık kaynaklı [Termux-Desktops](https://www.google.com/search?q=https%3A%2F%2Fgithub.com%2FLinuxDroidMaster%2FTermux-Desktops) projesinden esinlenerek hazırlanmıştır.

* **GitHub:** [LinuxDroidMaster/Termux-Desktops](https://www.google.com/search?q=https%3A%2F%2Fgithub.com%2FLinuxDroidMaster%2FTermux-Desktops)
* **YouTube:** [@LinuxDroidMaster](https://www.google.com/search?q=https%3A%2F%2Fwww.youtube.com%2F%40LinuxDroidMaster)

Orijinal projenin geliştiricisine ve katkıda bulunan herkese teşekkürler.

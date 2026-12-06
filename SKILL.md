---
name: gemini-onay
description: Antigravity (Gemini) masaüstü uygulamasındaki "Allow ...?" komut izin sorularını otomatik onaylayan arka plan betiği. "gemini onay", "antigravity onay", "sürekli onay istiyor", "beni bekliyor", "otomatik onay", "afk kalacağım antigravity" deyince tetikle.
---

# gemini-onay

Antigravity "This computer = Request Review" konumunda olduğu ve %USERPROFILE%.gemini/config/config.json bozuk olduğu için (7 Ara 2026: dosya başı kesik, bloklar tekrarlı; ayar kaydedilemiyor) her komutta onay soruyor. Bu betik o soruları Claude/kullanıcı yerine onaylar.

## Başlat (gizli pencere)
```powershell
Get-CimInstance Win32_Process | ? CommandLine -match 'oto_onay' | % { Stop-Process -Id $_.ProcessId -Force }
Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','C:\Users\afuuu\.claude\skills\gemini-onay\oto_onay.ps1'
```
Kanıt: 20 sn sonra kayıtta "onaylandi" satırları görünmeli.

## Durdur
```powershell
Stop-Process -Id (Get-Content $env:TEMP\ag_oto_onay.pid)
```

## Nasıl çalışır
- 3 sn'de bir Windows UI Automation ile Antigravity penceresinde adı `Submit ↵` olan düğmeyi arar; bulursa varsayılan seçenekle ("Yes, allow this time") Invoke eder.
- Soru metni yasak listeye uyarsa (logout, instance delete/restart, rm -rf, git reset/clean/stash/restore/force push, Remove-Item -Recurse, docker down, wsl --shutdown/unregister, dockerd, DROP TABLE) BASMAZ, "BEKLETILDI" yazar → kullanıcıya/koordinatöre sor.
- Kayıt: D:\Masaustu\afuproject\_gorev\antigravity_oto_onay.log

## Tuzaklar
- Düğme adı "Submit" değil "Submit ↵" — tam eşleşme bulmaz, `-like 'Submit*'` kullan.
- PowerShell `-replace` ile betik yamamak dosyayı bozdu (`$_` yer tutucu oldu); düzenlemeyi Write/Edit ile yap.
- Ctrl+, kısayolu öndeki ChatGPT'nin ayarlarını açtı; pencereye tıklamadan önce SetForegroundWindow.
- Kalıcı çözüm: config.json onarılıp Settings → Permissions → This computer = Turbo yapılırsa betiğe gerek kalmaz (onarım öncesi dosyayı yedekle).

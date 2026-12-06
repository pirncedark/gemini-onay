# Antigravity oto-onay: izin kutusu cikinca "Submit" (varsayilan: Yes, allow this time) basar.
# Tehlikeli komut gorurse basmaz, kayda yazar. Durdur: Stop-Process -Id (Get-Content $env:TEMP\ag_oto_onay.pid)
Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
$log = if ($env:AG_ONAY_LOG) { $env:AG_ONAY_LOG } else { Join-Path $env:TEMP "antigravity_oto_onay.log" }
$PID | Set-Content "$env:TEMP\ag_oto_onay.pid"
$yasak = 'logout|instance/delete|instance/restart|/restart/|rm -rf|git reset|git push --force|git clean|git stash|git restore|git checkout --|Remove-Item.*-Recurse|Format-Volume|DROP TABLE|docker (compose )?down|wsl --unregister|wsl --shutdown|dockerd'
$A = [Windows.Automation.AutomationElement]
$T = [Windows.Automation.TreeScope]
$Tum = [Windows.Automation.Condition]::TrueCondition
function Yaz($m){ "$(Get-Date -f 'HH:mm:ss') $m" | Add-Content $log -Encoding utf8 }
Yaz "basladi"
while ($true) {
  try {
    $p = Get-Process Antigravity -ErrorAction SilentlyContinue | ? MainWindowHandle -ne 0 | select -First 1
    if ($p) {
      $hepsi = $A::FromHandle($p.MainWindowHandle).FindAll($T::Descendants, $Tum)
      $btn = $hepsi | ? { $_.Current.Name -like 'Submit*' -and $_.Current.ControlType.ProgrammaticName -eq 'ControlType.Button' } | select -First 1
      if ($btn) {
        $txt = ($hepsi | % { $_.Current.Name } | ? { $_ -match '^Allow |^Yes, and always allow' } | select -First 2) -join ' | '
        if ($txt -match $yasak) { Yaz "BEKLETILDI (yasak): $txt"; Start-Sleep 30 }
        else {
          $btn.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke()
          Yaz "onaylandi: $($txt.Substring(0,[Math]::Min(200,$txt.Length)))"
          Start-Sleep 2
        }
      }
    }
  } catch { Yaz "hata: $($_.Exception.Message)" }
  Start-Sleep 3
}

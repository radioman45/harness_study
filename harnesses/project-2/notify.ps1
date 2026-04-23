# 완료 시각 기록
$log = "harnesses/project-2/completion.log"
$stamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path $log -Value "$stamp 완료"

# 화면 팝업
Add-Type -AssemblyName PresentationFramework
[System.Windows.MessageBox]::Show('작업 완료!', 'Claude Code') | Out-Null

#!/usr/bin/env bash

# 완료 시각 기록
echo "$(date '+%Y-%m-%d %H:%M:%S') 완료" >> "harnesses/project-2/completion.log"

# 화면 팝업 (백그라운드 실행 — 대화 블로킹 방지)
powershell.exe -NonInteractive -WindowStyle Hidden -Command \
  "Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('작업 완료!', 'Claude Code') | Out-Null" &

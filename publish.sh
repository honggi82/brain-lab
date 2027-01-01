#!/usr/bin/env bash
# 연구실 홈페이지 내용을 GitHub Pages에 배포한다.
# 사용법: ./publish.sh "커밋 메시지"
set -e
cd "$(dirname "$0")"
MSG="${1:-홈페이지 내용 업데이트}"
git add -A
if git diff --cached --quiet; then
  echo "변경 사항 없음"
else
  git commit -m "$MSG"
fi
git pull --rebase origin main
git push origin main
echo "배포 완료: https://honggi82.github.io/brain-lab (1~2분 후 반영)"

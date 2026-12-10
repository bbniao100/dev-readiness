#!/usr/bin/env bash
# 重新生成给 Claude 桌面版、网页版上传用的压缩包。
# 压缩包里必须是 dev-readiness-check/SKILL.md 这一层结构，不能把文件直接放在根上。
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p release
rm -f release/dev-readiness-check.zip
(cd skills && zip -qr ../release/dev-readiness-check.zip dev-readiness-check -x '*.DS_Store')
unzip -l release/dev-readiness-check.zip

@echo off
REM RuyiDailyStockAnalysis CSS 急救脚本
REM 用法: restore-css.bat  (从 index.css.base 恢复)

set SRC=apps\dsa-web\src\index.css
set BAK=apps\dsa-web\src\index.css.base

if not exist "%BAK%" (
    echo [错误] 备份文件不存在: %BAK%
    echo 请先从 GitHub 下载原始文件:
    echo https://raw.githubusercontent.com/ZhuLinsen/daily_stock_analysis/main/apps/dsa-web/src/index.css
    exit /b 1
)

echo 恢复中...
copy /Y "%BAK%" "%SRC%"
echo ✅ 已从 %BAK% 恢复到 %SRC%
echo 请重新执行 npm run build

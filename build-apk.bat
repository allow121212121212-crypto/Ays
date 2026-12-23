@echo off
chcp 65001 >nul
echo ========================================================
echo   بناء ملف APK لتطبيق مساعد الذكاء الاصطناعي للأندرويد
echo ========================================================
echo.
echo [1/4] تثبيت حزم Capacitor...
call npm install
if %errorlevel% neq 0 (
    echo خطأ: تأكد من تثبيت Node.js على جهازك.
    pause
    exit /b %errorlevel%
)

echo [2/4] تهيئة مشروع Android...
if not exist "android\gradlew.bat" (
    call npx cap add android
)

echo [3/4] مزامنة ملفات التطبيق مع Android...
call npx cap sync android

echo [4/4] تجميع وبناء ملف APK (Debug)...
cd android
call gradlew.bat assembleDebug
if %errorlevel% neq 0 (
    echo.
    echo ملاحظة: لبناء APK محلياً يجب توفر Android SDK / JAVA_HOME.
    echo يمكنك أيضاً رفع المجلد إلى GitHub ليتم بناء ملف APK سحابياً مجاناً!
    pause
    exit /b %errorlevel%
)

echo.
echo ========================================================
echo   تم بناء ملف APK بنجاح! تجده في المسار التالي:
echo   android\app\build\outputs\apk\debug\app-debug.apk
echo ========================================================
pause

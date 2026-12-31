# تشغيل الفحص على بيّنة (النسخة التجريبية بس)

```bash
gh workflow run agent-testers.yml \
  -f source_repo=Moe-gh/ERTHI -f app_id=sa.bayina.app \
  -f android_build='npm ci --ignore-scripts --no-audit --no-fund && ERTH_DEMO=1 npx vite build --outDir dist-app && npx cap sync android && cd android && ./gradlew --no-daemon assembleDebug' \
  -f apk_path=android/app/build/outputs/apk/debug/app-debug.apk \
  -f ios_build="npm ci --ignore-scripts --no-audit --no-fund && ERTH_DEMO=1 npx vite build --outDir dist-app && npx cap sync ios && xcodebuild -project ios/App/App.xcodeproj -scheme App -configuration Debug -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' -derivedDataPath build CODE_SIGNING_ALLOWED=NO build" \
  -f ios_app_path=build/Build/Products/Debug-iphonesimulator/App.app \
  -f android_personas=layla,anna -f ios_personas=amira,clara \
  -f brief=briefs/bayina.md
```

- الأسرار (Settings → Secrets → Actions): `CLAUDE_CODE_OAUTH_TOKEN` (من `claude setup-token`)، `SOURCE_REPO_TOKEN` (توكن قراءة بس لـ Moe-gh/ERTHI)، `ARTIFACT_PASSPHRASE`.
- المفتاح الخاص لفك التقارير عند Claude فقط، مو في المستودع.
- التطبيق المفحوص = النسخة التجريبية (بيانات وهمية)، ما يتصل بأي خادم.

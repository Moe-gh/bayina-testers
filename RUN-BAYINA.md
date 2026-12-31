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

## الفحص الكبير قبل رفع التطبيق للمتجر (12 مختبرًا: 6 أندرويد و6 آيفون)

من صفحة Actions ← Agent testers ← Run workflow، غيّر خانتين بس:
- Android personas: `layla,anna,saad,hessa,faisal,noura`
- iOS personas: `amira,clara,abdullah,reem,khalid,lama`

| المختبر | الجهاز | وش يفحص |
| --- | --- | --- |
| layla | Pixel 6، عربي | الرئيسية والدخول والمسار الأساسي |
| anna | جوال صغير، خط كبير | القراءة والأزرار الصغيرة |
| saad | Pixel 7، وضع ليلي، نت بطيء | مدير التركة: دفعة إيجار ومصروف والكشف |
| hessa | Pixel 3a (أندرويد 10 قديم)، خط كبير | وريثة: المتبقي وتفسيره واستفسار |
| faisal | Pixel 8، جوال إنجليزي، عمى ألوان | الواجهة الإنجليزية وملف أملاك بشريكين |
| noura | تابلت أندرويد | القائمة الجانبية والجداول بعرض كبير |
| amira | iPhone 16 Pro، عربي | المسار الأساسي والاتجاه من اليمين |
| clara | iPhone SE | الشاشة الصغيرة |
| abdullah | iPhone 16 Pro Max، وضع ليلي | السحوبات والأرقام والمهام ومطابقة الكشف |
| reem | iPad mini، خط كبير جدًا | وريثة: الكشف والمستندات والرد على قرار |
| khalid | iPhone 16، تقليل الحركة | مدير تركة: وريث جديد والأنصبة ومصروف على الأبناء |
| lama | iPhone 16 Plus، تباين عالٍ وخط كبير جدًا | وريثة: طلب سحب وفاتورة ومتابعتها |

كل مختبر يصرف من حد استخدام Claude، فالفحص الكبير مرة قبل كل رفع للمتجر، والعادي بالأربعة الأساسيين.

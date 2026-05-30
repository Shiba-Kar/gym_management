# thinkly

flutter pub run build_runner build
flutter clean && flutter pub get && flutter pub upgrade && flutter pub run build_runner watch -d
 adb shell am start -W -a android.intent.action.VIEW -d "https://webapp.thinkly.me/forgot_password?userId=dsad\&secret=dsaddsadsadsa\&expire=dsadadsa"
 adb shell am start -W -a android.intent.action.VIEW -d "https://webapp.thinkly.me/home/feeds/66da5d4e002134d33f45"
 adb shell am start -W -a android.intent.action.VIEW -d "https://webapp.thinkly.me/home/spaces/66a8bc36002282f7354a/space_profile"
 adb shell am start -W -a android.intent.action.VIEW -d "https://webapp.thinkly.me/guest_join?userId=66f3c74bef19e4f0f9a1&secret=f8a5e4458521f4842ab2dc43966aa098fc5a3a42ba3db1c93f0544cfb6af36db&expire=2024-11-19T05%3A28%3A56.785%2B00%3A00&project=66853ba40007f0b6a9fc"

 xcrun simctl openurl booted https://webapp.thinkly.me/guest_join?userId=66f3c74bef19e4f0f9a1



http://localhost:59383/guest_join?userId=674ff2a434a15f334a8e&secret=ddf1d4a1c16e66f93cfc3f9ec3549a3f25e165a83a4a2d8e460d026f1030a865&expire=2024-12-06T05%3A53%3A08.695%2B00%3A00&project=66853ba40007f0b6a9fc

shorebird patch --platforms android

shorebird patch ios
shorebird release android --artifact apk

flutter run -d chrome --web-renderer html

git remote set-url origin git@gobal.github.com:Shiba-Kar/thinkly.git


rm -rf Pods Podfile.lock build .symlinks
flutter clean
flutter pub get
pod deintegrate
pod update
pod install
flutter build ios

 D/callGcSupression(25976): java.lang.NullPointerException: Attempt to invoke virtual method 'java.lang.Object java.lang.reflect.Method.invoke(java.lang.Object, java.lang.Object[])' on a null object reference
D/ScrollOptim [SceneManager](25976): updateCurrentActivity: mCurrentActivityName=com.linusu.flutter_web_auth_2.CallbackActivity, isOptEnable=true, isAnimAheadEnable=true, isFrameInsertEnable=true, InsertNum=1, isEnabledForScrollChanged=false
D/ActivityThread(25976): ComponentInfo{com.me.digicita.thinkly/com.linusu.flutter_web_auth_2.CallbackActivity} checkFinished=true 1
D/ScrollOptim [SceneManager](25976): updateCurrentActivity: mCurrentActivityName=null, isOptEnable=true, isAnimAheadEnable=true, isFrameInsertEnable=true, InsertNum=1, isEnabledForScrollChanged=false

 https://webapp.thinkly.me/forgot_password?userId=66adca653daedc118b4f&secret=fbea07ae98102329f4ea65f08e985193b4b5ec414339a269e7966dcb4e0c4b5862a7cb310c6c9d1126c3fc0c440f3ab80e334e18004bdcedf12dbbf1ba45cb72e3017e6ae3e137607e77e5587c57206f46ad2889c8f06c9421c8e1b0edc48cc35403bdb120845147160e84a9fddbdb7770a363b18ff09730b3d31a9d2681eb49&expire=2024-08-12+11%3A01%3A03.551

  adb shell am start -W -a android.intent.action.VIEW -d "https://webapp.thinkly.me/forgot_password?userId=66adca653daedc118b4f\&secret=fbea07ae98102329f4ea65f08e985193b4b5ec414339a269e7966dcb4e0c4b5862a7cb310c6c9d1126c3fc0c440f3ab80e334e18004bdcedf12dbbf1ba45cb72e3017e6ae3e137607e77e5587c57206f46ad2889c8f06c9421c8e1b0edc48cc35403bdb120845147160e84a9fddbdb7770a363b18ff09730b3d31a9d2681eb49\&expire=2024-08-12+11%3A01%3A03.551"
```cmd
 [GoRouter] Full paths for routes:
           ├─/ (Widget)
           ├─/startup (Widget)
           ├─/onboarding (Widget)
           ├─ (ShellRoute)
           │ ├─/home (Widget)
           │ │ └─ (ShellRoute)
           │ │   └─/home/spaces/:id (Widget)
           │ │     ├─/home/spaces/:id/space_profile (Widget)
           │ │     │ └─/home/spaces/:id/space_profile/author_profile/:id (Widget)
           │ │     ├─/home/spaces/:id/feed_details (Widget)
           │ │     ├─/home/spaces/:id/chats/:id (Widget)
           │ │     └─/home/spaces/:id/lives/:id (Widget)
           │ ├─/profile (Widget)
           │ │ └─/profile/edit (Widget)
           │ ├─/library (Widget)
           │ ├─/discover (Widget)
           │ ├─/live (Widget)
           │ ├─/create_space (Widget)
           │ └─/notifications (Widget)
           └─ (ShellRoute)
             ├─/login (Widget)
             └─/registration (Widget)
               └─/registration/interests (Widget)
```

- iOS

    ```cmd
    flutter clean
    flutter pub get
    pod deintegrate
    pod cache clean --all
    pod update
    pod install

    ```

    1. on create space add if he is a space owner


    lk token create \
  --api-key devkey --api-secret secret \
  --join --room test_room --identity user786786 \
  --valid-for 2400h

  lk token create \
  --api-key devkey --api-secret secret \
  --join --room test_room --identity user123 \
  --valid-for 2400h


  lk room join \
  --url ws://192.168.238.217:7880 \
  --api-key devkey --api-secret secret \
  --publish-demo --identity bot1_user \
  test_room

  livekit-server --dev --bind 0.0.0.0



openssl genrsa -out ALDencryption.key 3072
openssl req -new -key ALDencryption.key -out csr3072ALDEncrypt.certSigningRequest -subj "/emailAddress=shibaprasadkar50@icloud.com, CN=Shiba Kar, C=IE"
openssl genrsa -out ALDsigning.key 3072
openssl req -new -key ALDsigning.key -out csr3072ALDSigning.certSigningRequest -subj "/emailAddress=shibaprasadkar50@icloud.com, CN=Shiba Kar, C=IE"



```

The configured version of Java detected may conflict with the Gradle version in your new Flutter app.

To keep the default AGP version Gradle version 8.3, download a compatible Java version
(Java 17 <= (Java 17 <= compatible Java version < Java 21) Java version < Java 21). Configure this Java version
globally for Flutter by running:

  flutter config --jdk-dir=<JDK_DIRECTORY>


Alternatively, to continue using your configured Java version, update the Gradle
version specified in the following file to a compatible Gradle version (compatible Gradle version range: 8.4 - 8.7):
/Users/admin/Desktop/teacherapp/android/gradle/wrapper/gradle-wrapper.properties

You may also update the Gradle version used by running
`./gradlew wrapper --gradle-version=<COMPATIBLE_GRADLE_VERSION>`.

See
https://docs.gradle.org/current/userguide/compatibility.html#java for details
on compatible Java/Gradle versions, and see
https://docs.gradle.org/current/userguide/gradle_wrapper.html#sec:upgrading_wrapper
for more details on using the Gradle Wrapper command to update the Gradle version
used.
```

set APPWRITE_API_KEY=standard_9e7e234018513e25d638dd3fa61b938e13deccbf092fdbe9ac39e0ed84729e6d12020f02d2f22da1a7e23a750f53c53dabf390cdb11350b8a969fbf5b1be63998618bba35eb97a907df87663890d3a9b16ea6298da71ab5b5c59dbcd11b1ca2ab2f7bc0efa1b91d68503b70763b69607d640a01f054685c88d344a71027a985f set APPWRITE_PROJECT_ID=683daf37002395b920e2 set APPWRITE_ENDPOINT=https://api.karsmiths.com/v1
```

appwrite projects create --project-id 689d62ec002307011781 --name Equipment Management System --team-id 
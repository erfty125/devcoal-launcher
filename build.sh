ANDROID_NDK_HOME=~/android-ndk-r27d ./build_native.sh &&
#/ANDROID_HOME=~/android-sdk ./gradlew clean
ANDROID_HOME=~/android-sdk ./gradlew :doom:assembleRelease &&
apksigner sign --ks my-release-key.jks --out app-release-signed.apk ./doom/build/outputs/apk/release/doom-release-unsigned.apk 

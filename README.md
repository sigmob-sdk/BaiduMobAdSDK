# BaiduMobAdSDK for iOS

SwiftPM tag `10.70.0` wraps [Baidu SDK `10.070`](https://github.com/baidumobsdk/iosmobsdk/tree/10.070). The original binary, resources and MIT license are preserved. The SDK supports iOS arm64 devices.

Add the `BaiduMobAdSDK` product and set `-ObjC` in the app target’s Other Linker Flags. Baidu loads `baidumobadsdk.bundle` from the root of the app bundle. Add `Sources/BaiduMobAdSDKSupport/Resources/baidumobadsdk.bundle` to the app target’s Copy Bundle Resources, or copy it from the generated `BaiduMobAdSDK_BaiduMobAdSDKSupport.bundle` into the app’s resources during the build.

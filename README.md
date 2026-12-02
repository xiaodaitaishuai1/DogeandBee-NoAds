# DogeandBee 无广告重打包

成品为 DogeandBee-NoAds.apk，包名为 com.sw.bhgg，版本为 1.0.6。可编辑工程在 apktool-project，包含 Smali、Android 资源和 Unity 编译产物。

在本目录运行以下命令即可重新打包。

```powershell
.\rebuild.ps1
```

脚本优先使用现有工程。首次从原始 APK 生成工程时，脚本会安装 UnityPy 并更新奖励按钮图片。需要 Java 17、Python 3.12、Apktool 2.7.0 和 Android Build Tools 36.0.0。可用 -ApktoolJar 和 -BuildTools 指定工具位置，用 -ProjectDir 和 -OutputApk 指定另一份工程与成品。

默认签名保存在 .signing\dogeandbee-test.p12。保留此文件，可以在同一设备上覆盖安装以后重建的版本。用原版签名才能覆盖安装原版。

patch_il2cpp.py 按 ABI 校验并修改 Unity 原生库。直接领取继续走游戏的本地奖励逻辑，主领奖入口在 375 毫秒内只接受一次，发奖后立即写入本地存档。prepare_project.py 清理 Android 广告 SDK 并移除启动时的联网检查。patch_reward_art.py 更新奖励按钮和提示图。

Android Studio 的 API 30 Google APIs x86_64 模拟器可通过 ARM 转译分别运行两个 ABI。此机使用 Host GPU 和 OpenGL ES 3.1。广告服务与广告 SDK 已移除，联网测试仍观察到原有 Flurry 和 Tenjin 统计请求。

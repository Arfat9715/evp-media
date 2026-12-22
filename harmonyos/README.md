# EVP Media on HarmonyOS (Huawei)

EVP Media should run for everyone, including people with Huawei phones.
This folder is where the HarmonyOS version will live. Here is the honest
plan:

## Older HarmonyOS (HarmonyOS 1–4)

Older HarmonyOS can run Android apps, so the Android file
(`EVP-Media-Android.apk`) should install and work on these phones. If you
have one, please test it and tell us how it went — see
[TESTING.md](../TESTING.md).

## HarmonyOS NEXT (HarmonyOS 5 and newer)

HarmonyOS NEXT does not run Android apps, so the APK will not work there.
A separate, native HarmonyOS version of EVP Media is **planned**, built
with Huawei's own tools (ArkTS / ArkUI in DevEco Studio), reusing the same
player design and features.

**Status: planned, not built yet.** There is no HarmonyOS NEXT build to
download today, and we will not pretend otherwise. This folder will hold
that project's source code when work begins.

## Can you help?

If you know HarmonyOS development, or you have a HarmonyOS NEXT phone and
can test, you are warmly invited. Open an issue in this repository.
EVP Media is completely free and open source, with no profit behind it —
developers are invited to modify it, improve it, collaborate, help each
other, and keep it open source for everyone.

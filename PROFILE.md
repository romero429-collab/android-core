# Play assembly

Verified against Contract 1. Gemini's line "Rust + Mojo + Kotlin + Expo" is not the store build.

| Layer | What ships |
|---|---|
| 1 | The same Rust kernel as tag `v1`. |
| 2 | `//operator/synthetic_mobile:synthetic_layer2_android` with `-Wl,-z,max-page-size=16384`. Handshake `1`. Mojo is not the Play artifact. |
| 6 | Kotlin calls the JNI bridge. The library is `core_build_kernel`. |
| 5 | A caller. Play does not require Expo. The caller does not hold a boot token. |

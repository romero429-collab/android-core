# Play assembly

Verified against Contract 1, tag `v1`. Fire OS and Vega are not one profile.

| Layer | What this repository builds |
|---|---|
| 1 | The Rust kernel, with handshake `2` removed. Synthetic `1` routes to the operator. Anything else reroutes to the host. |
| 2 | `//operator/synthetic_mobile:synthetic_layer2_android` with `-Wl,-z,max-page-size=16384`. Handshake `1`. Mojo is not a Bazel target. |
| 3 | `bridge/kernel.h` and the outer door. The bridge does not complete a job. |
| 4 | `core-host`. It registers handshake `1` or `0`. |
| 5 | A caller. It sends door lines and does not hold a token. |
| 6 | Kotlin through the JNI bridge in [adapters/expo-core-bridge/android](adapters/expo-core-bridge/android). Not Swift. |

Vega is not this profile. It uses `amazon-core`. The synthetic operator is the compute seat: integer `dot` is the only committed result, and Layer 1 recomputes it. The advisory ops stay outside the hash. That is not Mojo's compiler and not Mojo's throughput.

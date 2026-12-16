# Play store model

Shipping artifact: `//operator/synthetic_mobile:synthetic_layer2_android`.
Linker: `-Wl,-z,max-page-size=16384`.
Handshake: 1, synthetic. Any other code reroutes to the host. Native Mojo is not a handshake on this fork.
Mojo is not the Play artifact.

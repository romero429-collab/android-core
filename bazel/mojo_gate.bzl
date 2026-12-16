"""Play Layer 2.

Android links the synthetic operator. Handshake code is 1.
There is no Mojo target in this repository.
The C stub (handshake code 0) stays as an explicit fallback.
The 16 KB shared library is //operator/synthetic_mobile:synthetic_layer2_android.
"""

load("@rules_cc//cc:defs.bzl", "cc_library")

def synthetic_compute_layer(
        name,
        stub_hdrs,
        stub_srcs,
        visibility = None):
    """The linkable Layer 2 artifact for a Play build.

    Args:
        name: Target the host links beside the Rust core.
        stub_hdrs: C header for the stub.
        stub_srcs: C stub. Handshake returns 0 and execute returns -1.
        visibility: Visibility of the synthetic target.
    """
    cc_library(
        name = name + "_mobile_stub",
        hdrs = stub_hdrs,
        srcs = stub_srcs,
        includes = ["operator/include"],
        linkstatic = True,
        visibility = ["//visibility:public"],
    )

    cc_library(
        name = name,
        hdrs = stub_hdrs,
        includes = ["operator/include"],
        deps = ["//operator/synthetic_mobile:synthetic_layer2"],
        visibility = visibility,
    )

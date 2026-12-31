load("//tests:upstream.bzl", "SUITES")

http_archive(
    name = "source",
    urls = ["https://codeload.github.com/intel/isa-l/tar.gz/refs/tags/v2.32.1"],
    sha256 = "d9f7179ab0e14a3db9b610fac22793854a1435e8423ec9ce07f4cbedc5f92f5e",
    strip_prefix = "isa-l-2.32.1",
    type = "tar.gz",
    sub_targets = {
        "include": ["include"],
        "igzip": ["igzip"],
        "crc": ["crc"],
        "ec": ["erasure_code"],
    } | {"test_" + name: [path] for name, path in SUITES.items()},
    visibility = ["//tests:"],
)

cxx_genrule(
    name = "build",
    srcs = ["build.sh"],
    cmd = """bash "$SRCDIR/build.sh" "$(location :source)" "$OUT" $(cc) $(ar) $(cppflags) $(cflags)""",
    outs = {
        "include": ["include"],
        "static": ["libisal.a"],
        "shared": ["libisal.so.2"],
    },
)

prebuilt_cxx_library(
    name = "isal",
    header_dirs = [":build[include]"],
    static_lib = ":build[static]",
    static_pic_lib = ":build[static]",
    shared_lib = ":build[shared]",
    soname = "libisal.so.2",
    visibility = ["PUBLIC"],
)

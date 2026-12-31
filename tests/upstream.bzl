SUITES = {
    "gf_vect_mul": "erasure_code/gf_vect_mul_test.c",
    "erasure_code": "erasure_code/erasure_code_test.c",
    "gf_inverse": "erasure_code/gf_inverse_test.c",
    "erasure_code_update": "erasure_code/erasure_code_update_test.c",
    "gf_vect_mul_base": "erasure_code/gf_vect_mul_base_test.c",
    "gf_vect_dot_prod_base": "erasure_code/gf_vect_dot_prod_base_test.c",
    "gf_vect_dot_prod": "erasure_code/gf_vect_dot_prod_test.c",
    "gf_vect_mad": "erasure_code/gf_vect_mad_test.c",
    "erasure_code_base": "erasure_code/erasure_code_base_test.c",
    "xor_gen": "raid/xor_gen_test.c",
    "pq_gen": "raid/pq_gen_test.c",
    "xor_check": "raid/xor_check_test.c",
    "pq_check": "raid/pq_check_test.c",
    "crc16_t10dif": "crc/crc16_t10dif_test.c",
    "crc16_t10dif_copy": "crc/crc16_t10dif_copy_test.c",
    "crc64_funcs": "crc/crc64_funcs_test.c",
    "crc32_funcs": "crc/crc32_funcs_test.c",
    "igzip_rand": "igzip/igzip_rand_test.c",
    "igzip_wrapper_hdr": "igzip/igzip_wrapper_hdr_test.c",
    "checksum32_funcs": "igzip/checksum32_funcs_test.c",
    "mem_zero_detect": "mem/mem_zero_detect_test.c",
    "version": "misc/version_test.c",
}

def register_tests():
    native.prebuilt_cxx_library(
        name = "fixtures",
        header_only = True,
        header_dirs = ["//:source[include]", "//:source[igzip]", "//:source[crc]", "//:source[ec]"],
    )
    for name in SUITES:
        native.cxx_test(
            name = name,
            srcs = ["//:source[test_" + name + "]"],
            deps = ["//:isal", ":fixtures"],
            link_style = "static_pic",
            preprocessor_flags = ["-Dx86_64", "-UNDEBUG"],
            compiler_flags = ["-O2"],
            linker_flags = ["-lm"],
        )

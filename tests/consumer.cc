#include <isa-l.h>
#include <isa-l/erasure_code.h>
#include <cstring>

int main() {
    unsigned char matrix[6], tables[64];
    unsigned char a[64] = {1, 2, 3}, b[64] = {3, 2, 1}, parity[64] = {};
    unsigned char* src[] = {a, b};
    unsigned char* dst[] = {parity};
    gf_gen_rs_matrix(matrix, 3, 2);
    ec_init_tables(2, 1, matrix + 4, tables);
    ec_encode_data(64, 2, 1, tables, src, dst);
    for (int i = 0; i < 64; ++i) {
        if (parity[i] != (a[i] ^ b[i])) return 1;
    }
    return 0;
}

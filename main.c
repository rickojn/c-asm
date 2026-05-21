#include <stdio.h>

/* Declaration matches the asm label exported via 'global vec_add' */
void vec_add(const float *a, const float *b, float *out, int n);

int main(void) {
    float a[]   = {1.0f, 2.0f, 3.0f, 4.0f};
    float b[]   = {10.0f, 20.0f, 30.0f, 40.0f};
    float out[4] = {0};
    int   n     = 4;

    vec_add(a, b, out, n);

    for (int i = 0; i < n; i++) {
        printf("out[%d] = %.1f\n", i, out[i]);
    }
    return 0;
}
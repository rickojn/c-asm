; vec_add.asm  — Intel syntax, assembled with nasm
; void vec_add(const float *a, const float *b, float *out, int n)
;
; System V AMD64 ABI:
;   rdi = a, rsi = b, rdx = out, ecx = n
;   Caller-saved: rax rcx rdx rsi rdi r8-r11
;   Callee-saved: rbx rbp r12-r15  (we don't touch any of them here)

section .text
global vec_add

vec_add:
    test    ecx, ecx          ; if n == 0, nothing to do
    jle     .done

.loop:
    movss   xmm0, [rdi]       ; xmm0 = a[i]
    addss   xmm0, [rsi]       ; xmm0 += b[i]
    movss   [rdx], xmm0       ; out[i] = xmm0

    add     rdi, 4            ; a     += sizeof(float)
    add     rsi, 4            ; b     += sizeof(float)
    add     rdx, 4            ; out   += sizeof(float)
    dec     ecx               ; --n
    jnz     .loop             ; loop if n != 0

.done:
    ret
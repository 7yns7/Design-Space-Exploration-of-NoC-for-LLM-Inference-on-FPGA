#include "xil_io.h"
#include "xil_cache.h"
#include "xil_printf.h"
#include "xparameters.h"

// Simple fixed-point matmul demo controlled by PS.
// Uses BRAM0=A, BRAM1=B, BRAM2=C and matmul_0 control regs.

#define MATMUL_CTRL_BASE XPAR_MATMUL_0_S_AXI_CONTROL_BASEADDR
#define BRAM_A_BASE      XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#define BRAM_B_BASE      XPAR_AXI_BRAM_CTRL_1_S_AXI_BASEADDR
#define BRAM_C_BASE      XPAR_AXI_BRAM_CTRL_2_S_AXI_BASEADDR

// HLS control register offsets (standard Vivado HLS AXI-Lite)
#define REG_AP_CTRL   0x00
#define REG_A_ADDR    0x10
#define REG_B_ADDR    0x18
#define REG_C_ADDR    0x20
#define REG_N_SIZE    0x28

#define AP_START      0x01
#define AP_DONE       0x02

static void matmul_start(u32 a, u32 b, u32 c, u32 n) {
    Xil_Out32(MATMUL_CTRL_BASE + REG_A_ADDR, a);
    Xil_Out32(MATMUL_CTRL_BASE + REG_B_ADDR, b);
    Xil_Out32(MATMUL_CTRL_BASE + REG_C_ADDR, c);
    Xil_Out32(MATMUL_CTRL_BASE + REG_N_SIZE, n);
    Xil_Out32(MATMUL_CTRL_BASE + REG_AP_CTRL, AP_START);
}

static void matmul_wait_done(void) {
    while ((Xil_In32(MATMUL_CTRL_BASE + REG_AP_CTRL) & AP_DONE) == 0) {
        // busy wait
    }
}

int main(void) {
    const u32 n = 8;
    const u32 elems = n * n;

    Xil_DCacheDisable();

    // Init A and B in BRAM
    for (u32 i = 0; i < elems; i++) {
        // Simple pattern
        Xil_Out32(BRAM_A_BASE + (i * 4), i + 1);
        Xil_Out32(BRAM_B_BASE + (i * 4), (i % n) + 1);
        Xil_Out32(BRAM_C_BASE + (i * 4), 0);
    }

    xil_printf("PS: start matmul\r\n");
    matmul_start(BRAM_A_BASE, BRAM_B_BASE, BRAM_C_BASE, n);
    matmul_wait_done();
    xil_printf("PS: matmul done\r\n");

    // Read back a few values
    for (u32 i = 0; i < 4; i++) {
        u32 v = Xil_In32(BRAM_C_BASE + (i * 4));
        xil_printf("C[%lu]=%lu\r\n", (unsigned long)i, (unsigned long)v);
    }

    while (1) {
        // Idle
    }
    return 0;
}

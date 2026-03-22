#include "xil_io.h"
#include "xil_printf.h"
#include "xparameters.h"

// Simple MicroBlaze worker that fills BRAM1 with data and signals PS via BRAM0.
// BRAM0[0] = flag (0=idle, 1=ready)

#define BRAM0_BASE XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#define BRAM1_BASE XPAR_AXI_BRAM_CTRL_1_S_AXI_BASEADDR

#define FLAG_OFFSET 0x0000

int main(void) {
    const u32 n = 8;
    const u32 elems = n * n;

    xil_printf("MB: init B matrix\r\n");

    for (u32 i = 0; i < elems; i++) {
        Xil_Out32(BRAM1_BASE + (i * 4), (i + 3));
    }

    // Signal PS that B is ready
    Xil_Out32(BRAM0_BASE + FLAG_OFFSET, 1);
    xil_printf("MB: B ready\r\n");

    while (1) {
        // Idle
    }
    return 0;
}

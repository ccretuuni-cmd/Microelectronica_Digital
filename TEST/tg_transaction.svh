// Transaction class definition
// This class represents data_in, which is used to transfer the angle tangent value to the DUT. 
// It contains a single field called rand_x, a signed Q1.8 fixed-point value (1 integer/sign bit + 8 fractional bits) constrained to [-0.99, 0.99].

import tg_pkg::*;
class tg_transaction;
    rand logic signed [0:-8] rand_x; // Q1.8: 1 bit entero (signo) + 8 bits fraccionarios

    // Rango [-0.99, 0.99] en Q1.8: 0.99 * 2^8 = 253.44 -> 253 (9'h0FD), -253 (9'h103)
    constraint rango_rand_x {
        rand_x >= -9'sd253; // -0.98828125
        rand_x <=  9'sd253; //  0.98828125
    }

    // Method to display the value of rand_x
    function void display_info();
        $display("rand_x = %0d (0x%h) -> %f", rand_x, rand_x, real'(rand_x) / 256.0);
    endfunction

endclass
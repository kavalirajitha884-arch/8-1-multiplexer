`timescale 1ns/1ps

module mux_8to1_tb;

```
reg I0, I1, I2, I3;
reg I4, I5, I6, I7;
reg S2, S1, S0;

wire Y;

// Instantiate 8:1 Multiplexer
mux_8to1 uut (
    .I0(I0),
    .I1(I1),
    .I2(I2),
    .I3(I3),
    .I4(I4),
    .I5(I5),
    .I6(I6),
    .I7(I7),
    .S2(S2),
    .S1(S1),
    .S0(S0),
    .Y(Y)
);

initial begin

    // Generate VCD waveform
    $dumpfile("simulation/waveform.vcd");
    $dumpvars(0, mux_8to1_tb);

    // First input pattern
    I0=0; I1=1; I2=0; I3=1;
    I4=0; I5=1; I6=0; I7=1;

    // Select I0
    S2=0; S1=0; S0=0;
    #10;

    // Select I1
    S2=0; S1=0; S0=1;
    #10;

    // Select I2
    S2=0; S1=1; S0=0;
    #10;

    // Select I3
    S2=0; S1=1; S0=1;
    #10;

    // Select I4
    S2=1; S1=0; S0=0;
    #10;

    // Select I5
    S2=1; S1=0; S0=1;
    #10;

    // Select I6
    S2=1; S1=1; S0=0;
    #10;

    // Select I7
    S2=1; S1=1; S0=1;
    #10;

    // Second input pattern
    I0=1; I1=0; I2=1; I3=0;
    I4=1; I5=0; I6=1; I7=0;

    // Test all selections again
    S2=0; S1=0; S0=0;
    #10;

    S2=0; S1=0; S0=1;
    #10;

    S2=0; S1=1; S0=0;
    #10;

    S2=0; S1=1; S0=1;
    #10;

    S2=1; S1=0; S0=0;
    #10;

    S2=1; S1=0; S0=1;
    #10;

    S2=1; S1=1; S0=0;
    #10;

    S2=1; S1=1; S0=1;
    #10;

    $finish;

end

// Display simulation values
initial begin
    $monitor("Time=%0t | S2=%b S1=%b S0=%b | I0=%b I1=%b I2=%b I3=%b I4=%b I5=%b I6=%b I7=%b | Y=%b",
             $time, S2, S1, S0,
             I0, I1, I2, I3, I4, I5, I6, I7, Y);
end
```

endmodule

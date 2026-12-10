`default_nettype none

module tt_um_example (
    input  wire [7:0] ui_in,    // ui_in[3:0]=sensores, ui_in[4]=habilitacion
    output wire [7:0] uo_out,   // uo_out[0]=Alarma, uo_out[1]=Critica, uo_out[2]=Segura, uo_out[3]=Deshabilitado
    input  wire [7:0] uio_in,   // Entradas bidireccionales no usadas
    output wire [7:0] uio_out,  // Salidas bidireccionales no usadas
    output wire [7:0] uio_oe,   // Direccion bidireccional (0 = entrada)
    input  wire       ena,      // Habilitacion de tile
    input  wire       clk,      // Reloj
    input  wire       rst_n     // Reset activo en bajo
);

    wire [3:0] sensores   = ui_in[3:0];
    wire       habilitado = ui_in[4];
    wire [2:0] total_sensores = sensores[0] + sensores[1] + sensores[2] + sensores[3];

    assign uo_out[0] = habilitado & (total_sensores >= 3'd1); // Alarma activada
    assign uo_out[1] = habilitado & (total_sensores >= 3'd2); // Alerta critica
    assign uo_out[2] = habilitado & (total_sensores == 3'd0); // Condicion segura
    assign uo_out[3] = ~habilitado;                           // Sistema deshabilitado

    assign uo_out[7:4] = 4'b0000;
    assign uio_out     = 8'b00000000;
    assign uio_oe      = 8'b00000000;

    wire _unused = &{ena, clk, rst_n, ui_in[7:5], uio_in, 1'b0};

endmodule

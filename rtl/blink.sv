`timescale 1ns / 1ps
module blink (

    input logic i_clk,
    input logic i_rst,
    input logic i_btn,

    output logic [1:0] o_led,
    output logic [2:0] o_led_rgb  

);
    logic [5:0] leds;
    logic [31:0] ctr;
    logic btn_d;
    logic btn_pressed;
     
     
    
    //capture posedge
    always_ff @(posedge i_clk) begin
        if (i_rst) begin
           btn_d <= '0;
        end else 
           btn_d <= i_btn;
    end
    
    always_ff @(posedge i_clk) begin
        if (i_rst) begin
           btn_pressed <= '0;
        end else if ( i_btn && !btn_d)
           btn_pressed <= ~btn_pressed;
    end
    
    //assign btn_pressed = ~btn_d & i_btn;
  
    always_ff @(posedge i_clk)  begin
        if ( i_rst) begin
            leds <= 6'd1;
            ctr <= 32'd0;
        end
        else if ( !btn_pressed) 
            if (ctr == 32'h009F_FFFF ) begin //32'b0000_0000_1001_1111_1111_1111_1111_1111; ..........................................
                leds <= {leds[4:0],leds[5]};
                ctr <= 32'd0;   
            end
            else begin 
                leds <= leds;
                ctr <= ctr + 1;
            end  
    end

    assign o_led = leds[2:1];
    assign o_led_rgb = ~leds[5:3]; // !leds[5:3]
    
endmodule
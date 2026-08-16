// A fsm based traffic light controller which has following controls:
// there is one road and a pedestrian crossing, and a sensor is fixed at specific position to give the signals, which can be used to control pedestrian and traffic light.
// when ped_walk is enabled, the road_red is active and road_green is inactive.
`timescale 1ns/1ps

module traffic_light_controller_tb (
);
reg clk, rst, sensor_car;
wire road_green, road_yellow, road_red, ped_walk;

traffic_light_controller tlc (clk, rst, sensor_car, road_green, road_yellow, road_red, ped_walk);

always #5 clk = !clk;

initial begin
    clk = 1'b0;
    rst = 1'b0;
    sensor_car = 1'b0;
    $dumpfile("05_tlc.vcd");
    $dumpvars(0,traffic_light_controller_tb);
    $monitor("Time=%6tns | rst=%b | SENSOR=%b | RED=%b YELLOW=%b GREEN=%b PED=%b", $time, rst, sensor_car, road_green, ped_walk, road_red, road_yellow);
    #2 rst = 1'b1;
    #3 rst = 1'b0;
    repeat (10) begin
        #5; sensor_car = ($urandom_range(1, 100) <= 70) ? 1'b1 : 1'b0;
    end
    #50 sensor_car = 1'b0;
    #50 sensor_car = 1'b1;
    $display("=====---Emergency toggled---====");
    rst = 1'b1;
    #50;
    $display("=====---Situation controlled---====");
    rst = 1'b0;
    #210 $finish;
end

endmodule
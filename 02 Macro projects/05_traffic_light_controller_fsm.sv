// A fsm based traffic light controller which has following controls:
// there is one road and a pedestrian crossing, and a sensor is fixed at specific position to give the signals, which can be used to control pedestrian and traffic light.
// when ped_walk is enabled, the road_red is active and road_green is inactive.

module traffic_light_controller (
    input clk, rst, sensor_car,
    output reg road_green, road_yellow, road_red, ped_walk
);
localparam st_ped_walk = 2'b00;
localparam st_road_yellow = 2'b01;
localparam st_road_green = 2'b10;

reg [1:0] state, next_state;
reg [3:0] timer;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= st_ped_walk;
        timer <= 4'd0;
    end else begin
        state <= next_state;
        if (state != next_state) 
             timer <= 4'd0;
        else timer <= timer + 4'd1;
    end
end

always @(*) begin
    case (state)
        st_ped_walk : begin
            if (sensor_car && (timer >= 4'd5))
                next_state = st_road_yellow;
            else next_state = st_ped_walk;
        end
        st_road_yellow : begin
            if (sensor_car && (timer >= 4'd2)) 
                next_state = st_road_green;
            else next_state = st_road_yellow;
        end
        st_road_green : begin
            if (timer >= 4'd5)
                next_state = st_ped_walk;
           else next_state = st_road_green;
        end
        default: next_state = st_ped_walk;
    endcase
end

always @(*) begin
        road_green  = 1'b0;
        road_yellow = 1'b0;
        road_red    = 1'b0;
        ped_walk    = 1'b0;
    begin
        case (state)
            st_ped_walk: begin
                ped_walk = 1'b1;
                road_red = 1'b1;
            end
            st_road_yellow: begin
                road_yellow = 1'b1;
            end
            st_road_green: begin
                road_green = 1'b1;
            end
        endcase
    end
end
endmodule
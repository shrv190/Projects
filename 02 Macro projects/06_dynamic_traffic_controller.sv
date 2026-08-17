// Project name: Dynamic traffic light controller
// Working:
//  Has a four separate lane joining at a specific place
//  It gives priority to the specific lane according to the traffic incoming but also gives the priprity to the less priprity lane after a specific time to clear traffic in that lane
//  It has a emergency logic which on active give the priority to the lane in which emergency to the specific lane(It can also handle multi lane emergency condition) which works according to the separate emergency logic module

// The module priority module calculate the incoming traffic according to the 9 sensors and gives output according to the logic analysed
// If high traffic is analysed, the sensor_high output is high.
// If low traffic is analysed, sensor_low output is high.
// If emergency condition is analysed, the sensor_em output analysed is high
module priority (
    input clk, rst, s1, s2, s3, s4, s5, s6, s7, s8, s9,
    output sensor_high, sensor_low, sensor_em
);
    
endmodule

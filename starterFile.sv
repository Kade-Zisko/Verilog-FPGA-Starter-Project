//Module 1: Defines the physical connection between a light switch and a bulb

module light_switch(
    input logic switch1, //1 for on, 0 for off
    input logic switch2
    output logic blub //1 for on, 0 for off
);

    //Makes bulb state same as switch state
    assign blub = switch1 ^ switch2; //XOR operation: bulb is on if one switch is on, off if both are the same
    //logic symbols:
    // AND: & 
    // OR: |    
    // NOT: ~ flips value
    // XOR: ^ only on if one input is on (NOT BOTH or BOTH OFF)
    // NAND: ~& output 0 if all inputs are 1
    // NOR: ~| output 1 if all inputs are 0

endmodule //always end with endmodule

//Module 2: Testbench to simulate the light switch and bulb behavior

module switch_circuit();

//declare variables to instantiate the light switch module
logic t_switch; //test switch variable
logic t_blub; //test bulb variable

//Instantiate the light switch module with test variables
light_switch steve ( //like a class in C++ or C. Defines an instance of the module "class"
    .switch(t_switch),
    .blub(t_bulb)
);

initial begin //like int(main) in C/C++. Starting point of the simulation
    t_switch = 1; //initialize switch as off (0)
    #10; //give time for the circuit to stabilize (10 time units)
    $display("switch: %b, blub: %b", t_switch, t_blub); //almost exactly like printf in C/C++. Display the state of switch and bulb
$finish; //end the simulation
end //end the simulation with end keyword (like return 0; in C/C++)
endmodule //end the testbench module
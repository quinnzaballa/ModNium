// Create a module.

module counter (

    // Notes to take:
    // 1. you must start with Input or Output, this is similar when you make submodules on Logisim or similar apps.
    //    This area is your port list, technically the submodules pinout. I think you can imagine that.
    //
    // 2. After you assign that port as input or output, you have to declare what type it is;
    //    For example, is it a wire? connected from internal logic gate to output port? or a reg which is register,
    //    thats connected from a register to the output port. Take a note that you CANNOT assign 'reg' in input port
    //    ONLY on output ports. Coding this baby needs alot of mental visualization or graph you make on other visualizing Apps.

    input wire clk,
    output reg q
);

    initial begin
        q <= 1'b0;  // Used to create initial value, since the ff might be in unknown state.
    end
    
    // This is your drawing board, you can declare wire and registers; You dont have to say its a output or input.
    // thats only done in the port lists.

    // This is abit different, so this is a procedural block, if the clk goes high (edge sensitive) everything inside this block
    // gets processed in parallel unless you use if statements.

    // Assignments :
    // <= is standard, but if you think of using =, thats allowed, but the moment clk goes high, its values is commited during T_high/rise
    // while <= is commited when the clock ends or period ends, so BECAREFUL of using this, if you dont note this when making your pipeline,
    // you will probably cause garbage or outdated data.
    
    // <= Non Blocking Assigment - used to commit the value when the period ends. Think of a sticky paper, you can remove it and write another one on another sticky paper.
    // = Blocking Assigment      - used to commit during T_high/rise, so it wont see any new value after the period ends, so becareful. Think of this as a inkjet printer.
    //                             Once printed, you cant erase the print anymore, you have to print another one aka another posedge case

    // P.S. those explaination above are heavily dramatized, I only did that to make it more understandable when you visualize it.
    always @ (posedge clk) begin
        q <= ~q;
    end

endmodule
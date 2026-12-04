module Mini_CPU(
    input wire CLK,
    input wire RESET,
    output reg [7:0] RESULT
);

    reg [7:0] ACC;
    reg [3:0] PC;
    reg HALTED;
    reg [7:0] INSTRUCTION;

    // Instruction Memory
    always @(*) begin
        case (PC)
            4'd0: INSTRUCTION = 8'h15; // Load 5
            4'd1: INSTRUCTION = 8'h23; // Add 3
            4'd2: INSTRUCTION = 8'h34; // Subtract 4
            4'd3: INSTRUCTION = 8'h46; // XOR 6
            4'd4: INSTRUCTION = 8'h53; // AND 3
            4'd5: INSTRUCTION = 8'h61; // OR 1
            4'd6: INSTRUCTION = 8'h00; // HALT
            default: INSTRUCTION = 8'h00;
        endcase
    end

    // CPU Execution
    always @(posedge CLK or posedge RESET) begin

        if (RESET) begin
            PC <= 0;
            ACC <= 0;
            RESULT <= 0;
            HALTED <= 0;
        end

        else if (!HALTED) begin

            case (INSTRUCTION[7:4])

                4'h1: begin
                    ACC <= {4'b0000, INSTRUCTION[3:0]};
                    RESULT <= {4'b0000, INSTRUCTION[3:0]};
                end

                4'h2: begin
                    ACC <= ACC + INSTRUCTION[3:0];
                    RESULT <= ACC + INSTRUCTION[3:0];
                end

                4'h3: begin
                    ACC <= ACC - INSTRUCTION[3:0];
                    RESULT <= ACC - INSTRUCTION[3:0];
                end

                4'h4: begin
                    ACC <= ACC ^ INSTRUCTION[3:0];
                    RESULT <= ACC ^ INSTRUCTION[3:0];
                end

                4'h5: begin
                    ACC <= ACC & INSTRUCTION[3:0];
                    RESULT <= ACC & INSTRUCTION[3:0];
                end

                4'h6: begin
                    ACC <= ACC | INSTRUCTION[3:0];
                    RESULT <= ACC | INSTRUCTION[3:0];
                end

                4'h0: begin
                    HALTED <= 1;
                end

                default: begin
                    ACC <= ACC;
                end

            endcase

            PC <= PC + 1;

        end
    end

endmodule
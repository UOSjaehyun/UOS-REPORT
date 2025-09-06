
`timescale 1ns / 1ps
module tb_logic_gate;
  reg  a, b;                 // 테스트벤치가 구동할 입력
  wire x, y, z, p, q;        // DUT가 만들어낼 출력

  // DUT 인스턴스
  logic_gate dut(
    .a(a), .b(b),
    .x(x), .y(y), .z(z), .p(p), .q(q)
  );

  // 입력 패턴: 00 → 01 → 10 → 11
  initial begin
    a=0; b=0; #10;
    a=0; b=1; #10;
    a=1; b=0; #10;
    a=1; b=1; #10;
    #10 $stop;              // 시뮬 종료
  end
endmodule

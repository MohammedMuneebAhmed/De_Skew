`include deskew2.sv
module tb_deskew2;
  logic       i_clk;
  logic       i_rst;
  logic [3:0] i_stream1;
  logic [3:0] i_stream2;
  logic [7:0] o_stream;
  logic       o_aligned;

  deskew2 dut ( .i_clk(i_clk), .i_rst(i_rst), .i_stream1(i_stream1), .i_stream2(i_stream2), .o_stream(o_stream), .o_aligned(o_aligned) );
   always #5 i_clk = ~i_clk;

   task send (input [3:0]a , input [3:0]b);
     begin
	   i_stream1 = a;
	   i_stream2 = b;
	   @(posedge i_clk);
     end
   endtask

   initial
   begin
	$monitor("Time=%0t , Reset=%b , Stream1= %0h , Stream2= %0h , OutputStream= %0h , O_aligned= %b", $time,i_rst,i_stream1,i_stream2,o_stream,o_aligned);
	   i_clk = 1'b0;
	   i_rst = 1;

	   @(posedge i_clk);
	   @(posedge i_clk);
           i_rst = 0;
	   @(posedge i_clk);
    // ================= CASE 1 =================
    // i_stream1 = D A 0 B D F 6 9 C 7 6
    // i_stream2 = D 0 6 A C 9 D F 3 6 B

	     send('hD,'hD);
	     send('hA,'h0);
	     send('h0,'h6);
	     send('hB,'hA);
	     send('hD,'hC);
	     send('hF,'h9);
	     send('h6,'hD);
	     send('h9,'hF);
	     send('hC,'h3);
	     send('h7,'h6);
	     send('h6,'hB);
	     @(posedge i_clk);
     repeat(1) @(posedge i_clk);

    // RESET AGAIN FOR CASE 2
    i_rst=1;
    @(posedge i_clk);
    i_rst=0;

    // ================= CASE 2 =================
    // i_stream1 = 3 8 9 A 5 4 7 2 1 C E
    // i_stream2 = 7 5 A 2 1 3 8 9 6 B 0
    $display("---- CASE 2 ----");
    send('h3,'h7);
    send('h8,'h5);
    send('h9,'hA);
    send('hA,'h2);
    send('h5,'h1);
    send('h4,'h3);
    send('h7,'h8);
    send('h2,'h9);
    send('h1,'h6);
    send('hC,'hB);
    send('hE,'h0);
      @(posedge i_clk);
     repeat(1) @(posedge i_clk);
      i_rst=1;
    @(posedge i_clk);
    i_rst=0;
    send('h3,'h7);
    send('h8,'h5);
    send ('hA,'hA);
    send('h8,'h5);
    send('h7,'h8);
     @(posedge i_clk);
     repeat(1) @(posedge i_clk);
	     $finish();
   end
  endmodule

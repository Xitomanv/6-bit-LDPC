@echo off
echo Compiling LDPC Decoder...
iverilog -o ldpc_test.vvp ^
  "Part 2\LDPC_decoder.v" ^
  "Part 2\LDPC_decoder_tb.v" ^
  "Part 2\mux_6bit_4to1.v" ^
  "4_1mux\mux4to1.v" ^
  "6_bit_xor\xor_6bit.v" ^
  "6_bit_adder\adder_6bit_with_carry.v" ^
  "VNU\VNU.v" ^
  "CNU\CNU.v"

if %ERRORLEVEL% EQU 0 (
  echo Compilation successful!
  echo Running simulation...
  vvp ldpc_test.vvp
) else (
  echo Compilation failed!
  pause
)

# Veriwave
### Overview 
Veriwave is a simple PowerShell script that compiles and runs any SystemVerilog (and matching testbench) file, generates a waveform dump, and opens it in GTKWave.

It is intended for quick edit-run-view iterations for SystemVerilog beginners in VS Code on Windows.

### Features
Given a matching pair of files `name.sv` and `name_tb.sv`, the script will:
- Find the design file and matching testbench.
- Delete previous simv/waveform files to avoid errors.
- Compile with Icarus Verilog.
- Run the simulation.
- Open the generated `name_tb.vcd` file in GTKWave.

### Prerequisites
- VS Code with an integrated PowerShell terminal.
- [Icarus Verilog & GTKWave.](https://bleyer.org/icarus/)
- Make sure to select Full Installation when running the .exe.

### Usage
Veriwave assumes your files follow this naming pattern:
- design: `name.sv`
- testbench: `name_tb.sv`

Veriwave also assumes your testbench generates a VCD file using `$dumpfile` and `$dumpvars`. To keep reruns clean, the script deletes the previous `simv` and `name_tb.vcd` when run.

#### Place the script in the same folder as your SystemVerilog files, then run it: `.\Veriwave.ps1`.

### Limitations
- Strict naming requirements.
- Currently only intended for PowerShell in VS Code on Windows.
- Doesn't automatically open signals in GTKWave.

<details>
<summary>Troubleshooting</summary>

### Troubleshooting
- `iverilog, vvp, GTKWave` not recognized?
These tools are either not installed or added to PATH.
- PowerShell blocking script execution? Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.

### Testbench Waveform Requirement

Your testbench must generate a VCD file using `$dumpfile` and `$dumpvars`, or GTKWave will have nothing to open. For example:
```verilog
initial begin
    $dumpfile("datapath_tb.vcd");
    $dumpvars(0, datapath_tb);
end
```
</details>
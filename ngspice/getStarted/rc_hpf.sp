

.PARAM vdd_var=1

**NETLIST

C1  vin   vout  1p
R1  vout  GND   1k

**Sources
Vsin  vin  GND   0 PULSE(0 vdd_var 0.5n 1p  1p  10n  20n)

**Simulation
.save all
.OP
.TRAN 10p 40n

.control
run
plot v(vin) v(vout)
.endc


.END

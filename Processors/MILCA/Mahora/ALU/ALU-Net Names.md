# MAHORA | ALU Net Names

This contains the net names conventions and their identification.

```
Each Conventions has their own purpose, they should be unique and repeatable thru out the ALU design.

Convention A
<mod>_<role>_<stage_or_bit>

Convention B (Instantiation)
[register]
r_u<inst_idx>_<mod>_<role>_<stage_or_bit>
[module]
u_<mod><inst_idx>_<role>_<stage_or_bit>

Convention C (wires)
[wire]
w_<src>_to_<dst>_<sig_or_slice>
[bus]
w_<bus_role>_<stage_or_bit>

Convention D (register)
r_<mod>_<role>_<stage_or_bit>
```

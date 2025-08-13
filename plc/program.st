PROGRAM main
VAR
    SENSOR_IN  AT %IX0.3 : BOOL;   (* pin 11 -> DI 3 *)
    FAN_OUT    AT %QX1.2 : BOOL;   (* pin 40 -> Coil 10 *)
    MANUAL_EN  AT %QX100.0 : BOOL; (* Coil 800 *)
    MANUAL_CMD AT %QX100.1 : BOOL; (* Coil 801 *)
    cmd : BOOL;
END_VAR

(* Auto: motion => ON, clear => OFF *)
cmd := SENSOR_IN;

(* Manual override: use MANUAL_CMD only when MANUAL_EN=1 *)
FAN_OUT := NOT( (MANUAL_EN AND MANUAL_CMD) OR ((NOT MANUAL_EN) AND cmd) );
END_PROGRAM


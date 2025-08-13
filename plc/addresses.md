Sensor signal:  Pi pin 11 (GPIO17) -> %IX0.3 -> Modbus DI 3
Relay input:    Pi pin 40 (GPIO21) -> %QX1.2 -> Modbus Coil 10
Manual enable:  virtual            -> %QX100.0 -> Modbus Coil 800
Manual command: virtual            -> %QX100.1 -> Modbus Coil 801
Notes: relay is active-LOW (GPIO LOW = ON). pigpiod disabled.


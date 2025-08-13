## Quickstart
1) OpenPLC: enable Modbus TCP on 5020; upload `plc/program.st`; Run.
2) `docker compose up -d` (Node-RED + mbproxy).
3) Node-RED: Modbus client host=mbproxy, port=1502; 
   - Sensor read: DI addr 3
   - Sensor toggle -> coil 800 (ON=false, OFF=true)
   - Fan toggle -> coil 801 (ON=true, OFF=false)
4) Exploit: `python scripts/exploit_one_shot.py`
5) Mitigate: `bash scripts/mitigate_iptables.sh 172.17.0.0/16 5020`


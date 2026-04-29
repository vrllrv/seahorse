# Maritime Protocol Integration — Seahorse ROV

## Overview

The Seahorse ROV integrates with standard marine and industrial protocols to function as a native instrument on any boat's electronics network. Not a standalone gadget — a proper marine sensor node.

---

## NMEA 2000

**CAN-based backbone. The modern boat network.**

- Standard: SAE J1939 / ISO 11783 derivative
- Physical: CAN 2.0B, 250 kbit/s, DeviceNet Micro-C connectors
- The Seahorse appears as a native N2K device on the bus
- Broadcasts standard PGNs (Parameter Group Numbers):

| PGN | Description | Seahorse Use |
|-----|-------------|--------------|
| 128267 | Water Depth | ROV depth sensor reading |
| 129025 | Position Rapid Update | ROV GPS/INS position |
| 129026 | COG/SOG Rapid Update | ROV heading + speed |
| 130312 | Temperature | Water temp from onboard sensor |
| 127508 | Battery Status | ROV battery voltage, current, SOC |
| 126996 | Product Information | Device ID, firmware version |
| Custom | ROV Status | NIR mode, fin state, tether length, fish detection count |

- Chartplotter sees the Seahorse like any other sensor — depth overlay, position track, temp log
- Waypoints marked by ROV can be pushed to chartplotter via PGN 129285 (Route/WP)
- Hardware: MCP2515 CAN controller + TJA1050 transceiver on Pi SPI bus, or USB-CAN adapter

---

## NMEA 0183

**Legacy serial. Still everywhere.**

- Standard: IEC 61162-1
- Physical: RS-422, 4800/38400 baud (HS)
- Sentence format: `$TALKER,SENTENCE,DATA*CHECKSUM\r\n`
- Standard sentences output:

| Sentence | Description | Seahorse Use |
|----------|-------------|--------------|
| $GPGGA | GPS Fix | ROV position (from INS/GPS) |
| $SDDBT | Depth Below Transducer | ROV depth reading |
| $SDMTW | Water Temperature | Onboard temp sensor |
| $GPVTG | Track/Speed Over Ground | ROV heading + velocity |
| $GPZDA | Time & Date | Synced timestamps for logging |

- Custom proprietary sentences for ROV-specific data:

```
$PSHR,ROV,status,battery_pct,nir_mode,depth_m,water_temp_c*CS
$PSHR,FSH,count,size_class,confidence,lat,lon*CS
$PSHR,WPT,mark,lat,lon,depth_m,description*CS
$PSHR,MAP,grid_id,coverage_pct,fish_density*CS
```

- Hardware: UART → RS-422 driver (MAX3088 or similar), or USB-serial adapter
- Multiplexer support for daisy-chaining with existing 0183 devices

---

## Modbus RTU

**Industrial serial. Research + aquaculture integration.**

- Standard: Modbus RTU over RS-485
- Physical: RS-485 half-duplex, 9600/19200/115200 baud
- Seahorse as Modbus slave (configurable address 1-247)
- Register map:

### Input Registers (read-only, sensor data)

| Register | Description | Unit | Scale |
|----------|-------------|------|-------|
| 0x0000 | Depth | meters | x100 |
| 0x0001 | Water Temperature | °C | x100 |
| 0x0002 | Battery Voltage | V | x100 |
| 0x0003 | Battery SOC | % | x1 |
| 0x0004 | Heading | degrees | x10 |
| 0x0005 | Speed | m/s | x100 |
| 0x0006 | Latitude High | deg | x1e7 (split 32-bit) |
| 0x0007 | Latitude Low | — | — |
| 0x0008 | Longitude High | deg | x1e7 (split 32-bit) |
| 0x0009 | Longitude Low | — | — |
| 0x000A | Fish Detection Count | count | x1 |
| 0x000B | NIR Mode | 0=off,1=on,2=auto | x1 |
| 0x000C | Fin Wave Frequency | Hz | x100 |
| 0x000D | Tether Length | meters | x10 |
| 0x000E | Water Turbidity | NTU | x10 |
| 0x000F | ROV State | 0=idle,1=patrol,2=burst,3=anchor,4=return | x1 |

### Holding Registers (read-write, commands)

| Register | Description | Values |
|----------|-------------|--------|
| 0x0100 | NIR Mode Set | 0=off, 1=on, 2=auto |
| 0x0101 | Patrol Mode | 0=manual, 1=auto-patrol, 2=grid-survey |
| 0x0102 | Target Depth | meters x100 |
| 0x0103 | Waypoint Command | 1=mark, 2=goto, 3=return |
| 0x0104 | Fin Speed | 0-100% |
| 0x0105 | Recording | 0=stop, 1=start |

- Use cases: aquaculture pen monitoring (SCADA integration), research station data logging, environmental monitoring networks, industrial water inspection
- Hardware: UART → RS-485 transceiver (MAX485), Pi UART or USB-RS485 adapter

---

## CAN Bus (Internal Vehicle Bus)

**Raw CAN for internal Seahorse subsystem communication.**

- Standard: CAN 2.0B, 500 kbit/s (internal), 250 kbit/s (N2K external)
- Physical: Twisted pair through spine channel, terminated at head and tail
- Internal node architecture:

| Node | CAN ID Range | Function |
|------|-------------|----------|
| Head Controller | 0x100-0x1FF | Camera control, NIR LEDs, dome viewport |
| Fin Controller | 0x200-0x2FF | Servo fin ray commands, wave frequency |
| BMS | 0x300-0x3FF | Battery voltage, current, temp, SOC, cell balance |
| Tail Controller | 0x400-0x4FF | Prehensile grip, tail thruster (Pro+) |
| Depth/Temp Sensor | 0x500-0x5FF | Pressure sensor, thermistor |
| IMU/Nav | 0x600-0x6FF | Accelerometer, gyro, magnetometer, DVL |
| Main Compute (Pi) | 0x700-0x7FF | Commands, status, telemetry aggregation |

- CAN frames for real-time servo control (1ms deterministic)
- BMS broadcasts cell voltages every 100ms — main compute monitors for safety cutoff
- IMU broadcasts orientation at 100Hz for fin wave stabilization
- Gateway node bridges internal CAN → NMEA 2000 external bus (ID remapping + PGN encoding)
- Hardware: MCP2515 + MCP2551 per node, or STM32 with built-in CAN peripheral for servo controllers

---

## Hardware Interface Summary

```
                        ┌─────────────────────────┐
                        │     BOAT ELECTRONICS     │
                        │  Chartplotter / Sounder  │
                        └──────┬──────┬───────────┘
                               │      │
                          N2K  │      │ 0183
                        (CAN)  │      │ (RS-422)
                               │      │
┌──────────────────────────────┴──────┴────────────────┐
│                   TETHER (spine channel)              │
│   CAN H/L + RS-485 + Power + Video (USB/Ethernet)    │
└──────────────────────────────┬───────────────────────┘
                               │
                    ┌──────────┴──────────┐
                    │   Pi 5 / Jetson     │
                    │   Main Compute      │
                    │                     │
                    │  ┌─── SPI: MCP2515 ─┼──→ Internal CAN bus
                    │  │                  │      (fin, BMS, IMU, tail)
                    │  ├─── SPI: MCP2515 ─┼──→ NMEA 2000 (external)
                    │  │                  │
                    │  ├─── UART0 ────────┼──→ RS-422 driver → NMEA 0183
                    │  │                  │
                    │  └─── UART1 ────────┼──→ RS-485 driver → Modbus RTU
                    │                     │
                    └─────────────────────┘
```

---

## Implementation Priority

1. **CAN bus internal** — needed first, it's the vehicle nervous system
2. **NMEA 0183 output** — lowest barrier, widest compatibility, simple UART
3. **NMEA 2000** — proper boat integration, requires CAN hardware + PGN library
4. **Modbus RTU** — research/aquaculture/industrial, add when use case demands

---

## Software Stack Notes

- **python-can** — CAN bus abstraction for Pi (SocketCAN backend)
- **cantools** — DBC file parsing for message definitions
- **pynmea2** — NMEA 0183 sentence generation/parsing
- **pymodbus** — Modbus RTU slave implementation
- **canboat / libcanard** — NMEA 2000 PGN encoding/decoding (C library, Python bindings)
- All protocols run as separate threads/processes, fed from a shared telemetry bus (ZeroMQ or similar internal pub/sub)

---

## Open Questions

- N2K device class registration — Seahorse as "Navigation sensor" or custom manufacturer code?
- Modbus register map — standardize with any existing underwater sensor conventions?
- CAN bus arbitration — priority scheme for safety-critical BMS messages vs. telemetry?
- Tether wire count — CAN + RS-485 + power + video/data. Minimum viable conductor count?
- Gateway node — dedicated MCU or software gateway on Pi?
- Sea Lion tier — same protocol stack but add acoustic modem for untethered telemetry?

---

*To be discussed. This document defines the protocol architecture for integration into the Seahorse ROV system design.*

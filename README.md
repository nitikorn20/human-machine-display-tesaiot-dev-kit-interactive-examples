# Human Machine Display with TESAIoT Dev Kit

Code examples for the `Interactive with TESAIoT Dev Kit` section of the course. This repository is organized by episode branch so learners can focus on one runnable project at a time without splitting the material into many repositories.

## Branch Policy

- `main` is an index branch only. It is used for navigation, branch mapping, and clone instructions.
- `ep01` to `ep07` are lesson branches. Each branch is a standalone snapshot for one episode.
- These episode branches are not intended to be merged back into `main`.
- GitHub may show `Compare & pull request` suggestions for recent branch pushes. In this repository, those suggestions can be ignored.

## Repository Layout

- `main`: index branch for course navigation, branch map, and clone instructions
- `ep01-dps368-monitor`: DPS368 pressure and temperature monitor
- `ep02-bmi270-motion-visual`: BMI270 motion monitor with bars and trend view
- `ep03-sht40-indicator`: SHT4x temperature and humidity indicator UI
- `ep04-bmm350-compass`: BMM350 compass with heading and calibration flow
- `ep05-bmi270-radar-view`: BMI270 radar-style motion visualization
- `ep06-digital-mic-probe`: digital microphone stereo level monitor
- `ep07-sensorhub-final`: final multi-page SensorHub dashboard

## Quick Links

- [EP01: DPS368 Monitor](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep01-dps368-monitor)
- [EP02: BMI270 Motion Visual](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep02-bmi270-motion-visual)
- [EP03: SHT40 Indicator](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep03-sht40-indicator)
- [EP04: BMM350 Compass](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep04-bmm350-compass)
- [EP05: BMI270 Radar View](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep05-bmi270-radar-view)
- [EP06: Digital Mic Probe](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep06-digital-mic-probe)
- [EP07: SensorHub Final](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep07-sensorhub-final)

## Learning Path

| Episode | Branch | Open | Focus |
| --- | --- | --- | --- |
| EP01 | `ep01-dps368-monitor` | [Open EP01](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep01-dps368-monitor) | DPS368 labels, periodic sensor update, serial status |
| EP02 | `ep02-bmi270-motion-visual` | [Open EP02](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep02-bmi270-motion-visual) | accel/gyro cards, bars, trend chart, motion alert |
| EP03 | `ep03-sht40-indicator` | [Open EP03](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep03-sht40-indicator) | humidity and temperature bars with comfort zone |
| EP04 | `ep04-bmm350-compass` | [Open EP04](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep04-bmm350-compass) | compass dial, XYZ axis, calibration overlay |
| EP05 | `ep05-bmi270-radar-view` | [Open EP05](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep05-bmi270-radar-view) | radar scope, direction, intensity rings |
| EP06 | `ep06-digital-mic-probe` | [Open EP06](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep06-digital-mic-probe) | stereo mic levels, peak hold, balance meter |
| EP07 | `ep07-sensorhub-final` | [Open EP07](https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples/tree/ep07-sensorhub-final) | final integrated dashboard with tabs |

## Clone a Specific Episode

Clone only the branch you need:

```bash
git clone --branch ep01-dps368-monitor --single-branch https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples.git
```

Or clone once and switch branches:

```bash
git clone https://github.com/nitikorn20/human-machine-display-tesaiot-dev-kit-interactive-examples.git
cd human-machine-display-tesaiot-dev-kit-interactive-examples
git switch ep07-sensorhub-final
```

## Build Flow

Each episode branch keeps the original embedded project at the repository root. In most branches, the CM55 build flow is:

```bash
cd proj_cm55
make getlibs
make build_proj TOOLCHAIN=GCC_ARM CONFIG=Debug
make program TOOLCHAIN=GCC_ARM CONFIG=Debug
```

Check the branch `README.md` for branch-specific notes, expected serial logs, and troubleshooting details.

## Notes

- This repository publishes code examples only.
- The full teaching outline and lesson planning remain in the internal training workspace.
- This repository covers `Interactive with TESAIoT Dev Kit`, not the separate `HMI Menu & Setting` section.

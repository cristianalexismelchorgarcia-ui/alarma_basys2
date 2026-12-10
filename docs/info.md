<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the name of the image must contain ONLY letters, numbers, underscores, and periods.

-->

## How it works

Este proyecto implementa un circuito lógico combinacional para un sistema de alarma residencial con cuatro sensores de entrada (`ui_in[0]` a `ui_in[3]`) y un interruptor general de habilitación (`ui_in[4]`):

- **Sistema deshabilitado (`ui_in[4] = 0`):** Enciende únicamente `uo_out[3]` (LED3).
- **Condición segura (`ui_in[4] = 1` y 0 sensores activos):** Enciende únicamente `uo_out[2]` (LED2).
- **Alarma activada (`ui_in[4] = 1` y 1 o más sensores activos):** Enciende `uo_out[0]` (LED0).
- **Alerta crítica (`ui_in[4] = 1` y 2 o más sensores activos):** Enciende `uo_out[1]` (LED1) junto con `uo_out[0]` (LED0).

## How to test

El testbench en `test/test.py` recorre las 32 combinaciones posibles de las 5 entradas (`ui_in[4:0]` de `00000` a `11111`) y verifica que las salidas `uo_out[3:0]` correspondan con cada estado esperado del sistema de alarma.

## External hardware

Switches y LEDs externos conectados a las entradas `ui_in[4:0]` y salidas `uo_out[3:0]`.

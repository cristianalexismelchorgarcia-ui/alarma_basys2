# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_alarma_32_combinaciones(dut):
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 1
    await Timer(10, units="ns")

    for i in range(32):
        dut.ui_in.value = i
        await Timer(10, units="ns")

        sensores = i & 0x0F
        habilitado = (i >> 4) & 0x01
        cuenta = bin(sensores).count("1")

        l0 = 1 if (habilitado == 1 and cuenta >= 1) else 0
        l1 = 1 if (habilitado == 1 and cuenta >= 2) else 0
        l2 = 1 if (habilitado == 1 and cuenta == 0) else 0
        l3 = 1 if (habilitado == 0) else 0

        esperado = (l3 << 3) | (l2 << 2) | (l1 << 1) | l0
        salida = int(dut.uo_out.value) & 0x0F

        assert salida == esperado, f"Fallo en {i:05b}: esperado {esperado:04b}, obtenido {salida:04b}"


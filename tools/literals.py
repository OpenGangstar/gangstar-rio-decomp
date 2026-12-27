"""Find literal pools in ARM-mode functions of an ELF without mapping symbols."""

import struct


def literal_words(data, start):
    """Map the address of each literal word a PC-relative load reads to its value.

    Words already known to be literals are not decoded as instructions, so the
    scan depends on every pool following the loads that use it.
    """
    literals = {}
    end = start + len(data)

    def add(target):
        if start <= target <= end - 4 and target % 4 == 0:
            literals[target] = struct.unpack_from("<I", data, target - start)[0]

    for offset in range(0, len(data) - 3, 4):
        location = start + offset
        if location in literals:
            continue
        word = struct.unpack_from("<I", data, offset)[0]
        sign = 1 if word & 0x00800000 else -1
        if word >> 28 == 15:
            continue
        if word & 0x0F7F0000 == 0x051F0000:  # LDR Rt, [PC, #imm12]
            add(location + 8 + sign * (word & 0xFFF))
        elif word & 0x0F3F0E00 == 0x0D1F0A00:  # VLDR Sd/Dd, [PC, #imm8*4]
            target = location + 8 + sign * (word & 0xFF) * 4
            add(target)
            if word & 0x100:
                add(target + 4)
    return literals

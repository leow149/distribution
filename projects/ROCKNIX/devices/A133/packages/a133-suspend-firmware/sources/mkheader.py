# SPDX-License-Identifier: GPL-2.0
"""mkheader.py FW.BIN OUT.H: the firmware as words. The AR100 is big endian, the bus swaps the bytes of each word."""
import struct
import sys

data = open(sys.argv[1], "rb").read()
data += bytes(-len(data) % 4)
words = struct.unpack(">%dI" % (len(data) // 4), data)
with open(sys.argv[2], "w") as out:
    out.write("/* Generated from the AR100 firmware */\n\nstatic const uint32_t ar100_fw[] = {\n")
    for i in range(0, len(words), 6):
        out.write("\t" + " ".join("0x%08x," % w for w in words[i:i + 6]) + "\n")
    out.write("};\n")

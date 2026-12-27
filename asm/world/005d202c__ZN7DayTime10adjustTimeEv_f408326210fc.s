/* _ZN7DayTime10adjustTimeEv
 * DayTime::adjustTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10233
 * Address: 0x005d202c  Size: 0x290
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 10233
 * Status: analysis listing
 */

005d202c <_ZN7DayTime10adjustTimeEv>:
  5d202c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d2030:	e5900168 	ldr	r0, [r0, #360]
  5d2034:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5d2038:	e3500000 	cmp	r0, #0	; 0x0
  5d203c:	0a000099 	beq	5d22a8 <_ZN7DayTime10adjustTimeEv+0x27c>
  5d2040:	eb031991 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  5d2044:	e3055c00 	movw	r5, #23552	; 0x5c00
  5d2048:	e3405526 	movt	r5, #1318	; 0x526
  5d204c:	e5903000 	ldr	r3, [r0]
  5d2050:	e5938008 	ldr	r8, [r3, #8]
  5d2054:	e1a00008 	mov	r0, r8
  5d2058:	e5983000 	ldr	r3, [r8]
  5d205c:	e1a0e00f 	mov	lr, pc
  5d2060:	e593f044 	ldr	pc, [r3, #68]
  5d2064:	e59f1248 	ldr	r1, [pc, #584]	; 5d22b4 <_ZN7DayTime10adjustTimeEv+0x288>
  5d2068:	e28d301c 	add	r3, sp, #28	; 0x1c
  5d206c:	e3a02000 	mov	r2, #0	; 0x0
  5d2070:	e79f4001 	ldr	r4, [pc, r1]
  5d2074:	e5941000 	ldr	r1, [r4]
  5d2078:	e590a000 	ldr	sl, [r0]
  5d207c:	e1a00008 	mov	r0, r8
  5d2080:	e4832004 	str	r2, [r3], #4
  5d2084:	e58d2018 	str	r2, [sp, #24]
  5d2088:	e4832004 	str	r2, [r3], #4
  5d208c:	e4832004 	str	r2, [r3], #4
  5d2090:	e4832004 	str	r2, [r3], #4
  5d2094:	e4832004 	str	r2, [r3], #4
  5d2098:	e4832004 	str	r2, [r3], #4
  5d209c:	e5832000 	str	r2, [r3]
  5d20a0:	e5983000 	ldr	r3, [r8]
  5d20a4:	e1a0e00f 	mov	lr, pc
  5d20a8:	e593f03c 	ldr	pc, [r3, #60]
  5d20ac:	e59a3000 	ldr	r3, [sl]
  5d20b0:	e1a01000 	mov	r1, r0
  5d20b4:	e1a0000a 	mov	r0, sl
  5d20b8:	e1a0e00f 	mov	lr, pc
  5d20bc:	e593f02c 	ldr	pc, [r3, #44]
  5d20c0:	ebf6cb46 	bl	384de0 <__aeabi_f2lz>
  5d20c4:	e1cd01f0 	strd	r0, [sp, #16]
  5d20c8:	e1cd01f8 	strd	r0, [sp, #24]
  5d20cc:	e1a00008 	mov	r0, r8
  5d20d0:	e5983000 	ldr	r3, [r8]
  5d20d4:	e594100c 	ldr	r1, [r4, #12]
  5d20d8:	e1a0e00f 	mov	lr, pc
  5d20dc:	e593f03c 	ldr	pc, [r3, #60]
  5d20e0:	e59a3000 	ldr	r3, [sl]
  5d20e4:	e1a01000 	mov	r1, r0
  5d20e8:	e1a0000a 	mov	r0, sl
  5d20ec:	e1a0e00f 	mov	lr, pc
  5d20f0:	e593f02c 	ldr	pc, [r3, #44]
  5d20f4:	ebf6cb39 	bl	384de0 <__aeabi_f2lz>
  5d20f8:	e1a02000 	mov	r2, r0
  5d20fc:	e1a03001 	mov	r3, r1
  5d2100:	e1a00008 	mov	r0, r8
  5d2104:	e1cd22f0 	strd	r2, [sp, #32]
  5d2108:	e598c000 	ldr	ip, [r8]
  5d210c:	e5941018 	ldr	r1, [r4, #24]
  5d2110:	e58d2004 	str	r2, [sp, #4]
  5d2114:	e58d3000 	str	r3, [sp]
  5d2118:	e1a0e00f 	mov	lr, pc
  5d211c:	e59cf03c 	ldr	pc, [ip, #60]
  5d2120:	e59ac000 	ldr	ip, [sl]
  5d2124:	e1a01000 	mov	r1, r0
  5d2128:	e1a0000a 	mov	r0, sl
  5d212c:	e1a0e00f 	mov	lr, pc
  5d2130:	e59cf02c 	ldr	pc, [ip, #44]
  5d2134:	ebf6cb29 	bl	384de0 <__aeabi_f2lz>
  5d2138:	e59d2004 	ldr	r2, [sp, #4]
  5d213c:	e59d3000 	ldr	r3, [sp]
  5d2140:	e1cd00f8 	strd	r0, [sp, #8]
  5d2144:	e1a00008 	mov	r0, r8
  5d2148:	e1cd60d8 	ldrd	r6, [sp, #8]
  5d214c:	e1cd62f8 	strd	r6, [sp, #40]
  5d2150:	e0966002 	adds	r6, r6, r2
  5d2154:	e0a77003 	adc	r7, r7, r3
  5d2158:	e5983000 	ldr	r3, [r8]
  5d215c:	e1cd81d0 	ldrd	r8, [sp, #16]
  5d2160:	e5941024 	ldr	r1, [r4, #36]
  5d2164:	e0966008 	adds	r6, r6, r8
  5d2168:	e0a77009 	adc	r7, r7, r9
  5d216c:	e1a0e00f 	mov	lr, pc
  5d2170:	e593f03c 	ldr	pc, [r3, #60]
  5d2174:	e59a3000 	ldr	r3, [sl]
  5d2178:	e1a01000 	mov	r1, r0
  5d217c:	e1a0000a 	mov	r0, sl
  5d2180:	e1a0e00f 	mov	lr, pc
  5d2184:	e593f02c 	ldr	pc, [r3, #44]
  5d2188:	ebf6cb14 	bl	384de0 <__aeabi_f2lz>
  5d218c:	e59f3124 	ldr	r3, [pc, #292]	; 5d22b8 <_ZN7DayTime10adjustTimeEv+0x28c>
  5d2190:	eddf7a46 	flds	s15, [pc, #280]
  5d2194:	e79f3003 	ldr	r3, [pc, r3]
  5d2198:	ed937a00 	flds	s14, [r3]
  5d219c:	ee676a27 	fmuls	s13, s14, s15
  5d21a0:	e0966000 	adds	r6, r6, r0
  5d21a4:	e1cd00f8 	strd	r0, [sp, #8]
  5d21a8:	e1cd03f0 	strd	r0, [sp, #48]
  5d21ac:	ee160a90 	fmrs	r0, s13
  5d21b0:	e0a77001 	adc	r7, r7, r1
  5d21b4:	ebf6cb09 	bl	384de0 <__aeabi_f2lz>
  5d21b8:	e3052c00 	movw	r2, #23552	; 0x5c00
  5d21bc:	e3a03000 	mov	r3, #0	; 0x0
  5d21c0:	e3402526 	movt	r2, #1318	; 0x526
  5d21c4:	ebf6c319 	bl	382e30 <__aeabi_ldivmod>
  5d21c8:	e5941004 	ldr	r1, [r4, #4]
  5d21cc:	e1a03007 	mov	r3, r7
  5d21d0:	e1a08002 	mov	r8, r2
  5d21d4:	e5818000 	str	r8, [r1]
  5d21d8:	e59d0018 	ldr	r0, [sp, #24]
  5d21dc:	e1a02006 	mov	r2, r6
  5d21e0:	e59dc01c 	ldr	ip, [sp, #28]
  5d21e4:	e594a008 	ldr	sl, [r4, #8]
  5d21e8:	e0810590 	umull	r0, r1, r0, r5
  5d21ec:	e0211c95 	mla	r1, r5, ip, r1
  5d21f0:	ebf6c30e 	bl	382e30 <__aeabi_ldivmod>
  5d21f4:	e1a02006 	mov	r2, r6
  5d21f8:	e1a03007 	mov	r3, r7
  5d21fc:	e58a0000 	str	r0, [sl]
  5d2200:	e5940008 	ldr	r0, [r4, #8]
  5d2204:	e5941010 	ldr	r1, [r4, #16]
  5d2208:	e5900000 	ldr	r0, [r0]
  5d220c:	e0888000 	add	r8, r8, r0
  5d2210:	e5818000 	str	r8, [r1]
  5d2214:	e59d0020 	ldr	r0, [sp, #32]
  5d2218:	e59dc024 	ldr	ip, [sp, #36]
  5d221c:	e594a014 	ldr	sl, [r4, #20]
  5d2220:	e0810590 	umull	r0, r1, r0, r5
  5d2224:	e0211c95 	mla	r1, r5, ip, r1
  5d2228:	ebf6c300 	bl	382e30 <__aeabi_ldivmod>
  5d222c:	e1a02006 	mov	r2, r6
  5d2230:	e1a03007 	mov	r3, r7
  5d2234:	e58a0000 	str	r0, [sl]
  5d2238:	e5940014 	ldr	r0, [r4, #20]
  5d223c:	e594101c 	ldr	r1, [r4, #28]
  5d2240:	e5900000 	ldr	r0, [r0]
  5d2244:	e0888000 	add	r8, r8, r0
  5d2248:	e5818000 	str	r8, [r1]
  5d224c:	e59d0028 	ldr	r0, [sp, #40]
  5d2250:	e59dc02c 	ldr	ip, [sp, #44]
  5d2254:	e5949020 	ldr	r9, [r4, #32]
  5d2258:	e0810590 	umull	r0, r1, r0, r5
  5d225c:	e0211c95 	mla	r1, r5, ip, r1
  5d2260:	ebf6c2f2 	bl	382e30 <__aeabi_ldivmod>
  5d2264:	e59d1008 	ldr	r1, [sp, #8]
  5d2268:	e1a02006 	mov	r2, r6
  5d226c:	e59d600c 	ldr	r6, [sp, #12]
  5d2270:	e1a03007 	mov	r3, r7
  5d2274:	e08ba591 	umull	sl, fp, r1, r5
  5d2278:	e02bb695 	mla	fp, r5, r6, fp
  5d227c:	e1a0100b 	mov	r1, fp
  5d2280:	e5890000 	str	r0, [r9]
  5d2284:	e1a0000a 	mov	r0, sl
  5d2288:	e594e020 	ldr	lr, [r4, #32]
  5d228c:	e594c028 	ldr	ip, [r4, #40]
  5d2290:	e59ee000 	ldr	lr, [lr]
  5d2294:	e088800e 	add	r8, r8, lr
  5d2298:	e58c8000 	str	r8, [ip]
  5d229c:	ebf6c2e3 	bl	382e30 <__aeabi_ldivmod>
  5d22a0:	e594302c 	ldr	r3, [r4, #44]
  5d22a4:	e5830000 	str	r0, [r3]
  5d22a8:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5d22ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d22b0:	4a5bba00 	.word	0x4a5bba00
  5d22b4:	008b7b88 	.word	0x008b7b88
  5d22b8:	008b3a04 	.word	0x008b3a04

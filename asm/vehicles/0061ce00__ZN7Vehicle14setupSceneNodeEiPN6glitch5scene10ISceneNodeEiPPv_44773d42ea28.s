/* _ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Vehicle::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8149
 * Address: 0x0061ce00  Size: 0x960
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8149
 * Status: analysis listing
 */

0061ce00 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  61ce00:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61ce04:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  61ce08:	e1a04000 	mov	r4, r0
  61ce0c:	e1a06002 	mov	r6, r2
  61ce10:	e59dc080 	ldr	ip, [sp, #128]
  61ce14:	e3a05000 	mov	r5, #0	; 0x0
  61ce18:	e58dc000 	str	ip, [sp]
  61ce1c:	ebf6bebf 	bl	3cc920 <_ZN11LevelObject14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  61ce20:	e58d0008 	str	r0, [sp, #8]
  61ce24:	e5d43700 	ldrb	r3, [r4, #1792]
  61ce28:	e3530000 	cmp	r3, #0	; 0x0
  61ce2c:	1596314c 	ldrne	r3, [r6, #332]
  61ce30:	159d1080 	ldrne	r1, [sp, #128]
  61ce34:	15933008 	ldrne	r3, [r3, #8]
  61ce38:	15813000 	strne	r3, [r1]
  61ce3c:	e59437d4 	ldr	r3, [r4, #2004]
  61ce40:	e58d5054 	str	r5, [sp, #84]
  61ce44:	e1530005 	cmp	r3, r5
  61ce48:	da0000a6 	ble	61d0e8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2e8>
  61ce4c:	e59f38a0 	ldr	r3, [pc, #2208]	; 61d6f4 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8f4>
  61ce50:	e28da050 	add	sl, sp, #80	; 0x50
  61ce54:	e59d2080 	ldr	r2, [sp, #128]
  61ce58:	e08f3003 	add	r3, pc, r3
  61ce5c:	e58d300c 	str	r3, [sp, #12]
  61ce60:	e59f3890 	ldr	r3, [pc, #2192]	; 61d6f8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8f8>
  61ce64:	e2827010 	add	r7, r2, #16	; 0x10
  61ce68:	e08f3003 	add	r3, pc, r3
  61ce6c:	e58d3010 	str	r3, [sp, #16]
  61ce70:	e59f3884 	ldr	r3, [pc, #2180]	; 61d6fc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8fc>
  61ce74:	e58d301c 	str	r3, [sp, #28]
  61ce78:	e59f3880 	ldr	r3, [pc, #2176]	; 61d700 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x900>
  61ce7c:	e08f3003 	add	r3, pc, r3
  61ce80:	e58d3014 	str	r3, [sp, #20]
  61ce84:	e59f3878 	ldr	r3, [pc, #2168]	; 61d704 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x904>
  61ce88:	e08f3003 	add	r3, pc, r3
  61ce8c:	e58d3018 	str	r3, [sp, #24]
  61ce90:	ea000003 	b	61cea4 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xa4>
  61ce94:	e59437d4 	ldr	r3, [r4, #2004]
  61ce98:	e2855001 	add	r5, r5, #1	; 0x1
  61ce9c:	e1530005 	cmp	r3, r5
  61cea0:	da000090 	ble	61d0e8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2e8>
  61cea4:	ebfff1e3 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  61cea8:	e59417cc 	ldr	r1, [r4, #1996]
  61ceac:	e1a02005 	mov	r2, r5
  61ceb0:	ebfff20f 	bl	6196f4 <_ZNK7Vehicle13DoorsAndSeats12getDoorDummyEii>
  61ceb4:	e1a01006 	mov	r1, r6
  61ceb8:	e1a02000 	mov	r2, r0
  61cebc:	e1a0000a 	mov	r0, sl
  61cec0:	eb01eebe 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61cec4:	e59d8050 	ldr	r8, [sp, #80]
  61cec8:	e3580000 	cmp	r8, #0	; 0x0
  61cecc:	e5a78004 	str	r8, [r7, #4]!
  61ced0:	0a00000f 	beq	61cf14 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x114>
  61ced4:	e5983000 	ldr	r3, [r8]
  61ced8:	e3a01001 	mov	r1, #1	; 0x1
  61cedc:	e513b00c 	ldr	fp, [r3, #-12]
  61cee0:	e088900b 	add	r9, r8, fp
  61cee4:	e2890004 	add	r0, r9, #4	; 0x4
  61cee8:	ebf5a762 	bl	386c78 <__aeabi_uwrite8+0x648>
  61ceec:	e3500000 	cmp	r0, #0	; 0x0
  61cef0:	1a000007 	bne	61cf14 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x114>
  61cef4:	e1a00009 	mov	r0, r9
  61cef8:	e798300b 	ldr	r3, [r8, fp]
  61cefc:	e1a0e00f 	mov	lr, pc
  61cf00:	e593f008 	ldr	pc, [r3, #8]
  61cf04:	e798300b 	ldr	r3, [r8, fp]
  61cf08:	e1a00009 	mov	r0, r9
  61cf0c:	e1a0e00f 	mov	lr, pc
  61cf10:	e593f004 	ldr	pc, [r3, #4]
  61cf14:	ebfff1c7 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  61cf18:	e59417cc 	ldr	r1, [r4, #1996]
  61cf1c:	e1a02005 	mov	r2, r5
  61cf20:	ebfff1f8 	bl	619708 <_ZNK7Vehicle13DoorsAndSeats16getAnimationFileEii>
  61cf24:	e1d030d0 	ldrsb	r3, [r0]
  61cf28:	e3530000 	cmp	r3, #0	; 0x0
  61cf2c:	0affffd8 	beq	61ce94 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x94>
  61cf30:	ebfff1c0 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  61cf34:	e59417cc 	ldr	r1, [r4, #1996]
  61cf38:	e1a02005 	mov	r2, r5
  61cf3c:	ebfff1f1 	bl	619708 <_ZNK7Vehicle13DoorsAndSeats16getAnimationFileEii>
  61cf40:	e3a02000 	mov	r2, #0	; 0x0
  61cf44:	e1a01000 	mov	r1, r0
  61cf48:	e28d004c 	add	r0, sp, #76	; 0x4c
  61cf4c:	eb0663af 	bl	7b5e10 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  61cf50:	e59d904c 	ldr	r9, [sp, #76]
  61cf54:	e3590000 	cmp	r9, #0	; 0x0
  61cf58:	0a000005 	beq	61cf74 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x174>
  61cf5c:	e5993000 	ldr	r3, [r9]
  61cf60:	e3a01001 	mov	r1, #1	; 0x1
  61cf64:	e513000c 	ldr	r0, [r3, #-12]
  61cf68:	e2800004 	add	r0, r0, #4	; 0x4
  61cf6c:	e0890000 	add	r0, r9, r0
  61cf70:	ebf5a732 	bl	386c40 <__aeabi_uwrite8+0x610>
  61cf74:	e59d8054 	ldr	r8, [sp, #84]
  61cf78:	e58d9054 	str	r9, [sp, #84]
  61cf7c:	e3580000 	cmp	r8, #0	; 0x0
  61cf80:	0a00000f 	beq	61cfc4 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1c4>
  61cf84:	e5983000 	ldr	r3, [r8]
  61cf88:	e3a01001 	mov	r1, #1	; 0x1
  61cf8c:	e513b00c 	ldr	fp, [r3, #-12]
  61cf90:	e088900b 	add	r9, r8, fp
  61cf94:	e2890004 	add	r0, r9, #4	; 0x4
  61cf98:	ebf5a736 	bl	386c78 <__aeabi_uwrite8+0x648>
  61cf9c:	e3500000 	cmp	r0, #0	; 0x0
  61cfa0:	1a000007 	bne	61cfc4 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1c4>
  61cfa4:	e1a00009 	mov	r0, r9
  61cfa8:	e798300b 	ldr	r3, [r8, fp]
  61cfac:	e1a0e00f 	mov	lr, pc
  61cfb0:	e593f008 	ldr	pc, [r3, #8]
  61cfb4:	e798300b 	ldr	r3, [r8, fp]
  61cfb8:	e1a00009 	mov	r0, r9
  61cfbc:	e1a0e00f 	mov	lr, pc
  61cfc0:	e593f004 	ldr	pc, [r3, #4]
  61cfc4:	e59d804c 	ldr	r8, [sp, #76]
  61cfc8:	e3580000 	cmp	r8, #0	; 0x0
  61cfcc:	0a00000f 	beq	61d010 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x210>
  61cfd0:	e5983000 	ldr	r3, [r8]
  61cfd4:	e3a01001 	mov	r1, #1	; 0x1
  61cfd8:	e513b00c 	ldr	fp, [r3, #-12]
  61cfdc:	e088900b 	add	r9, r8, fp
  61cfe0:	e2890004 	add	r0, r9, #4	; 0x4
  61cfe4:	ebf5a723 	bl	386c78 <__aeabi_uwrite8+0x648>
  61cfe8:	e3500000 	cmp	r0, #0	; 0x0
  61cfec:	1a000007 	bne	61d010 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x210>
  61cff0:	e1a00009 	mov	r0, r9
  61cff4:	e798300b 	ldr	r3, [r8, fp]
  61cff8:	e1a0e00f 	mov	lr, pc
  61cffc:	e593f008 	ldr	pc, [r3, #8]
  61d000:	e798300b 	ldr	r3, [r8, fp]
  61d004:	e1a00009 	mov	r0, r9
  61d008:	e1a0e00f 	mov	lr, pc
  61d00c:	e593f004 	ldr	pc, [r3, #4]
  61d010:	e59d3054 	ldr	r3, [sp, #84]
  61d014:	e3530000 	cmp	r3, #0	; 0x0
  61d018:	0a00019e 	beq	61d698 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x898>
  61d01c:	e1a00003 	mov	r0, r3
  61d020:	e5933000 	ldr	r3, [r3]
  61d024:	e1a0e00f 	mov	lr, pc
  61d028:	e593f044 	ldr	pc, [r3, #68]
  61d02c:	e5903000 	ldr	r3, [r0]
  61d030:	e1a08000 	mov	r8, r0
  61d034:	e3530000 	cmp	r3, #0	; 0x0
  61d038:	0a00018c 	beq	61d670 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x870>
  61d03c:	e1a00003 	mov	r0, r3
  61d040:	e3a01000 	mov	r1, #0	; 0x0
  61d044:	e5933000 	ldr	r3, [r3]
  61d048:	e1a0e00f 	mov	lr, pc
  61d04c:	e593f044 	ldr	pc, [r3, #68]
  61d050:	e59d3054 	ldr	r3, [sp, #84]
  61d054:	e3530000 	cmp	r3, #0	; 0x0
  61d058:	0a00017a 	beq	61d648 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x848>
  61d05c:	e1a00003 	mov	r0, r3
  61d060:	e5933000 	ldr	r3, [r3]
  61d064:	e1a0e00f 	mov	lr, pc
  61d068:	e593f044 	ldr	pc, [r3, #68]
  61d06c:	e5908000 	ldr	r8, [r0]
  61d070:	e1a09000 	mov	r9, r0
  61d074:	e3580000 	cmp	r8, #0	; 0x0
  61d078:	0a000168 	beq	61d620 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x820>
  61d07c:	e59d3054 	ldr	r3, [sp, #84]
  61d080:	e5982000 	ldr	r2, [r8]
  61d084:	e3530000 	cmp	r3, #0	; 0x0
  61d088:	e592b010 	ldr	fp, [r2, #16]
  61d08c:	0a00015a 	beq	61d5fc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x7fc>
  61d090:	e1a00003 	mov	r0, r3
  61d094:	e5933000 	ldr	r3, [r3]
  61d098:	e1a0e00f 	mov	lr, pc
  61d09c:	e593f044 	ldr	pc, [r3, #68]
  61d0a0:	e5903000 	ldr	r3, [r0]
  61d0a4:	e1a09000 	mov	r9, r0
  61d0a8:	e3530000 	cmp	r3, #0	; 0x0
  61d0ac:	0a00014b 	beq	61d5e0 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x7e0>
  61d0b0:	e5931014 	ldr	r1, [r3, #20]
  61d0b4:	e1a00008 	mov	r0, r8
  61d0b8:	e12fff3b 	blx	fp
  61d0bc:	e5963000 	ldr	r3, [r6]
  61d0c0:	e1a00006 	mov	r0, r6
  61d0c4:	e28d1054 	add	r1, sp, #84	; 0x54
  61d0c8:	e1a0e00f 	mov	lr, pc
  61d0cc:	e593f080 	ldr	pc, [r3, #128]
  61d0d0:	e59d3054 	ldr	r3, [sp, #84]
  61d0d4:	e2855001 	add	r5, r5, #1	; 0x1
  61d0d8:	e5073010 	str	r3, [r7, #-16]
  61d0dc:	e59437d4 	ldr	r3, [r4, #2004]
  61d0e0:	e1530005 	cmp	r3, r5
  61d0e4:	caffff6e 	bgt	61cea4 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xa4>
  61d0e8:	e59437d0 	ldr	r3, [r4, #2000]
  61d0ec:	e3530000 	cmp	r3, #0	; 0x0
  61d0f0:	da000023 	ble	61d184 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x384>
  61d0f4:	e59d1080 	ldr	r1, [sp, #128]
  61d0f8:	e3a05000 	mov	r5, #0	; 0x0
  61d0fc:	e28d8048 	add	r8, sp, #72	; 0x48
  61d100:	e2817020 	add	r7, r1, #32	; 0x20
  61d104:	ebfff14b 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  61d108:	e1a02005 	mov	r2, r5
  61d10c:	e59417cc 	ldr	r1, [r4, #1996]
  61d110:	e2855001 	add	r5, r5, #1	; 0x1
  61d114:	ebfff171 	bl	6196e0 <_ZNK7Vehicle13DoorsAndSeats12getSeatDummyEii>
  61d118:	e1a01006 	mov	r1, r6
  61d11c:	e1a02000 	mov	r2, r0
  61d120:	e1a00008 	mov	r0, r8
  61d124:	eb01ee25 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61d128:	e59da048 	ldr	sl, [sp, #72]
  61d12c:	e3a01001 	mov	r1, #1	; 0x1
  61d130:	e35a0000 	cmp	sl, #0	; 0x0
  61d134:	e5a7a004 	str	sl, [r7, #4]!
  61d138:	0a00000e 	beq	61d178 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x378>
  61d13c:	e59a3000 	ldr	r3, [sl]
  61d140:	e513b00c 	ldr	fp, [r3, #-12]
  61d144:	e08a900b 	add	r9, sl, fp
  61d148:	e2890004 	add	r0, r9, #4	; 0x4
  61d14c:	ebf5a6c9 	bl	386c78 <__aeabi_uwrite8+0x648>
  61d150:	e3500000 	cmp	r0, #0	; 0x0
  61d154:	1a000007 	bne	61d178 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x378>
  61d158:	e1a00009 	mov	r0, r9
  61d15c:	e79a300b 	ldr	r3, [sl, fp]
  61d160:	e1a0e00f 	mov	lr, pc
  61d164:	e593f008 	ldr	pc, [r3, #8]
  61d168:	e79a300b 	ldr	r3, [sl, fp]
  61d16c:	e1a00009 	mov	r0, r9
  61d170:	e1a0e00f 	mov	lr, pc
  61d174:	e593f004 	ldr	pc, [r3, #4]
  61d178:	e59437d0 	ldr	r3, [r4, #2000]
  61d17c:	e1530005 	cmp	r3, r5
  61d180:	caffffdf 	bgt	61d104 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x304>
  61d184:	e59f257c 	ldr	r2, [pc, #1404]	; 61d708 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x908>
  61d188:	e28d0044 	add	r0, sp, #68	; 0x44
  61d18c:	e1a01006 	mov	r1, r6
  61d190:	e08f2002 	add	r2, pc, r2
  61d194:	eb01ee09 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61d198:	e59d5044 	ldr	r5, [sp, #68]
  61d19c:	e59d2080 	ldr	r2, [sp, #128]
  61d1a0:	e3550000 	cmp	r5, #0	; 0x0
  61d1a4:	e582503c 	str	r5, [r2, #60]
  61d1a8:	0a000007 	beq	61d1cc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3cc>
  61d1ac:	e5953000 	ldr	r3, [r5]
  61d1b0:	e3a01001 	mov	r1, #1	; 0x1
  61d1b4:	e513800c 	ldr	r8, [r3, #-12]
  61d1b8:	e0857008 	add	r7, r5, r8
  61d1bc:	e2870004 	add	r0, r7, #4	; 0x4
  61d1c0:	ebf5a6ac 	bl	386c78 <__aeabi_uwrite8+0x648>
  61d1c4:	e3500000 	cmp	r0, #0	; 0x0
  61d1c8:	0a0000fb 	beq	61d5bc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x7bc>
  61d1cc:	e59f2538 	ldr	r2, [pc, #1336]	; 61d70c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x90c>
  61d1d0:	e3a03000 	mov	r3, #0	; 0x0
  61d1d4:	e28d0040 	add	r0, sp, #64	; 0x40
  61d1d8:	e58431a0 	str	r3, [r4, #416]
  61d1dc:	e08f2002 	add	r2, pc, r2
  61d1e0:	e1a01006 	mov	r1, r6
  61d1e4:	eb01edf5 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61d1e8:	e59d5040 	ldr	r5, [sp, #64]
  61d1ec:	e3550000 	cmp	r5, #0	; 0x0
  61d1f0:	e58451a0 	str	r5, [r4, #416]
  61d1f4:	0a000007 	beq	61d218 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x418>
  61d1f8:	e5953000 	ldr	r3, [r5]
  61d1fc:	e3a01001 	mov	r1, #1	; 0x1
  61d200:	e513800c 	ldr	r8, [r3, #-12]
  61d204:	e0857008 	add	r7, r5, r8
  61d208:	e2870004 	add	r0, r7, #4	; 0x4
  61d20c:	ebf5a699 	bl	386c78 <__aeabi_uwrite8+0x648>
  61d210:	e3500000 	cmp	r0, #0	; 0x0
  61d214:	0a0000df 	beq	61d598 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x798>
  61d218:	e3550000 	cmp	r5, #0	; 0x0
  61d21c:	0a000007 	beq	61d240 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x440>
  61d220:	e59530dc 	ldr	r3, [r5, #220]
  61d224:	e3a01001 	mov	r1, #1	; 0x1
  61d228:	e3530000 	cmp	r3, #0	; 0x0
  61d22c:	12433004 	subne	r3, r3, #4	; 0x4
  61d230:	e1a00003 	mov	r0, r3
  61d234:	e5933000 	ldr	r3, [r3]
  61d238:	e1a0e00f 	mov	lr, pc
  61d23c:	e593f0d4 	ldr	pc, [r3, #212]
  61d240:	e59d3080 	ldr	r3, [sp, #128]
  61d244:	e28d003c 	add	r0, sp, #60	; 0x3c
  61d248:	e59f24c0 	ldr	r2, [pc, #1216]	; 61d710 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x910>
  61d24c:	e1a01006 	mov	r1, r6
  61d250:	e5835040 	str	r5, [r3, #64]
  61d254:	e08f2002 	add	r2, pc, r2
  61d258:	eb01edd8 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61d25c:	e59d503c 	ldr	r5, [sp, #60]
  61d260:	e59dc080 	ldr	ip, [sp, #128]
  61d264:	e3550000 	cmp	r5, #0	; 0x0
  61d268:	e58c5048 	str	r5, [ip, #72]
  61d26c:	0a000007 	beq	61d290 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x490>
  61d270:	e5953000 	ldr	r3, [r5]
  61d274:	e3a01001 	mov	r1, #1	; 0x1
  61d278:	e513800c 	ldr	r8, [r3, #-12]
  61d27c:	e0857008 	add	r7, r5, r8
  61d280:	e2870004 	add	r0, r7, #4	; 0x4
  61d284:	ebf5a67b 	bl	386c78 <__aeabi_uwrite8+0x648>
  61d288:	e3500000 	cmp	r0, #0	; 0x0
  61d28c:	0a0000b8 	beq	61d574 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x774>
  61d290:	e59f247c 	ldr	r2, [pc, #1148]	; 61d714 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x914>
  61d294:	e1a01006 	mov	r1, r6
  61d298:	e28d0038 	add	r0, sp, #56	; 0x38
  61d29c:	e08f2002 	add	r2, pc, r2
  61d2a0:	eb01edc6 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61d2a4:	e59d5038 	ldr	r5, [sp, #56]
  61d2a8:	e59d1080 	ldr	r1, [sp, #128]
  61d2ac:	e3550000 	cmp	r5, #0	; 0x0
  61d2b0:	e581505c 	str	r5, [r1, #92]
  61d2b4:	0a000007 	beq	61d2d8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x4d8>
  61d2b8:	e5953000 	ldr	r3, [r5]
  61d2bc:	e3a01001 	mov	r1, #1	; 0x1
  61d2c0:	e513800c 	ldr	r8, [r3, #-12]
  61d2c4:	e0857008 	add	r7, r5, r8
  61d2c8:	e2870004 	add	r0, r7, #4	; 0x4
  61d2cc:	ebf5a669 	bl	386c78 <__aeabi_uwrite8+0x648>
  61d2d0:	e3500000 	cmp	r0, #0	; 0x0
  61d2d4:	0a000090 	beq	61d51c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x71c>
  61d2d8:	e3a03001 	mov	r3, #1	; 0x1
  61d2dc:	e5c436c8 	strb	r3, [r4, #1736]
  61d2e0:	e5963124 	ldr	r3, [r6, #292]
  61d2e4:	e3530000 	cmp	r3, #0	; 0x0
  61d2e8:	0a000098 	beq	61d550 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x750>
  61d2ec:	e59f1424 	ldr	r1, [pc, #1060]	; 61d718 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x918>
  61d2f0:	e2866f49 	add	r6, r6, #292	; 0x124
  61d2f4:	e1a00006 	mov	r0, r6
  61d2f8:	e08f1001 	add	r1, pc, r1
  61d2fc:	eb065433 	bl	7b23d0 <_ZNK6glitch7collada16CColladaDatabase11getMaterialEPKc>
  61d300:	e3a03000 	mov	r3, #0	; 0x0
  61d304:	e58d3034 	str	r3, [sp, #52]
  61d308:	e3500000 	cmp	r0, #0	; 0x0
  61d30c:	0a0000ef 	beq	61d6d0 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8d0>
  61d310:	e590c010 	ldr	ip, [r0, #16]
  61d314:	e15c0003 	cmp	ip, r3
  61d318:	da000027 	ble	61d3bc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x5bc>
  61d31c:	e5900014 	ldr	r0, [r0, #20]
  61d320:	e1a02003 	mov	r2, r3
  61d324:	ea000001 	b	61d330 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x530>
  61d328:	e152000c 	cmp	r2, ip
  61d32c:	0a000022 	beq	61d3bc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x5bc>
  61d330:	e0804003 	add	r4, r0, r3
  61d334:	e2822001 	add	r2, r2, #1	; 0x1
  61d338:	e2833018 	add	r3, r3, #24	; 0x18
  61d33c:	e5941008 	ldr	r1, [r4, #8]
  61d340:	e351000d 	cmp	r1, #13	; 0xd
  61d344:	1afffff7 	bne	61d328 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x528>
  61d348:	e5941014 	ldr	r1, [r4, #20]
  61d34c:	e5911000 	ldr	r1, [r1]
  61d350:	e3510000 	cmp	r1, #0	; 0x0
  61d354:	0afffff3 	beq	61d328 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x528>
  61d358:	ebf5d09e 	bl	3915d8 <_Z17GetTextureManagerv>
  61d35c:	e5942014 	ldr	r2, [r4, #20]
  61d360:	e28d4030 	add	r4, sp, #48	; 0x30
  61d364:	e3a03000 	mov	r3, #0	; 0x0
  61d368:	e5922000 	ldr	r2, [r2]
  61d36c:	e5922000 	ldr	r2, [r2]
  61d370:	e5922008 	ldr	r2, [r2, #8]
  61d374:	e1a01000 	mov	r1, r0
  61d378:	e1a00004 	mov	r0, r4
  61d37c:	eb04ebd0 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  61d380:	e59d2030 	ldr	r2, [sp, #48]
  61d384:	e3520000 	cmp	r2, #0	; 0x0
  61d388:	e58d2024 	str	r2, [sp, #36]
  61d38c:	0a000003 	beq	61d3a0 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x5a0>
  61d390:	e2820004 	add	r0, r2, #4	; 0x4
  61d394:	e3a01001 	mov	r1, #1	; 0x1
  61d398:	ebf5a628 	bl	386c40 <__aeabi_uwrite8+0x610>
  61d39c:	e59d2024 	ldr	r2, [sp, #36]
  61d3a0:	e59d3034 	ldr	r3, [sp, #52]
  61d3a4:	e28d0024 	add	r0, sp, #36	; 0x24
  61d3a8:	e58d2034 	str	r2, [sp, #52]
  61d3ac:	e58d3024 	str	r3, [sp, #36]
  61d3b0:	ebf75d7d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  61d3b4:	e1a00004 	mov	r0, r4
  61d3b8:	ebf75d7b 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  61d3bc:	e59f1358 	ldr	r1, [pc, #856]	; 61d71c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x91c>
  61d3c0:	e1a00006 	mov	r0, r6
  61d3c4:	e3a04000 	mov	r4, #0	; 0x0
  61d3c8:	e58d402c 	str	r4, [sp, #44]
  61d3cc:	e08f1001 	add	r1, pc, r1
  61d3d0:	eb0653fe 	bl	7b23d0 <_ZNK6glitch7collada16CColladaDatabase11getMaterialEPKc>
  61d3d4:	e3500000 	cmp	r0, #0	; 0x0
  61d3d8:	0a0000c2 	beq	61d6e8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8e8>
  61d3dc:	e5901010 	ldr	r1, [r0, #16]
  61d3e0:	e1510004 	cmp	r1, r4
  61d3e4:	da000027 	ble	61d488 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x688>
  61d3e8:	e5900014 	ldr	r0, [r0, #20]
  61d3ec:	e1a03004 	mov	r3, r4
  61d3f0:	ea000001 	b	61d3fc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x5fc>
  61d3f4:	e1530001 	cmp	r3, r1
  61d3f8:	0a000022 	beq	61d488 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x688>
  61d3fc:	e0805004 	add	r5, r0, r4
  61d400:	e2833001 	add	r3, r3, #1	; 0x1
  61d404:	e2844018 	add	r4, r4, #24	; 0x18
  61d408:	e5952008 	ldr	r2, [r5, #8]
  61d40c:	e352000d 	cmp	r2, #13	; 0xd
  61d410:	1afffff7 	bne	61d3f4 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x5f4>
  61d414:	e5952014 	ldr	r2, [r5, #20]
  61d418:	e5922000 	ldr	r2, [r2]
  61d41c:	e3520000 	cmp	r2, #0	; 0x0
  61d420:	0afffff3 	beq	61d3f4 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x5f4>
  61d424:	ebf5d06b 	bl	3915d8 <_Z17GetTextureManagerv>
  61d428:	e5952014 	ldr	r2, [r5, #20]
  61d42c:	e28d4028 	add	r4, sp, #40	; 0x28
  61d430:	e3a03000 	mov	r3, #0	; 0x0
  61d434:	e5922000 	ldr	r2, [r2]
  61d438:	e5922000 	ldr	r2, [r2]
  61d43c:	e5922008 	ldr	r2, [r2, #8]
  61d440:	e1a01000 	mov	r1, r0
  61d444:	e1a00004 	mov	r0, r4
  61d448:	eb04eb9d 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  61d44c:	e59d2028 	ldr	r2, [sp, #40]
  61d450:	e3520000 	cmp	r2, #0	; 0x0
  61d454:	e58d2020 	str	r2, [sp, #32]
  61d458:	0a000003 	beq	61d46c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x66c>
  61d45c:	e2820004 	add	r0, r2, #4	; 0x4
  61d460:	e3a01001 	mov	r1, #1	; 0x1
  61d464:	ebf5a5f5 	bl	386c40 <__aeabi_uwrite8+0x610>
  61d468:	e59d2020 	ldr	r2, [sp, #32]
  61d46c:	e59d302c 	ldr	r3, [sp, #44]
  61d470:	e28d0020 	add	r0, sp, #32	; 0x20
  61d474:	e58d202c 	str	r2, [sp, #44]
  61d478:	e58d3020 	str	r3, [sp, #32]
  61d47c:	ebf75d4a 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  61d480:	e1a00004 	mov	r0, r4
  61d484:	ebf75d48 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  61d488:	e59d3034 	ldr	r3, [sp, #52]
  61d48c:	e3530000 	cmp	r3, #0	; 0x0
  61d490:	0a000091 	beq	61d6dc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8dc>
  61d494:	e59d302c 	ldr	r3, [sp, #44]
  61d498:	e3530000 	cmp	r3, #0	; 0x0
  61d49c:	0a000087 	beq	61d6c0 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8c0>
  61d4a0:	e59d2034 	ldr	r2, [sp, #52]
  61d4a4:	e28d002c 	add	r0, sp, #44	; 0x2c
  61d4a8:	e59dc080 	ldr	ip, [sp, #128]
  61d4ac:	e58c3038 	str	r3, [ip, #56]
  61d4b0:	e58c2034 	str	r2, [ip, #52]
  61d4b4:	ebf75d3c 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  61d4b8:	e28d0034 	add	r0, sp, #52	; 0x34
  61d4bc:	ebf75d3a 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  61d4c0:	e59d4054 	ldr	r4, [sp, #84]
  61d4c4:	e3540000 	cmp	r4, #0	; 0x0
  61d4c8:	0a000007 	beq	61d4ec <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x6ec>
  61d4cc:	e5943000 	ldr	r3, [r4]
  61d4d0:	e3a01001 	mov	r1, #1	; 0x1
  61d4d4:	e513600c 	ldr	r6, [r3, #-12]
  61d4d8:	e0845006 	add	r5, r4, r6
  61d4dc:	e2850004 	add	r0, r5, #4	; 0x4
  61d4e0:	ebf5a5e4 	bl	386c78 <__aeabi_uwrite8+0x648>
  61d4e4:	e3500000 	cmp	r0, #0	; 0x0
  61d4e8:	0a000002 	beq	61d4f8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x6f8>
  61d4ec:	e59d0008 	ldr	r0, [sp, #8]
  61d4f0:	e28dd05c 	add	sp, sp, #92	; 0x5c
  61d4f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  61d4f8:	e1a00005 	mov	r0, r5
  61d4fc:	e7943006 	ldr	r3, [r4, r6]
  61d500:	e1a0e00f 	mov	lr, pc
  61d504:	e593f008 	ldr	pc, [r3, #8]
  61d508:	e7943006 	ldr	r3, [r4, r6]
  61d50c:	e1a00005 	mov	r0, r5
  61d510:	e1a0e00f 	mov	lr, pc
  61d514:	e593f004 	ldr	pc, [r3, #4]
  61d518:	eafffff3 	b	61d4ec <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x6ec>
  61d51c:	e1a00007 	mov	r0, r7
  61d520:	e7953008 	ldr	r3, [r5, r8]
  61d524:	e1a0e00f 	mov	lr, pc
  61d528:	e593f008 	ldr	pc, [r3, #8]
  61d52c:	e7953008 	ldr	r3, [r5, r8]
  61d530:	e1a00007 	mov	r0, r7
  61d534:	e1a0e00f 	mov	lr, pc
  61d538:	e593f004 	ldr	pc, [r3, #4]
  61d53c:	e3a03001 	mov	r3, #1	; 0x1
  61d540:	e5c436c8 	strb	r3, [r4, #1736]
  61d544:	e5963124 	ldr	r3, [r6, #292]
  61d548:	e3530000 	cmp	r3, #0	; 0x0
  61d54c:	1affff66 	bne	61d2ec <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x4ec>
  61d550:	e59f01c8 	ldr	r0, [pc, #456]	; 61d720 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x920>
  61d554:	e3a010a6 	mov	r1, #166	; 0xa6
  61d558:	e59f21c4 	ldr	r2, [pc, #452]	; 61d724 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x924>
  61d55c:	e59f31c4 	ldr	r3, [pc, #452]	; 61d728 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x928>
  61d560:	e08f0000 	add	r0, pc, r0
  61d564:	e08f2002 	add	r2, pc, r2
  61d568:	e08f3003 	add	r3, pc, r3
  61d56c:	ebf54f83 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61d570:	eaffff5d 	b	61d2ec <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x4ec>
  61d574:	e1a00007 	mov	r0, r7
  61d578:	e7953008 	ldr	r3, [r5, r8]
  61d57c:	e1a0e00f 	mov	lr, pc
  61d580:	e593f008 	ldr	pc, [r3, #8]
  61d584:	e7953008 	ldr	r3, [r5, r8]
  61d588:	e1a00007 	mov	r0, r7
  61d58c:	e1a0e00f 	mov	lr, pc
  61d590:	e593f004 	ldr	pc, [r3, #4]
  61d594:	eaffff3d 	b	61d290 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x490>
  61d598:	e1a00007 	mov	r0, r7
  61d59c:	e7953008 	ldr	r3, [r5, r8]
  61d5a0:	e1a0e00f 	mov	lr, pc
  61d5a4:	e593f008 	ldr	pc, [r3, #8]
  61d5a8:	e7953008 	ldr	r3, [r5, r8]
  61d5ac:	e1a00007 	mov	r0, r7
  61d5b0:	e1a0e00f 	mov	lr, pc
  61d5b4:	e593f004 	ldr	pc, [r3, #4]
  61d5b8:	eaffff16 	b	61d218 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x418>
  61d5bc:	e1a00007 	mov	r0, r7
  61d5c0:	e7953008 	ldr	r3, [r5, r8]
  61d5c4:	e1a0e00f 	mov	lr, pc
  61d5c8:	e593f008 	ldr	pc, [r3, #8]
  61d5cc:	e7953008 	ldr	r3, [r5, r8]
  61d5d0:	e1a00007 	mov	r0, r7
  61d5d4:	e1a0e00f 	mov	lr, pc
  61d5d8:	e593f004 	ldr	pc, [r3, #4]
  61d5dc:	eafffefa 	b	61d1cc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3cc>
  61d5e0:	e59d3014 	ldr	r3, [sp, #20]
  61d5e4:	e3a010a6 	mov	r1, #166	; 0xa6
  61d5e8:	e59d000c 	ldr	r0, [sp, #12]
  61d5ec:	e59d2010 	ldr	r2, [sp, #16]
  61d5f0:	ebf54f62 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61d5f4:	e5993000 	ldr	r3, [r9]
  61d5f8:	eafffeac 	b	61d0b0 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2b0>
  61d5fc:	e59dc01c 	ldr	ip, [sp, #28]
  61d600:	e3a010a6 	mov	r1, #166	; 0xa6
  61d604:	e59f3120 	ldr	r3, [pc, #288]	; 61d72c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x92c>
  61d608:	e59d0018 	ldr	r0, [sp, #24]
  61d60c:	e08f200c 	add	r2, pc, ip
  61d610:	e08f3003 	add	r3, pc, r3
  61d614:	ebf54f59 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61d618:	e59d3054 	ldr	r3, [sp, #84]
  61d61c:	eafffe9b 	b	61d090 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x290>
  61d620:	e59f0108 	ldr	r0, [pc, #264]	; 61d730 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x930>
  61d624:	e3a010a6 	mov	r1, #166	; 0xa6
  61d628:	e59f2104 	ldr	r2, [pc, #260]	; 61d734 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x934>
  61d62c:	e59f3104 	ldr	r3, [pc, #260]	; 61d738 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x938>
  61d630:	e08f0000 	add	r0, pc, r0
  61d634:	e08f2002 	add	r2, pc, r2
  61d638:	e08f3003 	add	r3, pc, r3
  61d63c:	ebf54f4f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61d640:	e5998000 	ldr	r8, [r9]
  61d644:	eafffe8c 	b	61d07c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x27c>
  61d648:	e59f00ec 	ldr	r0, [pc, #236]	; 61d73c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x93c>
  61d64c:	e3a010a6 	mov	r1, #166	; 0xa6
  61d650:	e59f20e8 	ldr	r2, [pc, #232]	; 61d740 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x940>
  61d654:	e59f30e8 	ldr	r3, [pc, #232]	; 61d744 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x944>
  61d658:	e08f0000 	add	r0, pc, r0
  61d65c:	e08f2002 	add	r2, pc, r2
  61d660:	e08f3003 	add	r3, pc, r3
  61d664:	ebf54f45 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61d668:	e59d3054 	ldr	r3, [sp, #84]
  61d66c:	eafffe7a 	b	61d05c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x25c>
  61d670:	e59f00d0 	ldr	r0, [pc, #208]	; 61d748 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x948>
  61d674:	e3a010a6 	mov	r1, #166	; 0xa6
  61d678:	e59f20cc 	ldr	r2, [pc, #204]	; 61d74c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x94c>
  61d67c:	e59f30cc 	ldr	r3, [pc, #204]	; 61d750 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x950>
  61d680:	e08f0000 	add	r0, pc, r0
  61d684:	e08f2002 	add	r2, pc, r2
  61d688:	e08f3003 	add	r3, pc, r3
  61d68c:	ebf54f3b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61d690:	e5983000 	ldr	r3, [r8]
  61d694:	eafffe68 	b	61d03c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x23c>
  61d698:	e59f00b4 	ldr	r0, [pc, #180]	; 61d754 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x954>
  61d69c:	e3a010a6 	mov	r1, #166	; 0xa6
  61d6a0:	e59f20b0 	ldr	r2, [pc, #176]	; 61d758 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x958>
  61d6a4:	e59f30b0 	ldr	r3, [pc, #176]	; 61d75c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x95c>
  61d6a8:	e08f0000 	add	r0, pc, r0
  61d6ac:	e08f2002 	add	r2, pc, r2
  61d6b0:	e08f3003 	add	r3, pc, r3
  61d6b4:	ebf54f31 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61d6b8:	e59d3054 	ldr	r3, [sp, #84]
  61d6bc:	eafffe56 	b	61d01c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x21c>
  61d6c0:	e1a00006 	mov	r0, r6
  61d6c4:	ebffea1e 	bl	617f44 <_ZNK6glitch7collada16CColladaDatabase19getAbsoluteFilenameEv>
  61d6c8:	e59d302c 	ldr	r3, [sp, #44]
  61d6cc:	eaffff73 	b	61d4a0 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x6a0>
  61d6d0:	e1a00006 	mov	r0, r6
  61d6d4:	ebffea1a 	bl	617f44 <_ZNK6glitch7collada16CColladaDatabase19getAbsoluteFilenameEv>
  61d6d8:	eaffff37 	b	61d3bc <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x5bc>
  61d6dc:	e1a00006 	mov	r0, r6
  61d6e0:	ebffea17 	bl	617f44 <_ZNK6glitch7collada16CColladaDatabase19getAbsoluteFilenameEv>
  61d6e4:	eaffff6a 	b	61d494 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x694>
  61d6e8:	e1a00006 	mov	r0, r6
  61d6ec:	ebffea14 	bl	617f44 <_ZNK6glitch7collada16CColladaDatabase19getAbsoluteFilenameEv>
  61d6f0:	eaffff64 	b	61d488 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x688>
  61d6f4:	0070cf3c 	.word	0x0070cf3c
  61d6f8:	007391e0 	.word	0x007391e0
  61d6fc:	0073881c 	.word	0x0073881c
  61d700:	0070cf54 	.word	0x0070cf54
  61d704:	0070cf0c 	.word	0x0070cf0c
  61d708:	0072631c 	.word	0x0072631c
  61d70c:	00731408 	.word	0x00731408
  61d710:	0073806c 	.word	0x0073806c
  61d714:	0073803c 	.word	0x0073803c
  61d718:	00737ff8 	.word	0x00737ff8
  61d71c:	00737f30 	.word	0x00737f30
  61d720:	0070c834 	.word	0x0070c834
  61d724:	00738870 	.word	0x00738870
  61d728:	0070c868 	.word	0x0070c868
  61d72c:	0070c7c0 	.word	0x0070c7c0
  61d730:	0070c764 	.word	0x0070c764
  61d734:	00738a14 	.word	0x00738a14
  61d738:	0070c798 	.word	0x0070c798
  61d73c:	0070c73c 	.word	0x0070c73c
  61d740:	007387cc 	.word	0x007387cc
  61d744:	0070c770 	.word	0x0070c770
  61d748:	0070c714 	.word	0x0070c714
  61d74c:	007389c4 	.word	0x007389c4
  61d750:	0070c748 	.word	0x0070c748
  61d754:	0070c6ec 	.word	0x0070c6ec
  61d758:	0073877c 	.word	0x0073877c
  61d75c:	0070c720 	.word	0x0070c720

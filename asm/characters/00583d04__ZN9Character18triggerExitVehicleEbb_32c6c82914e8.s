/* _ZN9Character18triggerExitVehicleEbb
 * Character::triggerExitVehicle(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20800
 * Address: 0x00583d04  Size: 0x314
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20800
 * Status: analysis listing
 */

00583d04 <_ZN9Character18triggerExitVehicleEbb>:
  583d04:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  583d08:	e5d038f9 	ldrb	r3, [r0, #2297]
  583d0c:	e24dd018 	sub	sp, sp, #24	; 0x18
  583d10:	e1a04000 	mov	r4, r0
  583d14:	e3530000 	cmp	r3, #0	; 0x0
  583d18:	e1a07001 	mov	r7, r1
  583d1c:	e1a06002 	mov	r6, r2
  583d20:	0a00004d 	beq	583e5c <_ZN9Character18triggerExitVehicleEbb+0x158>
  583d24:	e5905708 	ldr	r5, [r0, #1800]
  583d28:	e3750001 	cmn	r5, #1	; 0x1
  583d2c:	0a00007e 	beq	583f2c <_ZN9Character18triggerExitVehicleEbb+0x228>
  583d30:	e3550000 	cmp	r5, #0	; 0x0
  583d34:	e5902884 	ldr	r2, [r0, #2180]
  583d38:	ba000049 	blt	583e64 <_ZN9Character18triggerExitVehicleEbb+0x160>
  583d3c:	e59237d0 	ldr	r3, [r2, #2000]
  583d40:	e1550003 	cmp	r5, r3
  583d44:	aa000046 	bge	583e64 <_ZN9Character18triggerExitVehicleEbb+0x160>
  583d48:	e59217dc 	ldr	r1, [r2, #2012]
  583d4c:	e0850105 	add	r0, r5, r5, lsl #2
  583d50:	e3a03000 	mov	r3, #0	; 0x0
  583d54:	e0810100 	add	r0, r1, r0, lsl #2
  583d58:	e5901008 	ldr	r1, [r0, #8]
  583d5c:	e590800c 	ldr	r8, [r0, #12]
  583d60:	e3710001 	cmn	r1, #1	; 0x1
  583d64:	e58d3014 	str	r3, [sp, #20]
  583d68:	e58d3010 	str	r3, [sp, #16]
  583d6c:	0a00003f 	beq	583e70 <_ZN9Character18triggerExitVehicleEbb+0x16c>
  583d70:	e592c000 	ldr	ip, [r2]
  583d74:	e1a00002 	mov	r0, r2
  583d78:	e58d3000 	str	r3, [sp]
  583d7c:	e1a02004 	mov	r2, r4
  583d80:	e28d3014 	add	r3, sp, #20	; 0x14
  583d84:	e1a0e00f 	mov	lr, pc
  583d88:	e59cf1c4 	ldr	pc, [ip, #452]
  583d8c:	e2503000 	subs	r3, r0, #0	; 0x0
  583d90:	1a000065 	bne	583f2c <_ZN9Character18triggerExitVehicleEbb+0x228>
  583d94:	e3580000 	cmp	r8, #0	; 0x0
  583d98:	e5942884 	ldr	r2, [r4, #2180]
  583d9c:	ba000012 	blt	583dec <_ZN9Character18triggerExitVehicleEbb+0xe8>
  583da0:	e59217d4 	ldr	r1, [r2, #2004]
  583da4:	e1580001 	cmp	r8, r1
  583da8:	aa00000f 	bge	583dec <_ZN9Character18triggerExitVehicleEbb+0xe8>
  583dac:	e59217e8 	ldr	r1, [r2, #2024]
  583db0:	e3a0002c 	mov	r0, #44	; 0x2c
  583db4:	e0211890 	mla	r1, r0, r8, r1
  583db8:	e591a014 	ldr	sl, [r1, #20]
  583dbc:	e37a0001 	cmn	sl, #1	; 0x1
  583dc0:	0a000009 	beq	583dec <_ZN9Character18triggerExitVehicleEbb+0xe8>
  583dc4:	e592c000 	ldr	ip, [r2]
  583dc8:	e1a00002 	mov	r0, r2
  583dcc:	e58d3000 	str	r3, [sp]
  583dd0:	e1a01008 	mov	r1, r8
  583dd4:	e1a02004 	mov	r2, r4
  583dd8:	e28d3010 	add	r3, sp, #16	; 0x10
  583ddc:	e1a0e00f 	mov	lr, pc
  583de0:	e59cf1c4 	ldr	pc, [ip, #452]
  583de4:	e3500000 	cmp	r0, #0	; 0x0
  583de8:	1a000081 	bne	583ff4 <_ZN9Character18triggerExitVehicleEbb+0x2f0>
  583dec:	e59d3014 	ldr	r3, [sp, #20]
  583df0:	e3530000 	cmp	r3, #0	; 0x0
  583df4:	15933020 	ldrne	r3, [r3, #32]
  583df8:	159330a4 	ldrne	r3, [r3, #164]
  583dfc:	15933000 	ldrne	r3, [r3]
  583e00:	e59d2010 	ldr	r2, [sp, #16]
  583e04:	e3520000 	cmp	r2, #0	; 0x0
  583e08:	15923020 	ldrne	r3, [r2, #32]
  583e0c:	159330a4 	ldrne	r3, [r3, #164]
  583e10:	15933000 	ldrne	r3, [r3]
  583e14:	e3530000 	cmp	r3, #0	; 0x0
  583e18:	0a000007 	beq	583e3c <_ZN9Character18triggerExitVehicleEbb+0x138>
  583e1c:	e593304c 	ldr	r3, [r3, #76]
  583e20:	e3a01000 	mov	r1, #0	; 0x0
  583e24:	e3a00002 	mov	r0, #2	; 0x2
  583e28:	e1c381d8 	ldrd	r8, [r3, #24]
  583e2c:	e0082000 	and	r2, r8, r0
  583e30:	e0093001 	and	r3, r9, r1
  583e34:	e1921003 	orrs	r1, r2, r3
  583e38:	1a00003b 	bne	583f2c <_ZN9Character18triggerExitVehicleEbb+0x228>
  583e3c:	e1a00004 	mov	r0, r4
  583e40:	e5943000 	ldr	r3, [r4]
  583e44:	e1a0e00f 	mov	lr, pc
  583e48:	e593f1e0 	ldr	pc, [r3, #480]
  583e4c:	e1a01004 	mov	r1, r4
  583e50:	e28d0008 	add	r0, sp, #8	; 0x8
  583e54:	e3a02001 	mov	r2, #1	; 0x1
  583e58:	ebfff483 	bl	58106c <_ZN9Character25teleportToNearestTriangleEt>
  583e5c:	e28dd018 	add	sp, sp, #24	; 0x18
  583e60:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  583e64:	e3a03000 	mov	r3, #0	; 0x0
  583e68:	e58d3010 	str	r3, [sp, #16]
  583e6c:	e58d3014 	str	r3, [sp, #20]
  583e70:	e1a01002 	mov	r1, r2
  583e74:	e1a00004 	mov	r0, r4
  583e78:	ebffe8bd 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  583e7c:	e5940884 	ldr	r0, [r4, #2180]
  583e80:	eb0294fb 	bl	629274 <_ZNK7Vehicle9isInWaterEv>
  583e84:	e3500000 	cmp	r0, #0	; 0x0
  583e88:	0a000021 	beq	583f14 <_ZN9Character18triggerExitVehicleEbb+0x210>
  583e8c:	e5943884 	ldr	r3, [r4, #2180]
  583e90:	e59f217c 	ldr	r2, [pc, #380]	; 584014 <_ZN9Character18triggerExitVehicleEbb+0x310>
  583e94:	e5933050 	ldr	r3, [r3, #80]
  583e98:	e79f2002 	ldr	r2, [pc, r2]
  583e9c:	e5922010 	ldr	r2, [r2, #16]
  583ea0:	e1a01303 	lsl	r1, r3, #6
  583ea4:	e0413183 	sub	r3, r1, r3, lsl #3
  583ea8:	e0823003 	add	r3, r2, r3
  583eac:	e5933010 	ldr	r3, [r3, #16]
  583eb0:	e3530006 	cmp	r3, #6	; 0x6
  583eb4:	0a000016 	beq	583f14 <_ZN9Character18triggerExitVehicleEbb+0x210>
  583eb8:	e5943670 	ldr	r3, [r4, #1648]
  583ebc:	e3570000 	cmp	r7, #0	; 0x0
  583ec0:	e3833004 	orr	r3, r3, #4	; 0x4
  583ec4:	e5843670 	str	r3, [r4, #1648]
  583ec8:	1a000019 	bne	583f34 <_ZN9Character18triggerExitVehicleEbb+0x230>
  583ecc:	e3a03001 	mov	r3, #1	; 0x1
  583ed0:	e5c43620 	strb	r3, [r4, #1568]
  583ed4:	e30038b8 	movw	r3, #2232	; 0x8b8
  583ed8:	e3e06c01 	mvn	r6, #256	; 0x100
  583edc:	e3e07000 	mvn	r7, #0	; 0x0
  583ee0:	e18480d3 	ldrd	r8, [r4, r3]
  583ee4:	e0080006 	and	r0, r8, r6
  583ee8:	e3a08502 	mov	r8, #8388608	; 0x800000
  583eec:	e0006008 	and	r6, r0, r8
  583ef0:	e0091007 	and	r1, r9, r7
  583ef4:	e3560502 	cmp	r6, #8388608	; 0x800000
  583ef8:	e3a09000 	mov	r9, #0	; 0x0
  583efc:	e18400f3 	strd	r0, [r4, r3]
  583f00:	e0017009 	and	r7, r1, r9
  583f04:	0a000019 	beq	583f70 <_ZN9Character18triggerExitVehicleEbb+0x26c>
  583f08:	e1a00004 	mov	r0, r4
  583f0c:	ebffe81b 	bl	57df80 <_ZN9Character22teleportShapeToVehicleEv>
  583f10:	eaffffd1 	b	583e5c <_ZN9Character18triggerExitVehicleEbb+0x158>
  583f14:	e3560000 	cmp	r6, #0	; 0x0
  583f18:	0a00001c 	beq	583f90 <_ZN9Character18triggerExitVehicleEbb+0x28c>
  583f1c:	e5943670 	ldr	r3, [r4, #1648]
  583f20:	e3833008 	orr	r3, r3, #8	; 0x8
  583f24:	e5843670 	str	r3, [r4, #1648]
  583f28:	eaffffe9 	b	583ed4 <_ZN9Character18triggerExitVehicleEbb+0x1d0>
  583f2c:	e5942884 	ldr	r2, [r4, #2180]
  583f30:	eaffffce 	b	583e70 <_ZN9Character18triggerExitVehicleEbb+0x16c>
  583f34:	e5940884 	ldr	r0, [r4, #2180]
  583f38:	e5d037d8 	ldrb	r3, [r0, #2008]
  583f3c:	e3530000 	cmp	r3, #0	; 0x0
  583f40:	0affffe1 	beq	583ecc <_ZN9Character18triggerExitVehicleEbb+0x1c8>
  583f44:	eb0294e0 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  583f48:	e3500000 	cmp	r0, #0	; 0x0
  583f4c:	1affffde 	bne	583ecc <_ZN9Character18triggerExitVehicleEbb+0x1c8>
  583f50:	e30038b8 	movw	r3, #2232	; 0x8b8
  583f54:	e3a06000 	mov	r6, #0	; 0x0
  583f58:	e3a07004 	mov	r7, #4	; 0x4
  583f5c:	e18480d3 	ldrd	r8, [r4, r3]
  583f60:	e1880006 	orr	r0, r8, r6
  583f64:	e1891007 	orr	r1, r9, r7
  583f68:	e18400f3 	strd	r0, [r4, r3]
  583f6c:	eaffffd6 	b	583ecc <_ZN9Character18triggerExitVehicleEbb+0x1c8>
  583f70:	e3570000 	cmp	r7, #0	; 0x0
  583f74:	1affffe3 	bne	583f08 <_ZN9Character18triggerExitVehicleEbb+0x204>
  583f78:	e3e08502 	mvn	r8, #8388608	; 0x800000
  583f7c:	e3e09000 	mvn	r9, #0	; 0x0
  583f80:	e0006008 	and	r6, r0, r8
  583f84:	e0017009 	and	r7, r1, r9
  583f88:	e18460f3 	strd	r6, [r4, r3]
  583f8c:	eaffffdd 	b	583f08 <_ZN9Character18triggerExitVehicleEbb+0x204>
  583f90:	e5943884 	ldr	r3, [r4, #2180]
  583f94:	e1a00003 	mov	r0, r3
  583f98:	e5933000 	ldr	r3, [r3]
  583f9c:	e1a0e00f 	mov	lr, pc
  583fa0:	e593f0a0 	ldr	pc, [r3, #160]
  583fa4:	eef37a02 	fconsts	s15, #50
  583fa8:	ee070a10 	fmsr	s14, r0
  583fac:	eeb47ae7 	fcmpes	s14, s15
  583fb0:	eef1fa10 	fmstat
  583fb4:	caffffd8 	bgt	583f1c <_ZN9Character18triggerExitVehicleEbb+0x218>
  583fb8:	e5940884 	ldr	r0, [r4, #2180]
  583fbc:	eb02946b 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  583fc0:	e3500000 	cmp	r0, #0	; 0x0
  583fc4:	0affffbb 	beq	583eb8 <_ZN9Character18triggerExitVehicleEbb+0x1b4>
  583fc8:	e5943884 	ldr	r3, [r4, #2180]
  583fcc:	e1a00003 	mov	r0, r3
  583fd0:	e5933000 	ldr	r3, [r3]
  583fd4:	e1a0e00f 	mov	lr, pc
  583fd8:	e593f0a8 	ldr	pc, [r3, #168]
  583fdc:	eddf7a0b 	flds	s15, [pc, #44]
  583fe0:	ee070a10 	fmsr	s14, r0
  583fe4:	eeb47a67 	fcmps	s14, s15
  583fe8:	eef1fa10 	fmstat
  583fec:	baffffb1 	blt	583eb8 <_ZN9Character18triggerExitVehicleEbb+0x1b4>
  583ff0:	eaffffc9 	b	583f1c <_ZN9Character18triggerExitVehicleEbb+0x218>
  583ff4:	e1a0200a 	mov	r2, sl
  583ff8:	e1a01005 	mov	r1, r5
  583ffc:	e5940884 	ldr	r0, [r4, #2180]
  584000:	e3a03001 	mov	r3, #1	; 0x1
  584004:	eb0281ef 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  584008:	e5942884 	ldr	r2, [r4, #2180]
  58400c:	eaffff97 	b	583e70 <_ZN9Character18triggerExitVehicleEbb+0x16c>
  584010:	43c80000 	.word	0x43c80000
  584014:	00904c0c 	.word	0x00904c0c

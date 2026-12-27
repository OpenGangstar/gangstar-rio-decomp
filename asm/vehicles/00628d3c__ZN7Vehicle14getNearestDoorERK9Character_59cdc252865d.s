/* _ZN7Vehicle14getNearestDoorERK9Character
 * Vehicle::getNearestDoor(Character const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20066
 * Address: 0x00628d3c  Size: 0x2d4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20066
 * Status: analysis listing
 */

00628d3c <_ZN7Vehicle14getNearestDoorERK9Character>:
  628d3c:	e59f22c0 	ldr	r2, [pc, #704]	; 629004 <_ZN7Vehicle14getNearestDoorERK9Character+0x2c8>
  628d40:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  628d44:	ed2d8b02 	vstmdb	sp!, {d8}
  628d48:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  628d4c:	ed9f8aab 	flds	s16, [pc, #684]
  628d50:	e1a05000 	mov	r5, r0
  628d54:	e28d0038 	add	r0, sp, #56	; 0x38
  628d58:	e58d2010 	str	r2, [sp, #16]
  628d5c:	e1a06001 	mov	r6, r1
  628d60:	e5913000 	ldr	r3, [r1]
  628d64:	e1a0e00f 	mov	lr, pc
  628d68:	e593f06c 	ldr	pc, [r3, #108]
  628d6c:	e59517d4 	ldr	r1, [r5, #2004]
  628d70:	e59d3010 	ldr	r3, [sp, #16]
  628d74:	ed8d8a10 	fsts	s16, [sp, #64]
  628d78:	e3510000 	cmp	r1, #0	; 0x0
  628d7c:	e08f3003 	add	r3, pc, r3
  628d80:	d3e01000 	mvnle	r1, #0	; 0x0
  628d84:	e58d3010 	str	r3, [sp, #16]
  628d88:	d58d1014 	strle	r1, [sp, #20]
  628d8c:	da000060 	ble	628f14 <_ZN7Vehicle14getNearestDoorERK9Character+0x1d8>
  628d90:	e3a07000 	mov	r7, #0	; 0x0
  628d94:	e59f226c 	ldr	r2, [pc, #620]	; 629008 <_ZN7Vehicle14getNearestDoorERK9Character+0x2cc>
  628d98:	e59f326c 	ldr	r3, [pc, #620]	; 62900c <_ZN7Vehicle14getNearestDoorERK9Character+0x2d0>
  628d9c:	e1a04007 	mov	r4, r7
  628da0:	e30088b8 	movw	r8, #2232	; 0x8b8
  628da4:	e3a0a502 	mov	sl, #8388608	; 0x800000
  628da8:	e3a0b000 	mov	fp, #0	; 0x0
  628dac:	e1a09007 	mov	r9, r7
  628db0:	e08f3003 	add	r3, pc, r3
  628db4:	e58d201c 	str	r2, [sp, #28]
  628db8:	e58d3024 	str	r3, [sp, #36]
  628dbc:	e28d2044 	add	r2, sp, #68	; 0x44
  628dc0:	e3e03000 	mvn	r3, #0	; 0x0
  628dc4:	e58d2018 	str	r2, [sp, #24]
  628dc8:	e58d3014 	str	r3, [sp, #20]
  628dcc:	e28d302c 	add	r3, sp, #44	; 0x2c
  628dd0:	e58d3020 	str	r3, [sp, #32]
  628dd4:	e18620d8 	ldrd	r2, [r6, r8]
  628dd8:	e002200a 	and	r2, r2, sl
  628ddc:	e003300b 	and	r3, r3, fp
  628de0:	e3520502 	cmp	r2, #8388608	; 0x800000
  628de4:	0a00004e 	beq	628f24 <_ZN7Vehicle14getNearestDoorERK9Character+0x1e8>
  628de8:	e59537dc 	ldr	r3, [r5, #2012]
  628dec:	e1a02003 	mov	r2, r3
  628df0:	e3540000 	cmp	r4, #0	; 0x0
  628df4:	1a000009 	bne	628e20 <_ZN7Vehicle14getNearestDoorERK9Character+0xe4>
  628df8:	e59507d0 	ldr	r0, [r5, #2000]
  628dfc:	e3500000 	cmp	r0, #0	; 0x0
  628e00:	d1a02003 	movle	r2, r3
  628e04:	da000005 	ble	628e20 <_ZN7Vehicle14getNearestDoorERK9Character+0xe4>
  628e08:	e5933000 	ldr	r3, [r3]
  628e0c:	e3530000 	cmp	r3, #0	; 0x0
  628e10:	0a000002 	beq	628e20 <_ZN7Vehicle14getNearestDoorERK9Character+0xe4>
  628e14:	e5d3061c 	ldrb	r0, [r3, #1564]
  628e18:	e3500000 	cmp	r0, #0	; 0x0
  628e1c:	1a00004e 	bne	628f5c <_ZN7Vehicle14getNearestDoorERK9Character+0x220>
  628e20:	e1510004 	cmp	r1, r4
  628e24:	d3e03013 	mvnle	r3, #19	; 0x13
  628e28:	da000004 	ble	628e40 <_ZN7Vehicle14getNearestDoorERK9Character+0x104>
  628e2c:	e59537e8 	ldr	r3, [r5, #2024]
  628e30:	e0833007 	add	r3, r3, r7
  628e34:	e5933014 	ldr	r3, [r3, #20]
  628e38:	e0833103 	add	r3, r3, r3, lsl #2
  628e3c:	e1a03103 	lsl	r3, r3, #2
  628e40:	e7923003 	ldr	r3, [r2, r3]
  628e44:	e3530000 	cmp	r3, #0	; 0x0
  628e48:	0a00000a 	beq	628e78 <_ZN7Vehicle14getNearestDoorERK9Character+0x13c>
  628e4c:	e1510004 	cmp	r1, r4
  628e50:	d3e03013 	mvnle	r3, #19	; 0x13
  628e54:	c59537e8 	ldrgt	r3, [r5, #2024]
  628e58:	c0833007 	addgt	r3, r3, r7
  628e5c:	c5933014 	ldrgt	r3, [r3, #20]
  628e60:	c0833103 	addgt	r3, r3, r3, lsl #2
  628e64:	c1a03103 	lslgt	r3, r3, #2
  628e68:	e7923003 	ldr	r3, [r2, r3]
  628e6c:	e5d33621 	ldrb	r3, [r3, #1569]
  628e70:	e3530000 	cmp	r3, #0	; 0x0
  628e74:	0a000022 	beq	628f04 <_ZN7Vehicle14getNearestDoorERK9Character+0x1c8>
  628e78:	e58d9044 	str	r9, [sp, #68]
  628e7c:	e1a00005 	mov	r0, r5
  628e80:	e58d9000 	str	r9, [sp]
  628e84:	e1a01004 	mov	r1, r4
  628e88:	e595c000 	ldr	ip, [r5]
  628e8c:	e1a02006 	mov	r2, r6
  628e90:	e59d3018 	ldr	r3, [sp, #24]
  628e94:	e1a0e00f 	mov	lr, pc
  628e98:	e59cf1c4 	ldr	pc, [ip, #452]
  628e9c:	e3500000 	cmp	r0, #0	; 0x0
  628ea0:	0a000016 	beq	628f00 <_ZN7Vehicle14getNearestDoorERK9Character+0x1c4>
  628ea4:	e59537e8 	ldr	r3, [r5, #2024]
  628ea8:	e0833007 	add	r3, r3, r7
  628eac:	e593101c 	ldr	r1, [r3, #28]
  628eb0:	e3510000 	cmp	r1, #0	; 0x0
  628eb4:	0a000011 	beq	628f00 <_ZN7Vehicle14getNearestDoorERK9Character+0x1c4>
  628eb8:	e59d0020 	ldr	r0, [sp, #32]
  628ebc:	eb01be87 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  628ec0:	ed9d7a0f 	flds	s14, [sp, #60]
  628ec4:	eddd7a0c 	flds	s15, [sp, #48]
  628ec8:	ee777a67 	fsubs	s15, s14, s15
  628ecc:	eddd6a0b 	flds	s13, [sp, #44]
  628ed0:	ed9d6a0e 	flds	s12, [sp, #56]
  628ed4:	e59d3014 	ldr	r3, [sp, #20]
  628ed8:	ed9d7a10 	flds	s14, [sp, #64]
  628edc:	e3730001 	cmn	r3, #1	; 0x1
  628ee0:	ee677aa7 	fmuls	s15, s15, s15
  628ee4:	ee766a66 	fsubs	s13, s12, s13
  628ee8:	ee467aa6 	fmacs	s15, s13, s13
  628eec:	ee477a07 	fmacs	s15, s14, s14
  628ef0:	0a000027 	beq	628f94 <_ZN7Vehicle14getNearestDoorERK9Character+0x258>
  628ef4:	eeb48ae7 	fcmpes	s16, s15
  628ef8:	eef1fa10 	fmstat
  628efc:	ca000024 	bgt	628f94 <_ZN7Vehicle14getNearestDoorERK9Character+0x258>
  628f00:	e59517d4 	ldr	r1, [r5, #2004]
  628f04:	e2844001 	add	r4, r4, #1	; 0x1
  628f08:	e287702c 	add	r7, r7, #44	; 0x2c
  628f0c:	e1540001 	cmp	r4, r1
  628f10:	baffffaf 	blt	628dd4 <_ZN7Vehicle14getNearestDoorERK9Character+0x98>
  628f14:	e59d0014 	ldr	r0, [sp, #20]
  628f18:	e28dd04c 	add	sp, sp, #76	; 0x4c
  628f1c:	ecbd8b02 	vldmia	sp!, {d8}
  628f20:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  628f24:	e3530000 	cmp	r3, #0	; 0x0
  628f28:	1affffae 	bne	628de8 <_ZN7Vehicle14getNearestDoorERK9Character+0xac>
  628f2c:	e59537d0 	ldr	r3, [r5, #2000]
  628f30:	e3530000 	cmp	r3, #0	; 0x0
  628f34:	dafffff2 	ble	628f04 <_ZN7Vehicle14getNearestDoorERK9Character+0x1c8>
  628f38:	e59537dc 	ldr	r3, [r5, #2012]
  628f3c:	e1a02003 	mov	r2, r3
  628f40:	e5930008 	ldr	r0, [r3, #8]
  628f44:	e1540000 	cmp	r4, r0
  628f48:	0affffa8 	beq	628df0 <_ZN7Vehicle14getNearestDoorERK9Character+0xb4>
  628f4c:	e593000c 	ldr	r0, [r3, #12]
  628f50:	e1540000 	cmp	r4, r0
  628f54:	1affffea 	bne	628f04 <_ZN7Vehicle14getNearestDoorERK9Character+0x1c8>
  628f58:	eaffffa4 	b	628df0 <_ZN7Vehicle14getNearestDoorERK9Character+0xb4>
  628f5c:	e59d101c 	ldr	r1, [sp, #28]
  628f60:	e59d2010 	ldr	r2, [sp, #16]
  628f64:	e792c001 	ldr	ip, [r2, r1]
  628f68:	e59c0000 	ldr	r0, [ip]
  628f6c:	e3500000 	cmp	r0, #0	; 0x0
  628f70:	159618d0 	ldrne	r1, [r6, #2256]
  628f74:	0a00000a 	beq	628fa4 <_ZN7Vehicle14getNearestDoorERK9Character+0x268>
  628f78:	e59328d0 	ldr	r2, [r3, #2256]
  628f7c:	ebf98467 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  628f80:	e3500000 	cmp	r0, #0	; 0x0
  628f84:	1affffdd 	bne	628f00 <_ZN7Vehicle14getNearestDoorERK9Character+0x1c4>
  628f88:	e59527dc 	ldr	r2, [r5, #2012]
  628f8c:	e59517d4 	ldr	r1, [r5, #2004]
  628f90:	eaffffa2 	b	628e20 <_ZN7Vehicle14getNearestDoorERK9Character+0xe4>
  628f94:	e59517d4 	ldr	r1, [r5, #2004]
  628f98:	eeb08a67 	fcpys	s16, s15
  628f9c:	e58d4014 	str	r4, [sp, #20]
  628fa0:	eaffffd7 	b	628f04 <_ZN7Vehicle14getNearestDoorERK9Character+0x1c8>
  628fa4:	e3a00001 	mov	r0, #1	; 0x1
  628fa8:	e59d1024 	ldr	r1, [sp, #36]
  628fac:	e3a02036 	mov	r2, #54	; 0x36
  628fb0:	e1a03000 	mov	r3, r0
  628fb4:	e58dc008 	str	ip, [sp, #8]
  628fb8:	ebf58cbb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  628fbc:	e58d000c 	str	r0, [sp, #12]
  628fc0:	ebf98358 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  628fc4:	e59d300c 	ldr	r3, [sp, #12]
  628fc8:	e59dc008 	ldr	ip, [sp, #8]
  628fcc:	e1a00003 	mov	r0, r3
  628fd0:	e58c3000 	str	r3, [ip]
  628fd4:	e58dc008 	str	ip, [sp, #8]
  628fd8:	ebf98355 	bl	489d34 <_ZN15FactionsManager4initEv>
  628fdc:	e59537d0 	ldr	r3, [r5, #2000]
  628fe0:	e59dc008 	ldr	ip, [sp, #8]
  628fe4:	e3530000 	cmp	r3, #0	; 0x0
  628fe8:	e59618d0 	ldr	r1, [r6, #2256]
  628fec:	d1a03004 	movle	r3, r4
  628ff0:	c59537dc 	ldrgt	r3, [r5, #2012]
  628ff4:	e59c0000 	ldr	r0, [ip]
  628ff8:	c5933000 	ldrgt	r3, [r3]
  628ffc:	eaffffdd 	b	628f78 <_ZN7Vehicle14getNearestDoorERK9Character+0x23c>
  629000:	00000000 	.word	0x00000000
  629004:	0085c728 	.word	0x0085c728
  629008:	00002ee4 	.word	0x00002ee4
  62900c:	00701158 	.word	0x00701158

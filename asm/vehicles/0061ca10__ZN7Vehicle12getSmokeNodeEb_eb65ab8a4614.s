/* _ZN7Vehicle12getSmokeNodeEb
 * Vehicle::getSmokeNode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21676
 * Address: 0x0061ca10  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 21676
 * Status: analysis listing
 */

0061ca10 <_ZN7Vehicle12getSmokeNodeEb>:
  61ca10:	e3510000 	cmp	r1, #0	; 0x0
  61ca14:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  61ca18:	e1a05000 	mov	r5, r0
  61ca1c:	e24dd014 	sub	sp, sp, #20	; 0x14
  61ca20:	0a00003a 	beq	61cb10 <_ZN7Vehicle12getSmokeNodeEb+0x100>
  61ca24:	e5904120 	ldr	r4, [r0, #288]
  61ca28:	e3540000 	cmp	r4, #0	; 0x0
  61ca2c:	0a000002 	beq	61ca3c <_ZN7Vehicle12getSmokeNodeEb+0x2c>
  61ca30:	e1a00004 	mov	r0, r4
  61ca34:	e28dd014 	add	sp, sp, #20	; 0x14
  61ca38:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  61ca3c:	e59031ec 	ldr	r3, [r0, #492]
  61ca40:	e3530000 	cmp	r3, #0	; 0x0
  61ca44:	0afffff9 	beq	61ca30 <_ZN7Vehicle12getSmokeNodeEb+0x20>
  61ca48:	ebf72366 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61ca4c:	e3a01001 	mov	r1, #1	; 0x1
  61ca50:	e58d1004 	str	r1, [sp, #4]
  61ca54:	e1a02004 	mov	r2, r4
  61ca58:	e59f10e0 	ldr	r1, [pc, #224]	; 61cb40 <_ZN7Vehicle12getSmokeNodeEb+0x130>
  61ca5c:	e1a03004 	mov	r3, r4
  61ca60:	e58d4000 	str	r4, [sp]
  61ca64:	e79f1001 	ldr	r1, [pc, r1]
  61ca68:	e5911000 	ldr	r1, [r1]
  61ca6c:	ebf72666 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  61ca70:	e3500000 	cmp	r0, #0	; 0x0
  61ca74:	e5850120 	str	r0, [r5, #288]
  61ca78:	0affffec 	beq	61ca30 <_ZN7Vehicle12getSmokeNodeEb+0x20>
  61ca7c:	e1a01004 	mov	r1, r4
  61ca80:	e5903000 	ldr	r3, [r0]
  61ca84:	e1a0e00f 	mov	lr, pc
  61ca88:	e593f054 	ldr	pc, [r3, #84]
  61ca8c:	e5950120 	ldr	r0, [r5, #288]
  61ca90:	eb01eefd 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  61ca94:	e5904000 	ldr	r4, [r0]
  61ca98:	e1540000 	cmp	r4, r0
  61ca9c:	0a00000f 	beq	61cae0 <_ZN7Vehicle12getSmokeNodeEb+0xd0>
  61caa0:	e5943008 	ldr	r3, [r4, #8]
  61caa4:	e3530000 	cmp	r3, #0	; 0x0
  61caa8:	0a00001a 	beq	61cb18 <_ZN7Vehicle12getSmokeNodeEb+0x108>
  61caac:	e1a00003 	mov	r0, r3
  61cab0:	e5933000 	ldr	r3, [r3]
  61cab4:	e1a0e00f 	mov	lr, pc
  61cab8:	e593f044 	ldr	pc, [r3, #68]
  61cabc:	e5903000 	ldr	r3, [r0]
  61cac0:	e3530000 	cmp	r3, #0	; 0x0
  61cac4:	e5853124 	str	r3, [r5, #292]
  61cac8:	0a000004 	beq	61cae0 <_ZN7Vehicle12getSmokeNodeEb+0xd0>
  61cacc:	e1a00003 	mov	r0, r3
  61cad0:	e3a01000 	mov	r1, #0	; 0x0
  61cad4:	e5933000 	ldr	r3, [r3]
  61cad8:	e1a0e00f 	mov	lr, pc
  61cadc:	e593f044 	ldr	pc, [r3, #68]
  61cae0:	e59561ec 	ldr	r6, [r5, #492]
  61cae4:	e28d400c 	add	r4, sp, #12	; 0xc
  61cae8:	e5951120 	ldr	r1, [r5, #288]
  61caec:	e1a00004 	mov	r0, r4
  61caf0:	e5963000 	ldr	r3, [r6]
  61caf4:	e5937070 	ldr	r7, [r3, #112]
  61caf8:	eb004a86 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  61cafc:	e1a00006 	mov	r0, r6
  61cb00:	e1a01004 	mov	r1, r4
  61cb04:	e12fff37 	blx	r7
  61cb08:	e1a00004 	mov	r0, r4
  61cb0c:	ebf7606b 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  61cb10:	e5954120 	ldr	r4, [r5, #288]
  61cb14:	eaffffc5 	b	61ca30 <_ZN7Vehicle12getSmokeNodeEb+0x20>
  61cb18:	e59f0024 	ldr	r0, [pc, #36]	; 61cb44 <_ZN7Vehicle12getSmokeNodeEb+0x134>
  61cb1c:	e3a010a6 	mov	r1, #166	; 0xa6
  61cb20:	e59f2020 	ldr	r2, [pc, #32]	; 61cb48 <_ZN7Vehicle12getSmokeNodeEb+0x138>
  61cb24:	e59f3020 	ldr	r3, [pc, #32]	; 61cb4c <_ZN7Vehicle12getSmokeNodeEb+0x13c>
  61cb28:	e08f0000 	add	r0, pc, r0
  61cb2c:	e08f2002 	add	r2, pc, r2
  61cb30:	e08f3003 	add	r3, pc, r3
  61cb34:	ebf55211 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61cb38:	e5943008 	ldr	r3, [r4, #8]
  61cb3c:	eaffffda 	b	61caac <_ZN7Vehicle12getSmokeNodeEb+0x9c>
  61cb40:	0086b220 	.word	0x0086b220
  61cb44:	0070d26c 	.word	0x0070d26c
  61cb48:	007392fc 	.word	0x007392fc
  61cb4c:	0070d2a0 	.word	0x0070d2a0

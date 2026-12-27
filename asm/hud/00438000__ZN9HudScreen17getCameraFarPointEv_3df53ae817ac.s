/* _ZN9HudScreen17getCameraFarPointEv
 * HudScreen::getCameraFarPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27799
 * Address: 0x00438000  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27799
 * Status: analysis listing
 */

00438000 <_ZN9HudScreen17getCameraFarPointEv>:
  438000:	e59f3108 	ldr	r3, [pc, #264]	; 438110 <_ZN9HudScreen17getCameraFarPointEv+0x110>
  438004:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  438008:	e79f5003 	ldr	r5, [pc, r3]
  43800c:	e24dd034 	sub	sp, sp, #52	; 0x34
  438010:	e1a04000 	mov	r4, r0
  438014:	e28d102c 	add	r1, sp, #44	; 0x2c
  438018:	e5950000 	ldr	r0, [r5]
  43801c:	e28d2028 	add	r2, sp, #40	; 0x28
  438020:	ebfd8390 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  438024:	e59d1028 	ldr	r1, [sp, #40]
  438028:	e5952000 	ldr	r2, [r5]
  43802c:	e3073abc 	movw	r3, #31420	; 0x7abc
  438030:	e3403001 	movt	r3, #1	; 0x1
  438034:	e1a01141 	asr	r1, r1, #2
  438038:	e58d1020 	str	r1, [sp, #32]
  43803c:	e59d102c 	ldr	r1, [sp, #44]
  438040:	e1a010c1 	asr	r1, r1, #1
  438044:	e58d101c 	str	r1, [sp, #28]
  438048:	e7923003 	ldr	r3, [r2, r3]
  43804c:	e5933018 	ldr	r3, [r3, #24]
  438050:	e5936024 	ldr	r6, [r3, #36]
  438054:	e5963000 	ldr	r3, [r6]
  438058:	e5935014 	ldr	r5, [r3, #20]
  43805c:	eb032550 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  438060:	eb032fd4 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  438064:	e3500000 	cmp	r0, #0	; 0x0
  438068:	e58d0024 	str	r0, [sp, #36]
  43806c:	0a000005 	beq	438088 <_ZN9HudScreen17getCameraFarPointEv+0x88>
  438070:	e5903000 	ldr	r3, [r0]
  438074:	e3a01001 	mov	r1, #1	; 0x1
  438078:	e513300c 	ldr	r3, [r3, #-12]
  43807c:	e2833004 	add	r3, r3, #4	; 0x4
  438080:	e0800003 	add	r0, r0, r3
  438084:	ebfd3aed 	bl	386c40 <__aeabi_uwrite8+0x610>
  438088:	e1a01006 	mov	r1, r6
  43808c:	e28d0004 	add	r0, sp, #4	; 0x4
  438090:	e28d201c 	add	r2, sp, #28	; 0x1c
  438094:	e28d3024 	add	r3, sp, #36	; 0x24
  438098:	e12fff35 	blx	r5
  43809c:	e59d5024 	ldr	r5, [sp, #36]
  4380a0:	e3550000 	cmp	r5, #0	; 0x0
  4380a4:	0a000007 	beq	4380c8 <_ZN9HudScreen17getCameraFarPointEv+0xc8>
  4380a8:	e5953000 	ldr	r3, [r5]
  4380ac:	e3a01001 	mov	r1, #1	; 0x1
  4380b0:	e513700c 	ldr	r7, [r3, #-12]
  4380b4:	e0856007 	add	r6, r5, r7
  4380b8:	e2860004 	add	r0, r6, #4	; 0x4
  4380bc:	ebfd3aed 	bl	386c78 <__aeabi_uwrite8+0x648>
  4380c0:	e3500000 	cmp	r0, #0	; 0x0
  4380c4:	0a000008 	beq	4380ec <_ZN9HudScreen17getCameraFarPointEv+0xec>
  4380c8:	eddd7a04 	flds	s15, [sp, #16]
  4380cc:	edc47a00 	fsts	s15, [r4]
  4380d0:	eddd7a05 	flds	s15, [sp, #20]
  4380d4:	edc47a01 	fsts	s15, [r4, #4]
  4380d8:	eddd7a06 	flds	s15, [sp, #24]
  4380dc:	e1a00004 	mov	r0, r4
  4380e0:	edc47a02 	fsts	s15, [r4, #8]
  4380e4:	e28dd034 	add	sp, sp, #52	; 0x34
  4380e8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4380ec:	e1a00006 	mov	r0, r6
  4380f0:	e7953007 	ldr	r3, [r5, r7]
  4380f4:	e1a0e00f 	mov	lr, pc
  4380f8:	e593f008 	ldr	pc, [r3, #8]
  4380fc:	e7953007 	ldr	r3, [r5, r7]
  438100:	e1a00006 	mov	r0, r6
  438104:	e1a0e00f 	mov	lr, pc
  438108:	e593f004 	ldr	pc, [r3, #4]
  43810c:	eaffffed 	b	4380c8 <_ZN9HudScreen17getCameraFarPointEv+0xc8>
  438110:	00a51c7c 	.word	0x00a51c7c

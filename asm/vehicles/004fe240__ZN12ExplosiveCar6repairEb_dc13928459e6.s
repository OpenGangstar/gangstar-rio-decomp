/* _ZN12ExplosiveCar6repairEb
 * ExplosiveCar::repair(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34274
 * Address: 0x004fe240  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34274
 * Status: analysis listing
 */

004fe240 <_ZN12ExplosiveCar6repairEb>:
  4fe240:	e92d4010 	push	{r4, lr}
  4fe244:	e5903100 	ldr	r3, [r0, #256]
  4fe248:	e59020c0 	ldr	r2, [r0, #192]
  4fe24c:	e3a01000 	mov	r1, #0	; 0x0
  4fe250:	e3530000 	cmp	r3, #0	; 0x0
  4fe254:	e1a04000 	mov	r4, r0
  4fe258:	e5c010ec 	strb	r1, [r0, #236]
  4fe25c:	e58020b8 	str	r2, [r0, #184]
  4fe260:	0a000016 	beq	4fe2c0 <_ZN12ExplosiveCar6repairEb+0x80>
  4fe264:	e1a00003 	mov	r0, r3
  4fe268:	e3a01000 	mov	r1, #0	; 0x0
  4fe26c:	e5933000 	ldr	r3, [r3]
  4fe270:	e1a0e00f 	mov	lr, pc
  4fe274:	e593f04c 	ldr	pc, [r3, #76]
  4fe278:	e5943100 	ldr	r3, [r4, #256]
  4fe27c:	e59f105c 	ldr	r1, [pc, #92]	; 4fe2e0 <_ZN12ExplosiveCar6repairEb+0xa0>
  4fe280:	e1a00003 	mov	r0, r3
  4fe284:	e08f1001 	add	r1, pc, r1
  4fe288:	e5933000 	ldr	r3, [r3]
  4fe28c:	e1a0e00f 	mov	lr, pc
  4fe290:	e593f018 	ldr	pc, [r3, #24]
  4fe294:	e5943100 	ldr	r3, [r4, #256]
  4fe298:	edd37a05 	flds	s15, [r3, #20]
  4fe29c:	ed937a04 	flds	s14, [r3, #16]
  4fe2a0:	ee377a27 	fadds	s14, s14, s15
  4fe2a4:	e1a00003 	mov	r0, r3
  4fe2a8:	e5933000 	ldr	r3, [r3]
  4fe2ac:	eef67a00 	fconsts	s15, #96
  4fe2b0:	ee676a27 	fmuls	s13, s14, s15
  4fe2b4:	ee161a90 	fmrs	r1, s13
  4fe2b8:	e1a0e00f 	mov	lr, pc
  4fe2bc:	e593f010 	ldr	pc, [r3, #16]
  4fe2c0:	e594015c 	ldr	r0, [r4, #348]
  4fe2c4:	e3500000 	cmp	r0, #0	; 0x0
  4fe2c8:	0a000001 	beq	4fe2d4 <_ZN12ExplosiveCar6repairEb+0x94>
  4fe2cc:	e3a01000 	mov	r1, #0	; 0x0
  4fe2d0:	ebfdbbbc 	bl	46d1c8 <_ZN16CCarMorphingMesh14setFrontWeightEf>
  4fe2d4:	e3a03000 	mov	r3, #0	; 0x0
  4fe2d8:	e58430b4 	str	r3, [r4, #180]
  4fe2dc:	e8bd8010 	pop	{r4, pc}
  4fe2e0:	00845be8 	.word	0x00845be8

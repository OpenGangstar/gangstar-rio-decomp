/* _ZN11CDrivingHud12showMinisaveEb
 * CDrivingHud::showMinisave(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10050
 * Address: 0x003f29a4  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10050
 * Status: analysis listing
 */

003f29a4 <_ZN11CDrivingHud12showMinisaveEb>:
  3f29a4:	e3510000 	cmp	r1, #0	; 0x0
  3f29a8:	e92d40d0 	push	{r4, r6, r7, lr}
  3f29ac:	e1a04000 	mov	r4, r0
  3f29b0:	0a00000b 	beq	3f29e4 <_ZN11CDrivingHud12showMinisaveEb+0x40>
  3f29b4:	e5903000 	ldr	r3, [r0]
  3f29b8:	e1a0e00f 	mov	lr, pc
  3f29bc:	e593f008 	ldr	pc, [r3, #8]
  3f29c0:	e3500000 	cmp	r0, #0	; 0x0
  3f29c4:	1a000013 	bne	3f2a18 <_ZN11CDrivingHud12showMinisaveEb+0x74>
  3f29c8:	e1c460d8 	ldrd	r6, [r4, #8]
  3f29cc:	e3a00000 	mov	r0, #0	; 0x0
  3f29d0:	e3a01001 	mov	r1, #1	; 0x1
  3f29d4:	e1862000 	orr	r2, r6, r0
  3f29d8:	e1873001 	orr	r3, r7, r1
  3f29dc:	e1c420f8 	strd	r2, [r4, #8]
  3f29e0:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f29e4:	e5903010 	ldr	r3, [r0, #16]
  3f29e8:	e59330a8 	ldr	r3, [r3, #168]
  3f29ec:	e1a00003 	mov	r0, r3
  3f29f0:	e5933000 	ldr	r3, [r3]
  3f29f4:	e1a0e00f 	mov	lr, pc
  3f29f8:	e593f010 	ldr	pc, [r3, #16]
  3f29fc:	e1c460d8 	ldrd	r6, [r4, #8]
  3f2a00:	e3e00000 	mvn	r0, #0	; 0x0
  3f2a04:	e3e01001 	mvn	r1, #1	; 0x1
  3f2a08:	e0062000 	and	r2, r6, r0
  3f2a0c:	e0073001 	and	r3, r7, r1
  3f2a10:	e1c420f8 	strd	r2, [r4, #8]
  3f2a14:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f2a18:	e5943010 	ldr	r3, [r4, #16]
  3f2a1c:	e59330a8 	ldr	r3, [r3, #168]
  3f2a20:	e1a00003 	mov	r0, r3
  3f2a24:	e5933000 	ldr	r3, [r3]
  3f2a28:	e1a0e00f 	mov	lr, pc
  3f2a2c:	e593f014 	ldr	pc, [r3, #20]
  3f2a30:	eaffffe4 	b	3f29c8 <_ZN11CDrivingHud12showMinisaveEb+0x24>

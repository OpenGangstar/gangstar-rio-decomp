/* _ZN11CWalkingHud12showMinisaveEb
 * CWalkingHud::showMinisave(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15923
 * Address: 0x00426878  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15923
 * Status: analysis listing
 */

00426878 <_ZN11CWalkingHud12showMinisaveEb>:
  426878:	e3510000 	cmp	r1, #0	; 0x0
  42687c:	e92d40d0 	push	{r4, r6, r7, lr}
  426880:	e1a04000 	mov	r4, r0
  426884:	0a00000b 	beq	4268b8 <_ZN11CWalkingHud12showMinisaveEb+0x40>
  426888:	e5903000 	ldr	r3, [r0]
  42688c:	e1a0e00f 	mov	lr, pc
  426890:	e593f008 	ldr	pc, [r3, #8]
  426894:	e3500000 	cmp	r0, #0	; 0x0
  426898:	1a000013 	bne	4268ec <_ZN11CWalkingHud12showMinisaveEb+0x74>
  42689c:	e1c460d8 	ldrd	r6, [r4, #8]
  4268a0:	e3a00000 	mov	r0, #0	; 0x0
  4268a4:	e3a01001 	mov	r1, #1	; 0x1
  4268a8:	e1862000 	orr	r2, r6, r0
  4268ac:	e1873001 	orr	r3, r7, r1
  4268b0:	e1c420f8 	strd	r2, [r4, #8]
  4268b4:	e8bd80d0 	pop	{r4, r6, r7, pc}
  4268b8:	e5903010 	ldr	r3, [r0, #16]
  4268bc:	e59330a8 	ldr	r3, [r3, #168]
  4268c0:	e1a00003 	mov	r0, r3
  4268c4:	e5933000 	ldr	r3, [r3]
  4268c8:	e1a0e00f 	mov	lr, pc
  4268cc:	e593f010 	ldr	pc, [r3, #16]
  4268d0:	e1c460d8 	ldrd	r6, [r4, #8]
  4268d4:	e3e00000 	mvn	r0, #0	; 0x0
  4268d8:	e3e01001 	mvn	r1, #1	; 0x1
  4268dc:	e0062000 	and	r2, r6, r0
  4268e0:	e0073001 	and	r3, r7, r1
  4268e4:	e1c420f8 	strd	r2, [r4, #8]
  4268e8:	e8bd80d0 	pop	{r4, r6, r7, pc}
  4268ec:	e5943010 	ldr	r3, [r4, #16]
  4268f0:	e59330a8 	ldr	r3, [r3, #168]
  4268f4:	e1a00003 	mov	r0, r3
  4268f8:	e5933000 	ldr	r3, [r3]
  4268fc:	e1a0e00f 	mov	lr, pc
  426900:	e593f014 	ldr	pc, [r3, #20]
  426904:	eaffffe4 	b	42689c <_ZN11CWalkingHud12showMinisaveEb+0x24>

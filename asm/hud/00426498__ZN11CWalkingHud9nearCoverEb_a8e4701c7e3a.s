/* _ZN11CWalkingHud9nearCoverEb
 * CWalkingHud::nearCover(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17336
 * Address: 0x00426498  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17336
 * Status: analysis listing
 */

00426498 <_ZN11CWalkingHud9nearCoverEb>:
  426498:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  42649c:	e5903000 	ldr	r3, [r0]
  4264a0:	e1a04000 	mov	r4, r0
  4264a4:	e1a05001 	mov	r5, r1
  4264a8:	e1a0e00f 	mov	lr, pc
  4264ac:	e593f008 	ldr	pc, [r3, #8]
  4264b0:	e3500000 	cmp	r0, #0	; 0x0
  4264b4:	0a00000b 	beq	4264e8 <_ZN11CWalkingHud9nearCoverEb+0x50>
  4264b8:	e5943010 	ldr	r3, [r4, #16]
  4264bc:	e3550000 	cmp	r5, #0	; 0x0
  4264c0:	13a010b4 	movne	r1, #180	; 0xb4
  4264c4:	03a010b3 	moveq	r1, #179	; 0xb3
  4264c8:	e5930084 	ldr	r0, [r3, #132]
  4264cc:	eb00584f 	bl	43c610 <_ZN13VirtualButton8setFrameEi>
  4264d0:	e5943010 	ldr	r3, [r4, #16]
  4264d4:	e5933084 	ldr	r3, [r3, #132]
  4264d8:	e1a00003 	mov	r0, r3
  4264dc:	e5933000 	ldr	r3, [r3]
  4264e0:	e1a0e00f 	mov	lr, pc
  4264e4:	e593f014 	ldr	pc, [r3, #20]
  4264e8:	e1c460d8 	ldrd	r6, [r4, #8]
  4264ec:	e3a00c02 	mov	r0, #512	; 0x200
  4264f0:	e3a01000 	mov	r1, #0	; 0x0
  4264f4:	e1862000 	orr	r2, r6, r0
  4264f8:	e1873001 	orr	r3, r7, r1
  4264fc:	e1c420f8 	strd	r2, [r4, #8]
  426500:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

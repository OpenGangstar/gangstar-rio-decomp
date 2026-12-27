/* _ZN10DataStream17ReadUnsignedShortEv
 * DataStream::ReadUnsignedShort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2101
 * Address: 0x0053539c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2101
 * Status: analysis listing
 */

0053539c <_ZN10DataStream17ReadUnsignedShortEv>:
  53539c:	e92d4010 	push	{r4, lr}
  5353a0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5353a4:	e28d1008 	add	r1, sp, #8	; 0x8
  5353a8:	e3a03000 	mov	r3, #0	; 0x0
  5353ac:	e3a02002 	mov	r2, #2	; 0x2
  5353b0:	e1a04000 	mov	r4, r0
  5353b4:	e16130b2 	strh	r3, [r1, #-2]!
  5353b8:	e5903000 	ldr	r3, [r0]
  5353bc:	e1a0e00f 	mov	lr, pc
  5353c0:	e593f00c 	ldr	pc, [r3, #12]
  5353c4:	e5d4300c 	ldrb	r3, [r4, #12]
  5353c8:	e3530000 	cmp	r3, #0	; 0x0
  5353cc:	11dd30b6 	ldrhne	r3, [sp, #6]
  5353d0:	01dd00b6 	ldrheq	r0, [sp, #6]
  5353d4:	11a00403 	lslne	r0, r3, #8
  5353d8:	11800423 	orrne	r0, r0, r3, lsr #8
  5353dc:	16ff0070 	uxthne	r0, r0
  5353e0:	e28dd008 	add	sp, sp, #8	; 0x8
  5353e4:	e8bd8010 	pop	{r4, pc}

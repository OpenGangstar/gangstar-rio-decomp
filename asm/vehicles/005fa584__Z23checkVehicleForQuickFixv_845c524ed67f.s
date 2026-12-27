/* _Z23checkVehicleForQuickFixv
 * checkVehicleForQuickFix()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1425
 * Address: 0x005fa584  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:checkVehicleForQuickFix
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1425
 * Status: analysis listing
 */

005fa584 <_Z23checkVehicleForQuickFixv>:
  5fa584:	e59f303c 	ldr	r3, [pc, #60]	; 5fa5c8 <_Z23checkVehicleForQuickFixv+0x44>
  5fa588:	e92d4010 	push	{r4, lr}
  5fa58c:	e79f3003 	ldr	r3, [pc, r3]
  5fa590:	e5933000 	ldr	r3, [r3]
  5fa594:	e5934b8c 	ldr	r4, [r3, #2956]
  5fa598:	e3540000 	cmp	r4, #0	; 0x0
  5fa59c:	08bd8010 	popeq	{r4, pc}
  5fa5a0:	e5943000 	ldr	r3, [r4]
  5fa5a4:	e1a00004 	mov	r0, r4
  5fa5a8:	e1a0e00f 	mov	lr, pc
  5fa5ac:	e593f094 	ldr	pc, [r3, #148]
  5fa5b0:	e3500009 	cmp	r0, #9	; 0x9
  5fa5b4:	c8bd8010 	popgt	{r4, pc}
  5fa5b8:	e1a00004 	mov	r0, r4
  5fa5bc:	e3a01001 	mov	r1, #1	; 0x1
  5fa5c0:	e8bd4010 	pop	{r4, lr}
  5fa5c4:	ea00bc83 	b	6297d8 <_ZN7Vehicle6repairEb>
  5fa5c8:	0088e660 	.word	0x0088e660

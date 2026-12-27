/* _ZN4Moto25GetSpringLengthUnderWheelEv
 * Moto::GetSpringLengthUnderWheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29496
 * Address: 0x004f170c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 29496
 * Status: analysis listing
 */

004f170c <_ZN4Moto25GetSpringLengthUnderWheelEv>:
  4f170c:	e92d4010 	push	{r4, lr}
  4f1710:	e1a04000 	mov	r4, r0
  4f1714:	ebffffe0 	bl	4f169c <_ZN4Moto19UseTweakerOverridesEv>
  4f1718:	e3500000 	cmp	r0, #0	; 0x0
  4f171c:	1a000001 	bne	4f1728 <_ZN4Moto25GetSpringLengthUnderWheelEv+0x1c>
  4f1720:	e594047c 	ldr	r0, [r4, #1148]
  4f1724:	e8bd8010 	pop	{r4, pc}
  4f1728:	e59f3008 	ldr	r3, [pc, #8]	; 4f1738 <_ZN4Moto25GetSpringLengthUnderWheelEv+0x2c>
  4f172c:	e79f3003 	ldr	r3, [pc, r3]
  4f1730:	e5930000 	ldr	r0, [r3]
  4f1734:	e8bd8010 	pop	{r4, pc}
  4f1738:	009968f0 	.word	0x009968f0

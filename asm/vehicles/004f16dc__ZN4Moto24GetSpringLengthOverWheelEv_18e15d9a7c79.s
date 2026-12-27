/* _ZN4Moto24GetSpringLengthOverWheelEv
 * Moto::GetSpringLengthOverWheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26402
 * Address: 0x004f16dc  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 26402
 * Status: analysis listing
 */

004f16dc <_ZN4Moto24GetSpringLengthOverWheelEv>:
  4f16dc:	e92d4010 	push	{r4, lr}
  4f16e0:	e1a04000 	mov	r4, r0
  4f16e4:	ebffffec 	bl	4f169c <_ZN4Moto19UseTweakerOverridesEv>
  4f16e8:	e3500000 	cmp	r0, #0	; 0x0
  4f16ec:	1a000001 	bne	4f16f8 <_ZN4Moto24GetSpringLengthOverWheelEv+0x1c>
  4f16f0:	e5940478 	ldr	r0, [r4, #1144]
  4f16f4:	e8bd8010 	pop	{r4, pc}
  4f16f8:	e59f3008 	ldr	r3, [pc, #8]	; 4f1708 <_ZN4Moto24GetSpringLengthOverWheelEv+0x2c>
  4f16fc:	e79f3003 	ldr	r3, [pc, r3]
  4f1700:	e5930000 	ldr	r0, [r3]
  4f1704:	e8bd8010 	pop	{r4, pc}
  4f1708:	00996e24 	.word	0x00996e24

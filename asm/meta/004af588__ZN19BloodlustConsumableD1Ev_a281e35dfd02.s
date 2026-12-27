/* _ZN19BloodlustConsumableD1Ev
 * BloodlustConsumable::~BloodlustConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20376
 * Address: 0x004af588  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:BloodlustConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20376
 * Status: analysis listing
 */

004af588 <_ZN19BloodlustConsumableD1Ev>:
  4af588:	e59f3024 	ldr	r3, [pc, #36]	; 4af5b4 <_ZN19BloodlustConsumableD1Ev+0x2c>
  4af58c:	e59f2024 	ldr	r2, [pc, #36]	; 4af5b8 <_ZN19BloodlustConsumableD1Ev+0x30>
  4af590:	e08f3003 	add	r3, pc, r3
  4af594:	e92d4010 	push	{r4, lr}
  4af598:	e7932002 	ldr	r2, [r3, r2]
  4af59c:	e1a04000 	mov	r4, r0
  4af5a0:	e2822008 	add	r2, r2, #8	; 0x8
  4af5a4:	e5802000 	str	r2, [r0]
  4af5a8:	ebff5de9 	bl	486d54 <_ZN14ConsumableItemD2Ev>
  4af5ac:	e1a00004 	mov	r0, r4
  4af5b0:	e8bd8010 	pop	{r4, pc}
  4af5b4:	009d5f14 	.word	0x009d5f14
  4af5b8:	000031e0 	.word	0x000031e0

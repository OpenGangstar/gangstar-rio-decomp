/* _ZN22VoodooScrollConsumableD1Ev
 * VoodooScrollConsumable::~VoodooScrollConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7539
 * Address: 0x004af5f8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:VoodooScrollConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7539
 * Status: analysis listing
 */

004af5f8 <_ZN22VoodooScrollConsumableD1Ev>:
  4af5f8:	e59f3024 	ldr	r3, [pc, #36]	; 4af624 <_ZN22VoodooScrollConsumableD1Ev+0x2c>
  4af5fc:	e59f2024 	ldr	r2, [pc, #36]	; 4af628 <_ZN22VoodooScrollConsumableD1Ev+0x30>
  4af600:	e08f3003 	add	r3, pc, r3
  4af604:	e92d4010 	push	{r4, lr}
  4af608:	e7932002 	ldr	r2, [r3, r2]
  4af60c:	e1a04000 	mov	r4, r0
  4af610:	e2822008 	add	r2, r2, #8	; 0x8
  4af614:	e5802000 	str	r2, [r0]
  4af618:	ebff5dcd 	bl	486d54 <_ZN14ConsumableItemD2Ev>
  4af61c:	e1a00004 	mov	r0, r4
  4af620:	e8bd8010 	pop	{r4, pc}
  4af624:	009d5ea4 	.word	0x009d5ea4
  4af628:	000019d0 	.word	0x000019d0

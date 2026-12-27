/* _ZN16MedkitConsumableD1Ev
 * MedkitConsumable::~MedkitConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15071
 * Address: 0x004af518  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:MedkitConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15071
 * Status: analysis listing
 */

004af518 <_ZN16MedkitConsumableD1Ev>:
  4af518:	e59f3024 	ldr	r3, [pc, #36]	; 4af544 <_ZN16MedkitConsumableD1Ev+0x2c>
  4af51c:	e59f2024 	ldr	r2, [pc, #36]	; 4af548 <_ZN16MedkitConsumableD1Ev+0x30>
  4af520:	e08f3003 	add	r3, pc, r3
  4af524:	e92d4010 	push	{r4, lr}
  4af528:	e7932002 	ldr	r2, [r3, r2]
  4af52c:	e1a04000 	mov	r4, r0
  4af530:	e2822008 	add	r2, r2, #8	; 0x8
  4af534:	e5802000 	str	r2, [r0]
  4af538:	ebff5e05 	bl	486d54 <_ZN14ConsumableItemD2Ev>
  4af53c:	e1a00004 	mov	r0, r4
  4af540:	e8bd8010 	pop	{r4, pc}
  4af544:	009d5f84 	.word	0x009d5f84
  4af548:	00002ad8 	.word	0x00002ad8

/* _ZN16MedkitConsumableD0Ev
 * MedkitConsumable::~MedkitConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18669
 * Address: 0x004af54c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:MedkitConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18669
 * Status: analysis listing
 */

004af54c <_ZN16MedkitConsumableD0Ev>:
  4af54c:	e59f302c 	ldr	r3, [pc, #44]	; 4af580 <_ZN16MedkitConsumableD0Ev+0x34>
  4af550:	e59f202c 	ldr	r2, [pc, #44]	; 4af584 <_ZN16MedkitConsumableD0Ev+0x38>
  4af554:	e08f3003 	add	r3, pc, r3
  4af558:	e92d4010 	push	{r4, lr}
  4af55c:	e7932002 	ldr	r2, [r3, r2]
  4af560:	e1a04000 	mov	r4, r0
  4af564:	e2822008 	add	r2, r2, #8	; 0x8
  4af568:	e5802000 	str	r2, [r0]
  4af56c:	ebff5df8 	bl	486d54 <_ZN14ConsumableItemD2Ev>
  4af570:	e1a00004 	mov	r0, r4
  4af574:	ebfb743a 	bl	38c664 <_ZdlPv>
  4af578:	e1a00004 	mov	r0, r4
  4af57c:	e8bd8010 	pop	{r4, pc}
  4af580:	009d5f50 	.word	0x009d5f50
  4af584:	00002ad8 	.word	0x00002ad8

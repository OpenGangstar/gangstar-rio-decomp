/* _ZN22VoodooScrollConsumableD0Ev
 * VoodooScrollConsumable::~VoodooScrollConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28411
 * Address: 0x004af62c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:VoodooScrollConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28411
 * Status: analysis listing
 */

004af62c <_ZN22VoodooScrollConsumableD0Ev>:
  4af62c:	e59f302c 	ldr	r3, [pc, #44]	; 4af660 <_ZN22VoodooScrollConsumableD0Ev+0x34>
  4af630:	e59f202c 	ldr	r2, [pc, #44]	; 4af664 <_ZN22VoodooScrollConsumableD0Ev+0x38>
  4af634:	e08f3003 	add	r3, pc, r3
  4af638:	e92d4010 	push	{r4, lr}
  4af63c:	e7932002 	ldr	r2, [r3, r2]
  4af640:	e1a04000 	mov	r4, r0
  4af644:	e2822008 	add	r2, r2, #8	; 0x8
  4af648:	e5802000 	str	r2, [r0]
  4af64c:	ebff5dc0 	bl	486d54 <_ZN14ConsumableItemD2Ev>
  4af650:	e1a00004 	mov	r0, r4
  4af654:	ebfb7402 	bl	38c664 <_ZdlPv>
  4af658:	e1a00004 	mov	r0, r4
  4af65c:	e8bd8010 	pop	{r4, pc}
  4af660:	009d5e70 	.word	0x009d5e70
  4af664:	000019d0 	.word	0x000019d0

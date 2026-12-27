/* _ZN19BloodlustConsumableD0Ev
 * BloodlustConsumable::~BloodlustConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13796
 * Address: 0x004af5bc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:BloodlustConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13796
 * Status: analysis listing
 */

004af5bc <_ZN19BloodlustConsumableD0Ev>:
  4af5bc:	e59f302c 	ldr	r3, [pc, #44]	; 4af5f0 <_ZN19BloodlustConsumableD0Ev+0x34>
  4af5c0:	e59f202c 	ldr	r2, [pc, #44]	; 4af5f4 <_ZN19BloodlustConsumableD0Ev+0x38>
  4af5c4:	e08f3003 	add	r3, pc, r3
  4af5c8:	e92d4010 	push	{r4, lr}
  4af5cc:	e7932002 	ldr	r2, [r3, r2]
  4af5d0:	e1a04000 	mov	r4, r0
  4af5d4:	e2822008 	add	r2, r2, #8	; 0x8
  4af5d8:	e5802000 	str	r2, [r0]
  4af5dc:	ebff5ddc 	bl	486d54 <_ZN14ConsumableItemD2Ev>
  4af5e0:	e1a00004 	mov	r0, r4
  4af5e4:	ebfb741e 	bl	38c664 <_ZdlPv>
  4af5e8:	e1a00004 	mov	r0, r4
  4af5ec:	e8bd8010 	pop	{r4, pc}
  4af5f0:	009d5ee0 	.word	0x009d5ee0
  4af5f4:	000031e0 	.word	0x000031e0

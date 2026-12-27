/* _ZN17DefenseConsumableD0Ev
 * DefenseConsumable::~DefenseConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22319
 * Address: 0x004af69c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:DefenseConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22319
 * Status: analysis listing
 */

004af69c <_ZN17DefenseConsumableD0Ev>:
  4af69c:	e59f302c 	ldr	r3, [pc, #44]	; 4af6d0 <_ZN17DefenseConsumableD0Ev+0x34>
  4af6a0:	e59f202c 	ldr	r2, [pc, #44]	; 4af6d4 <_ZN17DefenseConsumableD0Ev+0x38>
  4af6a4:	e08f3003 	add	r3, pc, r3
  4af6a8:	e92d4010 	push	{r4, lr}
  4af6ac:	e7932002 	ldr	r2, [r3, r2]
  4af6b0:	e1a04000 	mov	r4, r0
  4af6b4:	e2822008 	add	r2, r2, #8	; 0x8
  4af6b8:	e5802000 	str	r2, [r0]
  4af6bc:	ebff5da4 	bl	486d54 <_ZN14ConsumableItemD2Ev>
  4af6c0:	e1a00004 	mov	r0, r4
  4af6c4:	ebfb73e6 	bl	38c664 <_ZdlPv>
  4af6c8:	e1a00004 	mov	r0, r4
  4af6cc:	e8bd8010 	pop	{r4, pc}
  4af6d0:	009d5e00 	.word	0x009d5e00
  4af6d4:	00003d40 	.word	0x00003d40

/* _ZN17DefenseConsumableD1Ev
 * DefenseConsumable::~DefenseConsumable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33877
 * Address: 0x004af668  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:DefenseConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33877
 * Status: analysis listing
 */

004af668 <_ZN17DefenseConsumableD1Ev>:
  4af668:	e59f3024 	ldr	r3, [pc, #36]	; 4af694 <_ZN17DefenseConsumableD1Ev+0x2c>
  4af66c:	e59f2024 	ldr	r2, [pc, #36]	; 4af698 <_ZN17DefenseConsumableD1Ev+0x30>
  4af670:	e08f3003 	add	r3, pc, r3
  4af674:	e92d4010 	push	{r4, lr}
  4af678:	e7932002 	ldr	r2, [r3, r2]
  4af67c:	e1a04000 	mov	r4, r0
  4af680:	e2822008 	add	r2, r2, #8	; 0x8
  4af684:	e5802000 	str	r2, [r0]
  4af688:	ebff5db1 	bl	486d54 <_ZN14ConsumableItemD2Ev>
  4af68c:	e1a00004 	mov	r0, r4
  4af690:	e8bd8010 	pop	{r4, pc}
  4af694:	009d5e34 	.word	0x009d5e34
  4af698:	00003d40 	.word	0x00003d40

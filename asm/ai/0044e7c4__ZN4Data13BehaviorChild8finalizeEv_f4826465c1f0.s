/* _ZN4Data13BehaviorChild8finalizeEv
 * Data::BehaviorChild::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 494
 * Address: 0x0044e7c4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::BehaviorChild
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 494
 * Status: analysis listing
 */

0044e7c4 <_ZN4Data13BehaviorChild8finalizeEv>:
  44e7c4:	e92d4010 	push	{r4, lr}
  44e7c8:	e1a04000 	mov	r4, r0
  44e7cc:	e590000c 	ldr	r0, [r0, #12]
  44e7d0:	e3500000 	cmp	r0, #0	; 0x0
  44e7d4:	08bd8010 	popeq	{r4, pc}
  44e7d8:	ebfcf7a3 	bl	38c66c <_ZdaPv>
  44e7dc:	e3a03000 	mov	r3, #0	; 0x0
  44e7e0:	e5843008 	str	r3, [r4, #8]
  44e7e4:	e584300c 	str	r3, [r4, #12]
  44e7e8:	e8bd8010 	pop	{r4, pc}

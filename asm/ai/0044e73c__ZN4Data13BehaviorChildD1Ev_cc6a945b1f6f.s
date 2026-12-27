/* _ZN4Data13BehaviorChildD1Ev
 * Data::BehaviorChild::~BehaviorChild()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9327
 * Address: 0x0044e73c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::BehaviorChild
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9327
 * Status: analysis listing
 */

0044e73c <_ZN4Data13BehaviorChildD1Ev>:
  44e73c:	e59f3030 	ldr	r3, [pc, #48]	; 44e774 <_ZN4Data13BehaviorChildD1Ev+0x38>
  44e740:	e59f2030 	ldr	r2, [pc, #48]	; 44e778 <_ZN4Data13BehaviorChildD1Ev+0x3c>
  44e744:	e92d4010 	push	{r4, lr}
  44e748:	e08f3003 	add	r3, pc, r3
  44e74c:	e1a04000 	mov	r4, r0
  44e750:	e590000c 	ldr	r0, [r0, #12]
  44e754:	e7932002 	ldr	r2, [r3, r2]
  44e758:	e3500000 	cmp	r0, #0	; 0x0
  44e75c:	e2822008 	add	r2, r2, #8	; 0x8
  44e760:	e5842000 	str	r2, [r4]
  44e764:	0a000000 	beq	44e76c <_ZN4Data13BehaviorChildD1Ev+0x30>
  44e768:	ebfcf7bf 	bl	38c66c <_ZdaPv>
  44e76c:	e1a00004 	mov	r0, r4
  44e770:	e8bd8010 	pop	{r4, pc}
  44e774:	00a36d5c 	.word	0x00a36d5c
  44e778:	0000185c 	.word	0x0000185c

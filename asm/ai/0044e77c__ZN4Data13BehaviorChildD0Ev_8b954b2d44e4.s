/* _ZN4Data13BehaviorChildD0Ev
 * Data::BehaviorChild::~BehaviorChild()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32193
 * Address: 0x0044e77c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::BehaviorChild
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32193
 * Status: analysis listing
 */

0044e77c <_ZN4Data13BehaviorChildD0Ev>:
  44e77c:	e59f3038 	ldr	r3, [pc, #56]	; 44e7bc <_ZN4Data13BehaviorChildD0Ev+0x40>
  44e780:	e59f2038 	ldr	r2, [pc, #56]	; 44e7c0 <_ZN4Data13BehaviorChildD0Ev+0x44>
  44e784:	e92d4010 	push	{r4, lr}
  44e788:	e08f3003 	add	r3, pc, r3
  44e78c:	e1a04000 	mov	r4, r0
  44e790:	e590000c 	ldr	r0, [r0, #12]
  44e794:	e7932002 	ldr	r2, [r3, r2]
  44e798:	e3500000 	cmp	r0, #0	; 0x0
  44e79c:	e2822008 	add	r2, r2, #8	; 0x8
  44e7a0:	e5842000 	str	r2, [r4]
  44e7a4:	0a000000 	beq	44e7ac <_ZN4Data13BehaviorChildD0Ev+0x30>
  44e7a8:	ebfcf7af 	bl	38c66c <_ZdaPv>
  44e7ac:	e1a00004 	mov	r0, r4
  44e7b0:	ebfcf7ab 	bl	38c664 <_ZdlPv>
  44e7b4:	e1a00004 	mov	r0, r4
  44e7b8:	e8bd8010 	pop	{r4, pc}
  44e7bc:	00a36d1c 	.word	0x00a36d1c
  44e7c0:	0000185c 	.word	0x0000185c

/* _ZN12AnimatorTreeD1Ev
 * AnimatorTree::~AnimatorTree()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16341
 * Address: 0x004ca374  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 16341
 * Status: analysis listing
 */

004ca374 <_ZN12AnimatorTreeD1Ev>:
  4ca374:	e59f203c 	ldr	r2, [pc, #60]	; 4ca3b8 <_ZN12AnimatorTreeD1Ev+0x44>
  4ca378:	e59f103c 	ldr	r1, [pc, #60]	; 4ca3bc <_ZN12AnimatorTreeD1Ev+0x48>
  4ca37c:	e92d4010 	push	{r4, lr}
  4ca380:	e08f2002 	add	r2, pc, r2
  4ca384:	e5903004 	ldr	r3, [r0, #4]
  4ca388:	e1a04000 	mov	r4, r0
  4ca38c:	e7921001 	ldr	r1, [r2, r1]
  4ca390:	e3530000 	cmp	r3, #0	; 0x0
  4ca394:	e2811008 	add	r1, r1, #8	; 0x8
  4ca398:	e5801000 	str	r1, [r0]
  4ca39c:	0a000003 	beq	4ca3b0 <_ZN12AnimatorTreeD1Ev+0x3c>
  4ca3a0:	e1a00003 	mov	r0, r3
  4ca3a4:	e5933000 	ldr	r3, [r3]
  4ca3a8:	e1a0e00f 	mov	lr, pc
  4ca3ac:	e593f004 	ldr	pc, [r3, #4]
  4ca3b0:	e1a00004 	mov	r0, r4
  4ca3b4:	e8bd8010 	pop	{r4, pc}
  4ca3b8:	009bb124 	.word	0x009bb124
  4ca3bc:	00003d2c 	.word	0x00003d2c

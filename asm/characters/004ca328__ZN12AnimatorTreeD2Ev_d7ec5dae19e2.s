/* _ZN12AnimatorTreeD2Ev
 * AnimatorTree::~AnimatorTree()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3921
 * Address: 0x004ca328  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 3921
 * Status: analysis listing
 */

004ca328 <_ZN12AnimatorTreeD2Ev>:
  4ca328:	e59f203c 	ldr	r2, [pc, #60]	; 4ca36c <_ZN12AnimatorTreeD2Ev+0x44>
  4ca32c:	e59f103c 	ldr	r1, [pc, #60]	; 4ca370 <_ZN12AnimatorTreeD2Ev+0x48>
  4ca330:	e92d4010 	push	{r4, lr}
  4ca334:	e08f2002 	add	r2, pc, r2
  4ca338:	e5903004 	ldr	r3, [r0, #4]
  4ca33c:	e1a04000 	mov	r4, r0
  4ca340:	e7921001 	ldr	r1, [r2, r1]
  4ca344:	e3530000 	cmp	r3, #0	; 0x0
  4ca348:	e2811008 	add	r1, r1, #8	; 0x8
  4ca34c:	e5801000 	str	r1, [r0]
  4ca350:	0a000003 	beq	4ca364 <_ZN12AnimatorTreeD2Ev+0x3c>
  4ca354:	e1a00003 	mov	r0, r3
  4ca358:	e5933000 	ldr	r3, [r3]
  4ca35c:	e1a0e00f 	mov	lr, pc
  4ca360:	e593f004 	ldr	pc, [r3, #4]
  4ca364:	e1a00004 	mov	r0, r4
  4ca368:	e8bd8010 	pop	{r4, pc}
  4ca36c:	009bb170 	.word	0x009bb170
  4ca370:	00003d2c 	.word	0x00003d2c

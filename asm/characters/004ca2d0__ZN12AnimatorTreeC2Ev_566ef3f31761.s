/* _ZN12AnimatorTreeC2Ev
 * AnimatorTree::AnimatorTree()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17108
 * Address: 0x004ca2d0  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 17108
 * Status: analysis listing
 */

004ca2d0 <_ZN12AnimatorTreeC2Ev>:
  4ca2d0:	e59f301c 	ldr	r3, [pc, #28]	; 4ca2f4 <_ZN12AnimatorTreeC2Ev+0x24>
  4ca2d4:	e3a0c000 	mov	ip, #0	; 0x0
  4ca2d8:	e59f2018 	ldr	r2, [pc, #24]	; 4ca2f8 <_ZN12AnimatorTreeC2Ev+0x28>
  4ca2dc:	e08f3003 	add	r3, pc, r3
  4ca2e0:	e580c004 	str	ip, [r0, #4]
  4ca2e4:	e7932002 	ldr	r2, [r3, r2]
  4ca2e8:	e2822008 	add	r2, r2, #8	; 0x8
  4ca2ec:	e5802000 	str	r2, [r0]
  4ca2f0:	e12fff1e 	bx	lr
  4ca2f4:	009bb1c8 	.word	0x009bb1c8
  4ca2f8:	00003d2c 	.word	0x00003d2c

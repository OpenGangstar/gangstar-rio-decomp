/* _ZN12AnimatorTreeC1Ev
 * AnimatorTree::AnimatorTree()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35378
 * Address: 0x004ca2fc  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 35378
 * Status: analysis listing
 */

004ca2fc <_ZN12AnimatorTreeC1Ev>:
  4ca2fc:	e59f301c 	ldr	r3, [pc, #28]	; 4ca320 <_ZN12AnimatorTreeC1Ev+0x24>
  4ca300:	e3a0c000 	mov	ip, #0	; 0x0
  4ca304:	e59f2018 	ldr	r2, [pc, #24]	; 4ca324 <_ZN12AnimatorTreeC1Ev+0x28>
  4ca308:	e08f3003 	add	r3, pc, r3
  4ca30c:	e580c004 	str	ip, [r0, #4]
  4ca310:	e7932002 	ldr	r2, [r3, r2]
  4ca314:	e2822008 	add	r2, r2, #8	; 0x8
  4ca318:	e5802000 	str	r2, [r0]
  4ca31c:	e12fff1e 	bx	lr
  4ca320:	009bb19c 	.word	0x009bb19c
  4ca324:	00003d2c 	.word	0x00003d2c

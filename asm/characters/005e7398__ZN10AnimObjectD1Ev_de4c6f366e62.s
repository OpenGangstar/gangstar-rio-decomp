/* _ZN10AnimObjectD1Ev
 * AnimObject::~AnimObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8061
 * Address: 0x005e7398  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8061
 * Status: analysis listing
 */

005e7398 <_ZN10AnimObjectD1Ev>:
  5e7398:	e59f3024 	ldr	r3, [pc, #36]	; 5e73c4 <_ZN10AnimObjectD1Ev+0x2c>
  5e739c:	e59f2024 	ldr	r2, [pc, #36]	; 5e73c8 <_ZN10AnimObjectD1Ev+0x30>
  5e73a0:	e08f3003 	add	r3, pc, r3
  5e73a4:	e92d4010 	push	{r4, lr}
  5e73a8:	e7932002 	ldr	r2, [r3, r2]
  5e73ac:	e1a04000 	mov	r4, r0
  5e73b0:	e2822008 	add	r2, r2, #8	; 0x8
  5e73b4:	e5802000 	str	r2, [r0]
  5e73b8:	ebffffd7 	bl	5e731c <_ZN10AnimObject6UnloadEv>
  5e73bc:	e1a00004 	mov	r0, r4
  5e73c0:	e8bd8010 	pop	{r4, pc}
  5e73c4:	0089e104 	.word	0x0089e104
  5e73c8:	00004624 	.word	0x00004624

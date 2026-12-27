/* _ZN10AnimObjectD2Ev
 * AnimObject::~AnimObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5610
 * Address: 0x005e7364  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5610
 * Status: analysis listing
 */

005e7364 <_ZN10AnimObjectD2Ev>:
  5e7364:	e59f3024 	ldr	r3, [pc, #36]	; 5e7390 <_ZN10AnimObjectD2Ev+0x2c>
  5e7368:	e59f2024 	ldr	r2, [pc, #36]	; 5e7394 <_ZN10AnimObjectD2Ev+0x30>
  5e736c:	e08f3003 	add	r3, pc, r3
  5e7370:	e92d4010 	push	{r4, lr}
  5e7374:	e7932002 	ldr	r2, [r3, r2]
  5e7378:	e1a04000 	mov	r4, r0
  5e737c:	e2822008 	add	r2, r2, #8	; 0x8
  5e7380:	e5802000 	str	r2, [r0]
  5e7384:	ebffffe4 	bl	5e731c <_ZN10AnimObject6UnloadEv>
  5e7388:	e1a00004 	mov	r0, r4
  5e738c:	e8bd8010 	pop	{r4, pc}
  5e7390:	0089e138 	.word	0x0089e138
  5e7394:	00004624 	.word	0x00004624

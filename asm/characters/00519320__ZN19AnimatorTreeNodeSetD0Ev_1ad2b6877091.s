/* _ZN19AnimatorTreeNodeSetD0Ev
 * AnimatorTreeNodeSet::~AnimatorTreeNodeSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24170
 * Address: 0x00519320  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24170
 * Status: analysis listing
 */

00519320 <_ZN19AnimatorTreeNodeSetD0Ev>:
  519320:	e59f3044 	ldr	r3, [pc, #68]	; 51936c <_ZN19AnimatorTreeNodeSetD0Ev+0x4c>
  519324:	e59f2044 	ldr	r2, [pc, #68]	; 519370 <_ZN19AnimatorTreeNodeSetD0Ev+0x50>
  519328:	e92d4010 	push	{r4, lr}
  51932c:	e08f3003 	add	r3, pc, r3
  519330:	e5901004 	ldr	r1, [r0, #4]
  519334:	e1a04000 	mov	r4, r0
  519338:	e7932002 	ldr	r2, [r3, r2]
  51933c:	e3510000 	cmp	r1, #0	; 0x0
  519340:	e2822008 	add	r2, r2, #8	; 0x8
  519344:	e5802000 	str	r2, [r0]
  519348:	0a000003 	beq	51935c <_ZN19AnimatorTreeNodeSetD0Ev+0x3c>
  51934c:	e5913000 	ldr	r3, [r1]
  519350:	e513000c 	ldr	r0, [r3, #-12]
  519354:	e0810000 	add	r0, r1, r0
  519358:	ebf9c09f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51935c:	e1a00004 	mov	r0, r4
  519360:	ebf9ccbf 	bl	38c664 <_ZdlPv>
  519364:	e1a00004 	mov	r0, r4
  519368:	e8bd8010 	pop	{r4, pc}
  51936c:	0096c178 	.word	0x0096c178
  519370:	00002934 	.word	0x00002934

/* _ZN19AnimatorTreeNodeSetD1Ev
 * AnimatorTreeNodeSet::~AnimatorTreeNodeSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35918
 * Address: 0x005192d4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35918
 * Status: analysis listing
 */

005192d4 <_ZN19AnimatorTreeNodeSetD1Ev>:
  5192d4:	e59f303c 	ldr	r3, [pc, #60]	; 519318 <_ZN19AnimatorTreeNodeSetD1Ev+0x44>
  5192d8:	e59f203c 	ldr	r2, [pc, #60]	; 51931c <_ZN19AnimatorTreeNodeSetD1Ev+0x48>
  5192dc:	e92d4010 	push	{r4, lr}
  5192e0:	e08f3003 	add	r3, pc, r3
  5192e4:	e5901004 	ldr	r1, [r0, #4]
  5192e8:	e1a04000 	mov	r4, r0
  5192ec:	e7932002 	ldr	r2, [r3, r2]
  5192f0:	e3510000 	cmp	r1, #0	; 0x0
  5192f4:	e2822008 	add	r2, r2, #8	; 0x8
  5192f8:	e5802000 	str	r2, [r0]
  5192fc:	0a000003 	beq	519310 <_ZN19AnimatorTreeNodeSetD1Ev+0x3c>
  519300:	e5913000 	ldr	r3, [r1]
  519304:	e513000c 	ldr	r0, [r3, #-12]
  519308:	e0810000 	add	r0, r1, r0
  51930c:	ebf9c0b2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  519310:	e1a00004 	mov	r0, r4
  519314:	e8bd8010 	pop	{r4, pc}
  519318:	0096c1c4 	.word	0x0096c1c4
  51931c:	00002934 	.word	0x00002934

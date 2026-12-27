/* _ZN24AnimatorTreeNodeSnapShotD1Ev
 * AnimatorTreeNodeSnapShot::~AnimatorTreeNodeSnapShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24840
 * Address: 0x00514694  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSnapShot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24840
 * Status: analysis listing
 */

00514694 <_ZN24AnimatorTreeNodeSnapShotD1Ev>:
  514694:	e59f303c 	ldr	r3, [pc, #60]	; 5146d8 <_ZN24AnimatorTreeNodeSnapShotD1Ev+0x44>
  514698:	e59f203c 	ldr	r2, [pc, #60]	; 5146dc <_ZN24AnimatorTreeNodeSnapShotD1Ev+0x48>
  51469c:	e92d4010 	push	{r4, lr}
  5146a0:	e08f3003 	add	r3, pc, r3
  5146a4:	e5901004 	ldr	r1, [r0, #4]
  5146a8:	e1a04000 	mov	r4, r0
  5146ac:	e7932002 	ldr	r2, [r3, r2]
  5146b0:	e3510000 	cmp	r1, #0	; 0x0
  5146b4:	e2822008 	add	r2, r2, #8	; 0x8
  5146b8:	e5802000 	str	r2, [r0]
  5146bc:	0a000003 	beq	5146d0 <_ZN24AnimatorTreeNodeSnapShotD1Ev+0x3c>
  5146c0:	e5913000 	ldr	r3, [r1]
  5146c4:	e513000c 	ldr	r0, [r3, #-12]
  5146c8:	e0810000 	add	r0, r1, r0
  5146cc:	ebf9d3c2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5146d0:	e1a00004 	mov	r0, r4
  5146d4:	e8bd8010 	pop	{r4, pc}
  5146d8:	00970e04 	.word	0x00970e04
  5146dc:	000042a8 	.word	0x000042a8

/* _ZN24AnimatorTreeNodeSnapShotD0Ev
 * AnimatorTreeNodeSnapShot::~AnimatorTreeNodeSnapShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22162
 * Address: 0x005146e0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSnapShot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22162
 * Status: analysis listing
 */

005146e0 <_ZN24AnimatorTreeNodeSnapShotD0Ev>:
  5146e0:	e59f3044 	ldr	r3, [pc, #68]	; 51472c <_ZN24AnimatorTreeNodeSnapShotD0Ev+0x4c>
  5146e4:	e59f2044 	ldr	r2, [pc, #68]	; 514730 <_ZN24AnimatorTreeNodeSnapShotD0Ev+0x50>
  5146e8:	e92d4010 	push	{r4, lr}
  5146ec:	e08f3003 	add	r3, pc, r3
  5146f0:	e5901004 	ldr	r1, [r0, #4]
  5146f4:	e1a04000 	mov	r4, r0
  5146f8:	e7932002 	ldr	r2, [r3, r2]
  5146fc:	e3510000 	cmp	r1, #0	; 0x0
  514700:	e2822008 	add	r2, r2, #8	; 0x8
  514704:	e5802000 	str	r2, [r0]
  514708:	0a000003 	beq	51471c <_ZN24AnimatorTreeNodeSnapShotD0Ev+0x3c>
  51470c:	e5913000 	ldr	r3, [r1]
  514710:	e513000c 	ldr	r0, [r3, #-12]
  514714:	e0810000 	add	r0, r1, r0
  514718:	ebf9d3af 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51471c:	e1a00004 	mov	r0, r4
  514720:	ebf9dfcf 	bl	38c664 <_ZdlPv>
  514724:	e1a00004 	mov	r0, r4
  514728:	e8bd8010 	pop	{r4, pc}
  51472c:	00970db8 	.word	0x00970db8
  514730:	000042a8 	.word	0x000042a8

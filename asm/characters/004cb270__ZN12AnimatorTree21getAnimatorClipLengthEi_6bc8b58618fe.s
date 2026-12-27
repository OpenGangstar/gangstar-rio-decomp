/* _ZN12AnimatorTree21getAnimatorClipLengthEi
 * AnimatorTree::getAnimatorClipLength(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20195
 * Address: 0x004cb270  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 20195
 * Status: analysis listing
 */

004cb270 <_ZN12AnimatorTree21getAnimatorClipLengthEi>:
  4cb270:	e92d4010 	push	{r4, lr}
  4cb274:	ebffff32 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cb278:	e5903000 	ldr	r3, [r0]
  4cb27c:	e1a0e00f 	mov	lr, pc
  4cb280:	e593f044 	ldr	pc, [r3, #68]
  4cb284:	e5903000 	ldr	r3, [r0]
  4cb288:	e1a04000 	mov	r4, r0
  4cb28c:	e3530000 	cmp	r3, #0	; 0x0
  4cb290:	0a000007 	beq	4cb2b4 <_ZN12AnimatorTree21getAnimatorClipLengthEi+0x44>
  4cb294:	e1a00003 	mov	r0, r3
  4cb298:	e5933000 	ldr	r3, [r3]
  4cb29c:	e1a0e00f 	mov	lr, pc
  4cb2a0:	e593f038 	ldr	pc, [r3, #56]
  4cb2a4:	ee070a90 	fmsr	s15, r0
  4cb2a8:	eefd7ae7 	ftosizs	s15, s15
  4cb2ac:	ee170a90 	fmrs	r0, s15
  4cb2b0:	e8bd8010 	pop	{r4, pc}
  4cb2b4:	e59f0020 	ldr	r0, [pc, #32]	; 4cb2dc <_ZN12AnimatorTree21getAnimatorClipLengthEi+0x6c>
  4cb2b8:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb2bc:	e59f201c 	ldr	r2, [pc, #28]	; 4cb2e0 <_ZN12AnimatorTree21getAnimatorClipLengthEi+0x70>
  4cb2c0:	e59f301c 	ldr	r3, [pc, #28]	; 4cb2e4 <_ZN12AnimatorTree21getAnimatorClipLengthEi+0x74>
  4cb2c4:	e08f0000 	add	r0, pc, r0
  4cb2c8:	e08f2002 	add	r2, pc, r2
  4cb2cc:	e08f3003 	add	r3, pc, r3
  4cb2d0:	ebfa982a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb2d4:	e5943000 	ldr	r3, [r4]
  4cb2d8:	eaffffed 	b	4cb294 <_ZN12AnimatorTree21getAnimatorClipLengthEi+0x24>
  4cb2dc:	0085ead0 	.word	0x0085ead0
  4cb2e0:	00879b20 	.word	0x00879b20
  4cb2e4:	0085eb04 	.word	0x0085eb04

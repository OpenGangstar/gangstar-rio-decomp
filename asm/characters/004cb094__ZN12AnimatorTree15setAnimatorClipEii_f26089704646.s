/* _ZN12AnimatorTree15setAnimatorClipEii
 * AnimatorTree::setAnimatorClip(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33272
 * Address: 0x004cb094  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 33272
 * Status: analysis listing
 */

004cb094 <_ZN12AnimatorTree15setAnimatorClipEii>:
  4cb094:	e92d4070 	push	{r4, r5, r6, lr}
  4cb098:	e1a05002 	mov	r5, r2
  4cb09c:	ebffffa8 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cb0a0:	e5903000 	ldr	r3, [r0]
  4cb0a4:	e1a0e00f 	mov	lr, pc
  4cb0a8:	e593f044 	ldr	pc, [r3, #68]
  4cb0ac:	e5903000 	ldr	r3, [r0]
  4cb0b0:	e1a04000 	mov	r4, r0
  4cb0b4:	e3530000 	cmp	r3, #0	; 0x0
  4cb0b8:	0a000005 	beq	4cb0d4 <_ZN12AnimatorTree15setAnimatorClipEii+0x40>
  4cb0bc:	e1a00003 	mov	r0, r3
  4cb0c0:	e1a01005 	mov	r1, r5
  4cb0c4:	e5933000 	ldr	r3, [r3]
  4cb0c8:	e1a0e00f 	mov	lr, pc
  4cb0cc:	e593f014 	ldr	pc, [r3, #20]
  4cb0d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cb0d4:	e59f0020 	ldr	r0, [pc, #32]	; 4cb0fc <_ZN12AnimatorTree15setAnimatorClipEii+0x68>
  4cb0d8:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb0dc:	e59f201c 	ldr	r2, [pc, #28]	; 4cb100 <_ZN12AnimatorTree15setAnimatorClipEii+0x6c>
  4cb0e0:	e59f301c 	ldr	r3, [pc, #28]	; 4cb104 <_ZN12AnimatorTree15setAnimatorClipEii+0x70>
  4cb0e4:	e08f0000 	add	r0, pc, r0
  4cb0e8:	e08f2002 	add	r2, pc, r2
  4cb0ec:	e08f3003 	add	r3, pc, r3
  4cb0f0:	ebfa98a2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb0f4:	e5943000 	ldr	r3, [r4]
  4cb0f8:	eaffffef 	b	4cb0bc <_ZN12AnimatorTree15setAnimatorClipEii+0x28>
  4cb0fc:	0085ecb0 	.word	0x0085ecb0
  4cb100:	00879d00 	.word	0x00879d00
  4cb104:	0085ece4 	.word	0x0085ece4

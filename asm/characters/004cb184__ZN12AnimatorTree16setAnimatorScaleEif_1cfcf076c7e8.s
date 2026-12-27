/* _ZN12AnimatorTree16setAnimatorScaleEif
 * AnimatorTree::setAnimatorScale(int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10066
 * Address: 0x004cb184  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 10066
 * Status: analysis listing
 */

004cb184 <_ZN12AnimatorTree16setAnimatorScaleEif>:
  4cb184:	e92d4070 	push	{r4, r5, r6, lr}
  4cb188:	e1a05002 	mov	r5, r2
  4cb18c:	ebffff6c 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cb190:	e5903000 	ldr	r3, [r0]
  4cb194:	e1a0e00f 	mov	lr, pc
  4cb198:	e593f044 	ldr	pc, [r3, #68]
  4cb19c:	e5903000 	ldr	r3, [r0]
  4cb1a0:	e1a04000 	mov	r4, r0
  4cb1a4:	e3530000 	cmp	r3, #0	; 0x0
  4cb1a8:	0a000005 	beq	4cb1c4 <_ZN12AnimatorTree16setAnimatorScaleEif+0x40>
  4cb1ac:	e1a00003 	mov	r0, r3
  4cb1b0:	e1a01005 	mov	r1, r5
  4cb1b4:	e5933000 	ldr	r3, [r3]
  4cb1b8:	e1a0e00f 	mov	lr, pc
  4cb1bc:	e593f04c 	ldr	pc, [r3, #76]
  4cb1c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cb1c4:	e59f0020 	ldr	r0, [pc, #32]	; 4cb1ec <_ZN12AnimatorTree16setAnimatorScaleEif+0x68>
  4cb1c8:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb1cc:	e59f201c 	ldr	r2, [pc, #28]	; 4cb1f0 <_ZN12AnimatorTree16setAnimatorScaleEif+0x6c>
  4cb1d0:	e59f301c 	ldr	r3, [pc, #28]	; 4cb1f4 <_ZN12AnimatorTree16setAnimatorScaleEif+0x70>
  4cb1d4:	e08f0000 	add	r0, pc, r0
  4cb1d8:	e08f2002 	add	r2, pc, r2
  4cb1dc:	e08f3003 	add	r3, pc, r3
  4cb1e0:	ebfa9866 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb1e4:	e5943000 	ldr	r3, [r4]
  4cb1e8:	eaffffef 	b	4cb1ac <_ZN12AnimatorTree16setAnimatorScaleEif+0x28>
  4cb1ec:	0085ebc0 	.word	0x0085ebc0
  4cb1f0:	00879c10 	.word	0x00879c10
  4cb1f4:	0085ebf4 	.word	0x0085ebf4

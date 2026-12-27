/* _ZNK12AnimatorTree15getAnimatorClipEi
 * AnimatorTree::getAnimatorClip(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13294
 * Address: 0x004cb018  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 13294
 * Status: analysis listing
 */

004cb018 <_ZNK12AnimatorTree15getAnimatorClipEi>:
  4cb018:	e92d4010 	push	{r4, lr}
  4cb01c:	ebffffc8 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cb020:	e5903000 	ldr	r3, [r0]
  4cb024:	e1a0e00f 	mov	lr, pc
  4cb028:	e593f044 	ldr	pc, [r3, #68]
  4cb02c:	e5903000 	ldr	r3, [r0]
  4cb030:	e1a04000 	mov	r4, r0
  4cb034:	e3530000 	cmp	r3, #0	; 0x0
  4cb038:	0a000004 	beq	4cb050 <_ZNK12AnimatorTree15getAnimatorClipEi+0x38>
  4cb03c:	e1a00003 	mov	r0, r3
  4cb040:	e5933000 	ldr	r3, [r3]
  4cb044:	e1a0e00f 	mov	lr, pc
  4cb048:	e593f03c 	ldr	pc, [r3, #60]
  4cb04c:	e8bd8010 	pop	{r4, pc}
  4cb050:	e59f0030 	ldr	r0, [pc, #48]	; 4cb088 <_ZNK12AnimatorTree15getAnimatorClipEi+0x70>
  4cb054:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb058:	e59f202c 	ldr	r2, [pc, #44]	; 4cb08c <_ZNK12AnimatorTree15getAnimatorClipEi+0x74>
  4cb05c:	e59f302c 	ldr	r3, [pc, #44]	; 4cb090 <_ZNK12AnimatorTree15getAnimatorClipEi+0x78>
  4cb060:	e08f0000 	add	r0, pc, r0
  4cb064:	e08f2002 	add	r2, pc, r2
  4cb068:	e08f3003 	add	r3, pc, r3
  4cb06c:	ebfa98c3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb070:	e5943000 	ldr	r3, [r4]
  4cb074:	e1a00003 	mov	r0, r3
  4cb078:	e5933000 	ldr	r3, [r3]
  4cb07c:	e1a0e00f 	mov	lr, pc
  4cb080:	e593f03c 	ldr	pc, [r3, #60]
  4cb084:	e8bd8010 	pop	{r4, pc}
  4cb088:	0085ed34 	.word	0x0085ed34
  4cb08c:	00879d84 	.word	0x00879d84
  4cb090:	0085ed68 	.word	0x0085ed68

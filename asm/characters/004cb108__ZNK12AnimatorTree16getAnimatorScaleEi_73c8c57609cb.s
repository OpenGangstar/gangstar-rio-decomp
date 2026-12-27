/* _ZNK12AnimatorTree16getAnimatorScaleEi
 * AnimatorTree::getAnimatorScale(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3598
 * Address: 0x004cb108  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 3598
 * Status: analysis listing
 */

004cb108 <_ZNK12AnimatorTree16getAnimatorScaleEi>:
  4cb108:	e92d4010 	push	{r4, lr}
  4cb10c:	ebffff8c 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cb110:	e5903000 	ldr	r3, [r0]
  4cb114:	e1a0e00f 	mov	lr, pc
  4cb118:	e593f044 	ldr	pc, [r3, #68]
  4cb11c:	e5903000 	ldr	r3, [r0]
  4cb120:	e1a04000 	mov	r4, r0
  4cb124:	e3530000 	cmp	r3, #0	; 0x0
  4cb128:	0a000004 	beq	4cb140 <_ZNK12AnimatorTree16getAnimatorScaleEi+0x38>
  4cb12c:	e1a00003 	mov	r0, r3
  4cb130:	e5933000 	ldr	r3, [r3]
  4cb134:	e1a0e00f 	mov	lr, pc
  4cb138:	e593f050 	ldr	pc, [r3, #80]
  4cb13c:	e8bd8010 	pop	{r4, pc}
  4cb140:	e59f0030 	ldr	r0, [pc, #48]	; 4cb178 <_ZNK12AnimatorTree16getAnimatorScaleEi+0x70>
  4cb144:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb148:	e59f202c 	ldr	r2, [pc, #44]	; 4cb17c <_ZNK12AnimatorTree16getAnimatorScaleEi+0x74>
  4cb14c:	e59f302c 	ldr	r3, [pc, #44]	; 4cb180 <_ZNK12AnimatorTree16getAnimatorScaleEi+0x78>
  4cb150:	e08f0000 	add	r0, pc, r0
  4cb154:	e08f2002 	add	r2, pc, r2
  4cb158:	e08f3003 	add	r3, pc, r3
  4cb15c:	ebfa9887 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb160:	e5943000 	ldr	r3, [r4]
  4cb164:	e1a00003 	mov	r0, r3
  4cb168:	e5933000 	ldr	r3, [r3]
  4cb16c:	e1a0e00f 	mov	lr, pc
  4cb170:	e593f050 	ldr	pc, [r3, #80]
  4cb174:	e8bd8010 	pop	{r4, pc}
  4cb178:	0085ec44 	.word	0x0085ec44
  4cb17c:	00879c94 	.word	0x00879c94
  4cb180:	0085ec78 	.word	0x0085ec78

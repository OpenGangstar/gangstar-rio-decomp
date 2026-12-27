/* _ZNK12AnimatorTree11getAnimatorEi
 * AnimatorTree::getAnimator(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16305
 * Address: 0x004caf44  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 16305
 * Status: analysis listing
 */

004caf44 <_ZNK12AnimatorTree11getAnimatorEi>:
  4caf44:	e3510004 	cmp	r1, #4	; 0x4
  4caf48:	908ff101 	addls	pc, pc, r1, lsl #2
  4caf4c:	ea000007 	b	4caf70 <_ZNK12AnimatorTree11getAnimatorEi+0x2c>
  4caf50:	ea000008 	b	4caf78 <_ZNK12AnimatorTree11getAnimatorEi+0x34>
  4caf54:	ea00000a 	b	4caf84 <_ZNK12AnimatorTree11getAnimatorEi+0x40>
  4caf58:	ea00000c 	b	4caf90 <_ZNK12AnimatorTree11getAnimatorEi+0x4c>
  4caf5c:	ea00000e 	b	4caf9c <_ZNK12AnimatorTree11getAnimatorEi+0x58>
  4caf60:	eaffffff 	b	4caf64 <_ZNK12AnimatorTree11getAnimatorEi+0x20>
  4caf64:	e5903004 	ldr	r3, [r0, #4]
  4caf68:	e5930024 	ldr	r0, [r3, #36]
  4caf6c:	e12fff1e 	bx	lr
  4caf70:	e3a00000 	mov	r0, #0	; 0x0
  4caf74:	e12fff1e 	bx	lr
  4caf78:	e5903004 	ldr	r3, [r0, #4]
  4caf7c:	e593001c 	ldr	r0, [r3, #28]
  4caf80:	e12fff1e 	bx	lr
  4caf84:	e5903004 	ldr	r3, [r0, #4]
  4caf88:	e593004c 	ldr	r0, [r3, #76]
  4caf8c:	e12fff1e 	bx	lr
  4caf90:	e5903004 	ldr	r3, [r0, #4]
  4caf94:	e593003c 	ldr	r0, [r3, #60]
  4caf98:	e12fff1e 	bx	lr
  4caf9c:	e5903004 	ldr	r3, [r0, #4]
  4cafa0:	e5930044 	ldr	r0, [r3, #68]
  4cafa4:	e12fff1e 	bx	lr

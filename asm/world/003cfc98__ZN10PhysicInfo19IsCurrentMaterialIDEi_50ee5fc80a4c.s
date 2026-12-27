/* _ZN10PhysicInfo19IsCurrentMaterialIDEi
 * PhysicInfo::IsCurrentMaterialID(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19933
 * Address: 0x003cfc98  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19933
 * Status: analysis listing
 */

003cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>:
  3cfc98:	e5903000 	ldr	r3, [r0]
  3cfc9c:	e3730001 	cmn	r3, #1	; 0x1
  3cfca0:	03a00000 	moveq	r0, #0	; 0x0
  3cfca4:	012fff1e 	bxeq	lr
  3cfca8:	e1d030b2 	ldrh	r3, [r0, #2]
  3cfcac:	e59f202c 	ldr	r2, [pc, #44]	; 3cfce0 <_ZN10PhysicInfo19IsCurrentMaterialIDEi+0x48>
  3cfcb0:	e5d00002 	ldrb	r0, [r0, #2]
  3cfcb4:	e79f2002 	ldr	r2, [pc, r2]
  3cfcb8:	e1a031a3 	lsr	r3, r3, #3
  3cfcbc:	e2000007 	and	r0, r0, #7	; 0x7
  3cfcc0:	e592200c 	ldr	r2, [r2, #12]
  3cfcc4:	e0833183 	add	r3, r3, r3, lsl #3
  3cfcc8:	e0823103 	add	r3, r2, r3, lsl #2
  3cfccc:	e7d33001 	ldrb	r3, [r3, r1]
  3cfcd0:	e1500003 	cmp	r0, r3
  3cfcd4:	13a00000 	movne	r0, #0	; 0x0
  3cfcd8:	03a00001 	moveq	r0, #1	; 0x1
  3cfcdc:	e12fff1e 	bx	lr
  3cfce0:	00ab9e70 	.word	0x00ab9e70

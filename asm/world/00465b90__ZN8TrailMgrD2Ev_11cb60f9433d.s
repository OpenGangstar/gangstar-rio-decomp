/* _ZN8TrailMgrD2Ev
 * TrailMgr::~TrailMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34633
 * Address: 0x00465b90  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34633
 * Status: analysis listing
 */

00465b90 <_ZN8TrailMgrD2Ev>:
  465b90:	e59f3068 	ldr	r3, [pc, #104]	; 465c00 <_ZN8TrailMgrD2Ev+0x70>
  465b94:	e59f2068 	ldr	r2, [pc, #104]	; 465c04 <_ZN8TrailMgrD2Ev+0x74>
  465b98:	e08f3003 	add	r3, pc, r3
  465b9c:	e92d4070 	push	{r4, r5, r6, lr}
  465ba0:	e7932002 	ldr	r2, [r3, r2]
  465ba4:	e1a05000 	mov	r5, r0
  465ba8:	e1a04000 	mov	r4, r0
  465bac:	e2822008 	add	r2, r2, #8	; 0x8
  465bb0:	e4852004 	str	r2, [r5], #4
  465bb4:	eb00005d 	bl	465d30 <_ZN8TrailMgr7CleanUpEv>
  465bb8:	e594310c 	ldr	r3, [r4, #268]
  465bbc:	e2840f43 	add	r0, r4, #268	; 0x10c
  465bc0:	e1a0e00f 	mov	lr, pc
  465bc4:	e593f000 	ldr	pc, [r3]
  465bc8:	e59430b4 	ldr	r3, [r4, #180]
  465bcc:	e28400b4 	add	r0, r4, #180	; 0xb4
  465bd0:	e1a0e00f 	mov	lr, pc
  465bd4:	e593f000 	ldr	pc, [r3]
  465bd8:	e594305c 	ldr	r3, [r4, #92]
  465bdc:	e284005c 	add	r0, r4, #92	; 0x5c
  465be0:	e1a0e00f 	mov	lr, pc
  465be4:	e593f000 	ldr	pc, [r3]
  465be8:	e1a00005 	mov	r0, r5
  465bec:	e5943004 	ldr	r3, [r4, #4]
  465bf0:	e1a0e00f 	mov	lr, pc
  465bf4:	e593f000 	ldr	pc, [r3]
  465bf8:	e1a00004 	mov	r0, r4
  465bfc:	e8bd8070 	pop	{r4, r5, r6, pc}
  465c00:	00a1f90c 	.word	0x00a1f90c
  465c04:	00002b04 	.word	0x00002b04

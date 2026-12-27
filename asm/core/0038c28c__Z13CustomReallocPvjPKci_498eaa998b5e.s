/* _Z13CustomReallocPvjPKci
 * CustomRealloc(void*, unsigned int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23781
 * Address: 0x0038c28c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomRealloc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23781
 * Status: analysis listing
 */

0038c28c <_Z13CustomReallocPvjPKci>:
  38c28c:	e92d4070 	push	{r4, r5, r6, lr}
  38c290:	e1a04000 	mov	r4, r0
  38c294:	e1a05001 	mov	r5, r1
  38c298:	ebffffc3 	bl	38c1ac <_Z9GetMemMgrv>
  38c29c:	e1a00004 	mov	r0, r4
  38c2a0:	e1a01005 	mov	r1, r5
  38c2a4:	e8bd4070 	pop	{r4, r5, r6, lr}
  38c2a8:	eaff941f 	b	37132c <_ZN3glf11GlobalsBaseD1Ev-0x21c>

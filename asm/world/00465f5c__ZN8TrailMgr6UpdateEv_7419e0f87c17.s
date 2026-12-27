/* _ZN8TrailMgr6UpdateEv
 * TrailMgr::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9248
 * Address: 0x00465f5c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9248
 * Status: analysis listing
 */

00465f5c <_ZN8TrailMgr6UpdateEv>:
  465f5c:	e92d4070 	push	{r4, r5, r6, lr}
  465f60:	e5903168 	ldr	r3, [r0, #360]
  465f64:	e1a05000 	mov	r5, r0
  465f68:	e3530000 	cmp	r3, #0	; 0x0
  465f6c:	d8bd8070 	pople	{r4, r5, r6, pc}
  465f70:	e3a04000 	mov	r4, #0	; 0x0
  465f74:	e3a06058 	mov	r6, #88	; 0x58
  465f78:	e0205496 	mla	r0, r6, r4, r5
  465f7c:	e2844001 	add	r4, r4, #1	; 0x1
  465f80:	e2800004 	add	r0, r0, #4	; 0x4
  465f84:	ebfffcf6 	bl	465364 <_ZN5Trail6UpdateEv>
  465f88:	e5953168 	ldr	r3, [r5, #360]
  465f8c:	e1530004 	cmp	r3, r4
  465f90:	cafffff8 	bgt	465f78 <_ZN8TrailMgr6UpdateEv+0x1c>
  465f94:	e8bd8070 	pop	{r4, r5, r6, pc}

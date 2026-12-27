/* _ZN8TrailMgr15SetSegmentWidthEf
 * TrailMgr::SetSegmentWidth(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33530
 * Address: 0x00465d34  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33530
 * Status: analysis listing
 */

00465d34 <_ZN8TrailMgr15SetSegmentWidthEf>:
  465d34:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  465d38:	e5903168 	ldr	r3, [r0, #360]
  465d3c:	e1a05000 	mov	r5, r0
  465d40:	e1a06001 	mov	r6, r1
  465d44:	e3530000 	cmp	r3, #0	; 0x0
  465d48:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  465d4c:	e3a04000 	mov	r4, #0	; 0x0
  465d50:	e3a07058 	mov	r7, #88	; 0x58
  465d54:	e0205497 	mla	r0, r7, r4, r5
  465d58:	e1a01006 	mov	r1, r6
  465d5c:	e2844001 	add	r4, r4, #1	; 0x1
  465d60:	e2800004 	add	r0, r0, #4	; 0x4
  465d64:	ebfff9f3 	bl	464538 <_ZN5Trail15SetSegmentWidthEf>
  465d68:	e5953168 	ldr	r3, [r5, #360]
  465d6c:	e1530004 	cmp	r3, r4
  465d70:	cafffff7 	bgt	465d54 <_ZN8TrailMgr15SetSegmentWidthEf+0x20>
  465d74:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

/* _ZN8TrailMgr6RenderEv
 * TrailMgr::Render()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17101
 * Address: 0x00465f98  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17101
 * Status: analysis listing
 */

00465f98 <_ZN8TrailMgr6RenderEv>:
  465f98:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  465f9c:	e5903168 	ldr	r3, [r0, #360]
  465fa0:	e1a06000 	mov	r6, r0
  465fa4:	e3530000 	cmp	r3, #0	; 0x0
  465fa8:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  465fac:	e1a05000 	mov	r5, r0
  465fb0:	e3a04000 	mov	r4, #0	; 0x0
  465fb4:	e3a07058 	mov	r7, #88	; 0x58
  465fb8:	e5952028 	ldr	r2, [r5, #40]
  465fbc:	e2855058 	add	r5, r5, #88	; 0x58
  465fc0:	e0206497 	mla	r0, r7, r4, r6
  465fc4:	e2844001 	add	r4, r4, #1	; 0x1
  465fc8:	e5922018 	ldr	r2, [r2, #24]
  465fcc:	e3520000 	cmp	r2, #0	; 0x0
  465fd0:	e2800004 	add	r0, r0, #4	; 0x4
  465fd4:	da000001 	ble	465fe0 <_ZN8TrailMgr6RenderEv+0x48>
  465fd8:	ebfffd65 	bl	465574 <_ZN5Trail6RenderEv>
  465fdc:	e5963168 	ldr	r3, [r6, #360]
  465fe0:	e1540003 	cmp	r4, r3
  465fe4:	bafffff3 	blt	465fb8 <_ZN8TrailMgr6RenderEv+0x20>
  465fe8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

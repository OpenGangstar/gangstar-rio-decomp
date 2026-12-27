/* _ZN6Camera9resetZoomEv
 * Camera::resetZoom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7916
 * Address: 0x005012e8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 7916
 * Status: analysis listing
 */

005012e8 <_ZN6Camera9resetZoomEv>:
  5012e8:	e5d03028 	ldrb	r3, [r0, #40]
  5012ec:	e3530000 	cmp	r3, #0	; 0x0
  5012f0:	0a00000a 	beq	501320 <_ZN6Camera9resetZoomEv+0x38>
  5012f4:	e59f3030 	ldr	r3, [pc, #48]	; 50132c <_ZN6Camera9resetZoomEv+0x44>
  5012f8:	edd07a09 	flds	s15, [r0, #36]
  5012fc:	e79f2003 	ldr	r2, [pc, r3]
  501300:	ed927a00 	flds	s14, [r2]
  501304:	ee877a87 	fdivs	s14, s15, s14
  501308:	e59f3020 	ldr	r3, [pc, #32]	; 501330 <_ZN6Camera9resetZoomEv+0x48>
  50130c:	edc27a00 	fsts	s15, [r2]
  501310:	e79f3003 	ldr	r3, [pc, r3]
  501314:	edd36a00 	flds	s13, [r3]
  501318:	ee667a87 	fmuls	s15, s13, s14
  50131c:	edc37a00 	fsts	s15, [r3]
  501320:	e3a03000 	mov	r3, #0	; 0x0
  501324:	e5c03028 	strb	r3, [r0, #40]
  501328:	e12fff1e 	bx	lr
  50132c:	00984d58 	.word	0x00984d58
  501330:	00986ce0 	.word	0x00986ce0

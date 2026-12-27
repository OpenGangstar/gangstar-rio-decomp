/* _ZN7Vehicle12cleanupCrushEv
 * Vehicle::cleanupCrush()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15433
 * Address: 0x00627994  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 15433
 * Status: analysis listing
 */

00627994 <_ZN7Vehicle12cleanupCrushEv>:
  627994:	e59032dc 	ldr	r3, [r0, #732]
  627998:	e3530000 	cmp	r3, #0	; 0x0
  62799c:	d12fff1e 	bxle	lr
  6279a0:	e3a03000 	mov	r3, #0	; 0x0
  6279a4:	e1a02003 	mov	r2, r3
  6279a8:	e1a0c003 	mov	ip, r3
  6279ac:	e59012e0 	ldr	r1, [r0, #736]
  6279b0:	e2822001 	add	r2, r2, #1	; 0x1
  6279b4:	e0811003 	add	r1, r1, r3
  6279b8:	e2833050 	add	r3, r3, #80	; 0x50
  6279bc:	e5c1c048 	strb	ip, [r1, #72]
  6279c0:	e59012dc 	ldr	r1, [r0, #732]
  6279c4:	e1520001 	cmp	r2, r1
  6279c8:	bafffff7 	blt	6279ac <_ZN7Vehicle12cleanupCrushEv+0x18>
  6279cc:	e12fff1e 	bx	lr

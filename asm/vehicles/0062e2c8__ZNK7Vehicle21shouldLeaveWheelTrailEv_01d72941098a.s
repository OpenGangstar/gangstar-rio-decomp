/* _ZNK7Vehicle21shouldLeaveWheelTrailEv
 * Vehicle::shouldLeaveWheelTrail() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1200
 * Address: 0x0062e2c8  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 1200
 * Status: analysis listing
 */

0062e2c8 <_ZNK7Vehicle21shouldLeaveWheelTrailEv>:
  62e2c8:	e92d4010 	push	{r4, lr}
  62e2cc:	e5903000 	ldr	r3, [r0]
  62e2d0:	e1a04000 	mov	r4, r0
  62e2d4:	e1a0e00f 	mov	lr, pc
  62e2d8:	e593f150 	ldr	pc, [r3, #336]
  62e2dc:	e3500000 	cmp	r0, #0	; 0x0
  62e2e0:	08bd8010 	popeq	{r4, pc}
  62e2e4:	e5943518 	ldr	r3, [r4, #1304]
  62e2e8:	e3130002 	tst	r3, #2	; 0x2
  62e2ec:	0a000002 	beq	62e2fc <_ZNK7Vehicle21shouldLeaveWheelTrailEv+0x34>
  62e2f0:	e59432c4 	ldr	r3, [r4, #708]
  62e2f4:	e3530001 	cmp	r3, #1	; 0x1
  62e2f8:	0a000003 	beq	62e30c <_ZNK7Vehicle21shouldLeaveWheelTrailEv+0x44>
  62e2fc:	edd47a40 	flds	s15, [r4, #256]
  62e300:	eef57ac0 	fcmpezs	s15
  62e304:	eef1fa10 	fmstat
  62e308:	da000001 	ble	62e314 <_ZNK7Vehicle21shouldLeaveWheelTrailEv+0x4c>
  62e30c:	e3a00001 	mov	r0, #1	; 0x1
  62e310:	e8bd8010 	pop	{r4, pc}
  62e314:	e2844e4f 	add	r4, r4, #1264	; 0x4f0
  62e318:	eddf7a06 	flds	s15, [pc, #24]
  62e31c:	e2844008 	add	r4, r4, #8	; 0x8
  62e320:	ed947a00 	flds	s14, [r4]
  62e324:	eeb47ae7 	fcmpes	s14, s15
  62e328:	eef1fa10 	fmstat
  62e32c:	d3a00000 	movle	r0, #0	; 0x0
  62e330:	c3a00001 	movgt	r0, #1	; 0x1
  62e334:	e8bd8010 	pop	{r4, pc}
  62e338:	3c23d70a 	.word	0x3c23d70a

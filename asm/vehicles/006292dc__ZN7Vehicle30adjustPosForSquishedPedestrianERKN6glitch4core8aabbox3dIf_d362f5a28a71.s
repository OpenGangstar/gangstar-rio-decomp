/* _ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE
 * Vehicle::adjustPosForSquishedPedestrian(glitch::core::aabbox3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21783
 * Address: 0x006292dc  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 21783
 * Status: analysis listing
 */

006292dc <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE>:
  6292dc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6292e0:	e59042dc 	ldr	r4, [r0, #732]
  6292e4:	e3540000 	cmp	r4, #0	; 0x0
  6292e8:	da000023 	ble	62937c <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0xa0>
  6292ec:	e3a03000 	mov	r3, #0	; 0x0
  6292f0:	e1a02003 	mov	r2, r3
  6292f4:	e590c2e0 	ldr	ip, [r0, #736]
  6292f8:	ed917a00 	flds	s14, [r1]
  6292fc:	e2822001 	add	r2, r2, #1	; 0x1
  629300:	e08cc003 	add	ip, ip, r3
  629304:	eddc7a03 	flds	s15, [ip, #12]
  629308:	eef47ac7 	fcmpes	s15, s14
  62930c:	e2833050 	add	r3, r3, #80	; 0x50
  629310:	eef1fa10 	fmstat
  629314:	ba000016 	blt	629374 <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x98>
  629318:	ed917a03 	flds	s14, [r1, #12]
  62931c:	eef47ac7 	fcmpes	s15, s14
  629320:	eef1fa10 	fmstat
  629324:	8a000012 	bhi	629374 <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x98>
  629328:	eddc7a04 	flds	s15, [ip, #16]
  62932c:	ed917a01 	flds	s14, [r1, #4]
  629330:	eef47ac7 	fcmpes	s15, s14
  629334:	eef1fa10 	fmstat
  629338:	ba00000d 	blt	629374 <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x98>
  62933c:	ed917a04 	flds	s14, [r1, #16]
  629340:	eef47ac7 	fcmpes	s15, s14
  629344:	eef1fa10 	fmstat
  629348:	8a000009 	bhi	629374 <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x98>
  62934c:	eddc7a05 	flds	s15, [ip, #20]
  629350:	ed917a02 	flds	s14, [r1, #8]
  629354:	eef47ac7 	fcmpes	s15, s14
  629358:	eef1fa10 	fmstat
  62935c:	ba000004 	blt	629374 <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x98>
  629360:	ed917a05 	flds	s14, [r1, #20]
  629364:	eef47ac7 	fcmpes	s15, s14
  629368:	eef1fa10 	fmstat
  62936c:	9d8c7a09 	fstsls	s14, [ip, #36]
  629370:	959042dc 	ldrls	r4, [r0, #732]
  629374:	e1520004 	cmp	r2, r4
  629378:	baffffdd 	blt	6292f4 <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x18>
  62937c:	e8bd0010 	pop	{r4}
  629380:	e12fff1e 	bx	lr

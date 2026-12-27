/* _ZN10GPSManager21setMissionDestinationERKN6glitch4core8vector3dIfEE
 * GPSManager::setMissionDestination(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19659
 * Address: 0x00431384  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19659
 * Status: analysis listing
 */

00431384 <_ZN10GPSManager21setMissionDestinationERKN6glitch4core8vector3dIfEE>:
  431384:	e92d4070 	push	{r4, r5, r6, lr}
  431388:	e1a04000 	mov	r4, r0
  43138c:	e5902008 	ldr	r2, [r0, #8]
  431390:	e1a05001 	mov	r5, r1
  431394:	e5900000 	ldr	r0, [r0]
  431398:	ebffe9e7 	bl	42bb3c <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map>
  43139c:	e1a01005 	mov	r1, r5
  4313a0:	e1a06000 	mov	r6, r0
  4313a4:	e2840044 	add	r0, r4, #68	; 0x44
  4313a8:	ebff1515 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  4313ac:	e5942048 	ldr	r2, [r4, #72]
  4313b0:	e5943044 	ldr	r3, [r4, #68]
  4313b4:	e0633002 	rsb	r3, r3, r2
  4313b8:	e1a03143 	asr	r3, r3, #2
  4313bc:	e0832103 	add	r2, r3, r3, lsl #2
  4313c0:	e0822202 	add	r2, r2, r2, lsl #4
  4313c4:	e0822402 	add	r2, r2, r2, lsl #8
  4313c8:	e0822802 	add	r2, r2, r2, lsl #16
  4313cc:	e0833082 	add	r3, r3, r2, lsl #1
  4313d0:	e3530001 	cmp	r3, #1	; 0x1
  4313d4:	9a000001 	bls	4313e0 <_ZN10GPSManager21setMissionDestinationERKN6glitch4core8vector3dIfEE+0x5c>
  4313d8:	e5940000 	ldr	r0, [r4]
  4313dc:	ebfffc53 	bl	430530 <_ZN3GPS10disableGPSEv>
  4313e0:	e1a00006 	mov	r0, r6
  4313e4:	e8bd8070 	pop	{r4, r5, r6, pc}

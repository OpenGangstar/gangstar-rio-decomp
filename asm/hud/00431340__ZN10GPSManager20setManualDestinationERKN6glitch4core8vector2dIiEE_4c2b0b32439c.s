/* _ZN10GPSManager20setManualDestinationERKN6glitch4core8vector2dIiEE
 * GPSManager::setManualDestination(glitch::core::vector2d<int> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14345
 * Address: 0x00431340  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14345
 * Status: analysis listing
 */

00431340 <_ZN10GPSManager20setManualDestinationERKN6glitch4core8vector2dIiEE>:
  431340:	e92d4070 	push	{r4, r5, r6, lr}
  431344:	e24dd010 	sub	sp, sp, #16	; 0x10
  431348:	e1a04000 	mov	r4, r0
  43134c:	e5906004 	ldr	r6, [r0, #4]
  431350:	e28d5004 	add	r5, sp, #4	; 0x4
  431354:	e1a02001 	mov	r2, r1
  431358:	e1a00005 	mov	r0, r5
  43135c:	e1a01004 	mov	r1, r4
  431360:	eb000178 	bl	431948 <_ZNK10GPSManager25_getMapToWorldCoordinatesERKN6glitch4core8vector2dIiEE>
  431364:	e1a00006 	mov	r0, r6
  431368:	e1a01005 	mov	r1, r5
  43136c:	e5942008 	ldr	r2, [r4, #8]
  431370:	ebffe9f1 	bl	42bb3c <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map>
  431374:	e28dd010 	add	sp, sp, #16	; 0x10
  431378:	e8bd8070 	pop	{r4, r5, r6, pc}

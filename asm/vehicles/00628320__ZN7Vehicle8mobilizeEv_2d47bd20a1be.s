/* _ZN7Vehicle8mobilizeEv
 * Vehicle::mobilize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13391
 * Address: 0x00628320  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13391
 * Status: analysis listing
 */

00628320 <_ZN7Vehicle8mobilizeEv>:
  628320:	e92d4010 	push	{r4, lr}
  628324:	e5d036d0 	ldrb	r3, [r0, #1744]
  628328:	e1a04000 	mov	r4, r0
  62832c:	e3530000 	cmp	r3, #0	; 0x0
  628330:	08bd8010 	popeq	{r4, pc}
  628334:	e5900184 	ldr	r0, [r0, #388]
  628338:	e3a01002 	mov	r1, #2	; 0x2
  62833c:	eb0d0545 	bl	969858 <_ZN6b2Body7SetTypeE10b2BodyType>
  628340:	e5940184 	ldr	r0, [r4, #388]
  628344:	e2841f62 	add	r1, r4, #392	; 0x188
  628348:	eb0d067e 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  62834c:	e3a03000 	mov	r3, #0	; 0x0
  628350:	e1a00004 	mov	r0, r4
  628354:	e5c436d0 	strb	r3, [r4, #1744]
  628358:	e5943000 	ldr	r3, [r4]
  62835c:	e1a0e00f 	mov	lr, pc
  628360:	e593f0c4 	ldr	pc, [r3, #196]
  628364:	e8bd8010 	pop	{r4, pc}

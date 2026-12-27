/* _ZN7Vehicle13showOccupantsEv
 * Vehicle::showOccupants()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34875
 * Address: 0x006244ec  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34875
 * Status: analysis listing
 */

006244ec <_ZN7Vehicle13showOccupantsEv>:
  6244ec:	e92d4070 	push	{r4, r5, r6, lr}
  6244f0:	e59027d0 	ldr	r2, [r0, #2000]
  6244f4:	e1a06000 	mov	r6, r0
  6244f8:	e3520000 	cmp	r2, #0	; 0x0
  6244fc:	d8bd8070 	pople	{r4, r5, r6, pc}
  624500:	e3a04000 	mov	r4, #0	; 0x0
  624504:	e1a05004 	mov	r5, r4
  624508:	e59637dc 	ldr	r3, [r6, #2012]
  62450c:	e7933004 	ldr	r3, [r3, r4]
  624510:	e2530000 	subs	r0, r3, #0	; 0x0
  624514:	0a00000b 	beq	624548 <_ZN7Vehicle13showOccupantsEv+0x5c>
  624518:	e5933000 	ldr	r3, [r3]
  62451c:	e1a0e00f 	mov	lr, pc
  624520:	e593f068 	ldr	pc, [r3, #104]
  624524:	e2501000 	subs	r1, r0, #0	; 0x0
  624528:	1a000005 	bne	624544 <_ZN7Vehicle13showOccupantsEv+0x58>
  62452c:	e59637dc 	ldr	r3, [r6, #2012]
  624530:	e7933004 	ldr	r3, [r3, r4]
  624534:	e1a00003 	mov	r0, r3
  624538:	e5933000 	ldr	r3, [r3]
  62453c:	e1a0e00f 	mov	lr, pc
  624540:	e593f0e0 	ldr	pc, [r3, #224]
  624544:	e59627d0 	ldr	r2, [r6, #2000]
  624548:	e2855001 	add	r5, r5, #1	; 0x1
  62454c:	e2844014 	add	r4, r4, #20	; 0x14
  624550:	e1520005 	cmp	r2, r5
  624554:	caffffeb 	bgt	624508 <_ZN7Vehicle13showOccupantsEv+0x1c>
  624558:	e8bd8070 	pop	{r4, r5, r6, pc}

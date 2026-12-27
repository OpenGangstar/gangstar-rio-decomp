/* _ZN7Vehicle13hideOccupantsEv
 * Vehicle::hideOccupants()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10625
 * Address: 0x0062455c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10625
 * Status: analysis listing
 */

0062455c <_ZN7Vehicle13hideOccupantsEv>:
  62455c:	e92d4070 	push	{r4, r5, r6, lr}
  624560:	e59027d0 	ldr	r2, [r0, #2000]
  624564:	e1a06000 	mov	r6, r0
  624568:	e3520000 	cmp	r2, #0	; 0x0
  62456c:	d8bd8070 	pople	{r4, r5, r6, pc}
  624570:	e3a04000 	mov	r4, #0	; 0x0
  624574:	e1a05004 	mov	r5, r4
  624578:	e59637dc 	ldr	r3, [r6, #2012]
  62457c:	e7933004 	ldr	r3, [r3, r4]
  624580:	e2530000 	subs	r0, r3, #0	; 0x0
  624584:	0a00000c 	beq	6245bc <_ZN7Vehicle13hideOccupantsEv+0x60>
  624588:	e5933000 	ldr	r3, [r3]
  62458c:	e1a0e00f 	mov	lr, pc
  624590:	e593f068 	ldr	pc, [r3, #104]
  624594:	e3a01000 	mov	r1, #0	; 0x0
  624598:	e1500001 	cmp	r0, r1
  62459c:	0a000005 	beq	6245b8 <_ZN7Vehicle13hideOccupantsEv+0x5c>
  6245a0:	e59637dc 	ldr	r3, [r6, #2012]
  6245a4:	e7933004 	ldr	r3, [r3, r4]
  6245a8:	e1a00003 	mov	r0, r3
  6245ac:	e5933000 	ldr	r3, [r3]
  6245b0:	e1a0e00f 	mov	lr, pc
  6245b4:	e593f0dc 	ldr	pc, [r3, #220]
  6245b8:	e59627d0 	ldr	r2, [r6, #2000]
  6245bc:	e2855001 	add	r5, r5, #1	; 0x1
  6245c0:	e2844014 	add	r4, r4, #20	; 0x14
  6245c4:	e1520005 	cmp	r2, r5
  6245c8:	caffffea 	bgt	624578 <_ZN7Vehicle13hideOccupantsEv+0x1c>
  6245cc:	e8bd8070 	pop	{r4, r5, r6, pc}

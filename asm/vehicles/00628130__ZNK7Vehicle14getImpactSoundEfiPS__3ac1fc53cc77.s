/* _ZNK7Vehicle14getImpactSoundEfiPS_
 * Vehicle::getImpactSound(float, int, Vehicle*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19014
 * Address: 0x00628130  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 19014
 * Status: analysis listing
 */

00628130 <_ZNK7Vehicle14getImpactSoundEfiPS_>:
  628130:	e352000a 	cmp	r2, #10	; 0xa
  628134:	1352000d 	cmpne	r2, #13	; 0xd
  628138:	ee071a90 	fmsr	s15, r1
  62813c:	05900464 	ldreq	r0, [r0, #1124]
  628140:	012fff1e 	bxeq	lr
  628144:	ed9f7a09 	flds	s14, [pc, #36]
  628148:	eef47ac7 	fcmpes	s15, s14
  62814c:	eef1fa10 	fmstat
  628150:	c590046c 	ldrgt	r0, [r0, #1132]
  628154:	c12fff1e 	bxgt	lr
  628158:	eeb37a0e 	fconsts	s14, #62
  62815c:	eef47ac7 	fcmpes	s15, s14
  628160:	eef1fa10 	fmstat
  628164:	c5900468 	ldrgt	r0, [r0, #1128]
  628168:	d5900464 	ldrle	r0, [r0, #1124]
  62816c:	e12fff1e 	bx	lr
  628170:	42700000 	.word	0x42700000

/* _ZN6MyMath8OverflowEffRf
 * MyMath::Overflow(float, float, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13731
 * Address: 0x0038dc5c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13731
 * Status: analysis listing
 */

0038dc5c <_ZN6MyMath8OverflowEffRf>:
  38dc5c:	ee070a10 	fmsr	s14, r0
  38dc60:	edd27a00 	flds	s15, [r2]
  38dc64:	eef47ac7 	fcmpes	s15, s14
  38dc68:	ee061a90 	fmsr	s13, r1
  38dc6c:	eef1fa10 	fmstat
  38dc70:	cdc26a00 	fstsgt	s13, [r2]
  38dc74:	c3a00001 	movgt	r0, #1	; 0x1
  38dc78:	c12fff1e 	bxgt	lr
  38dc7c:	eef47ae6 	fcmpes	s15, s13
  38dc80:	eef1fa10 	fmstat
  38dc84:	53a00000 	movpl	r0, #0	; 0x0
  38dc88:	43a00001 	movmi	r0, #1	; 0x1
  38dc8c:	4d827a00 	fstsmi	s14, [r2]
  38dc90:	e12fff1e 	bx	lr

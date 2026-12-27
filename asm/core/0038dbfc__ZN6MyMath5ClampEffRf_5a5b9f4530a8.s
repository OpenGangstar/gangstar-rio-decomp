/* _ZN6MyMath5ClampEffRf
 * MyMath::Clamp(float, float, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16369
 * Address: 0x0038dbfc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16369
 * Status: analysis listing
 */

0038dbfc <_ZN6MyMath5ClampEffRf>:
  38dbfc:	ee070a10 	fmsr	s14, r0
  38dc00:	edd27a00 	flds	s15, [r2]
  38dc04:	eef47ac7 	fcmpes	s15, s14
  38dc08:	ee061a90 	fmsr	s13, r1
  38dc0c:	eef1fa10 	fmstat
  38dc10:	cd827a00 	fstsgt	s14, [r2]
  38dc14:	c3a00001 	movgt	r0, #1	; 0x1
  38dc18:	c12fff1e 	bxgt	lr
  38dc1c:	eef47ae6 	fcmpes	s15, s13
  38dc20:	eef1fa10 	fmstat
  38dc24:	53a00000 	movpl	r0, #0	; 0x0
  38dc28:	43a00001 	movmi	r0, #1	; 0x1
  38dc2c:	4dc26a00 	fstsmi	s13, [r2]
  38dc30:	e12fff1e 	bx	lr

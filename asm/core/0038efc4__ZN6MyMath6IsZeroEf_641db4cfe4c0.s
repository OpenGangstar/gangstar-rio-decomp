/* _ZN6MyMath6IsZeroEf
 * MyMath::IsZero(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18145
 * Address: 0x0038efc4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18145
 * Status: analysis listing
 */

0038efc4 <_ZN6MyMath6IsZeroEf>:
  38efc4:	ee070a90 	fmsr	s15, r0
  38efc8:	ed9f7a09 	flds	s14, [pc, #36]
  38efcc:	eef47ac7 	fcmpes	s15, s14
  38efd0:	eef1fa10 	fmstat
  38efd4:	53a00000 	movpl	r0, #0	; 0x0
  38efd8:	512fff1e 	bxpl	lr
  38efdc:	ed9f7a05 	flds	s14, [pc, #20]
  38efe0:	eef47ac7 	fcmpes	s15, s14
  38efe4:	eef1fa10 	fmstat
  38efe8:	d3a00000 	movle	r0, #0	; 0x0
  38efec:	c3a00001 	movgt	r0, #1	; 0x1
  38eff0:	e12fff1e 	bx	lr
  38eff4:	3a83126f 	.word	0x3a83126f
  38eff8:	ba83126f 	.word	0xba83126f

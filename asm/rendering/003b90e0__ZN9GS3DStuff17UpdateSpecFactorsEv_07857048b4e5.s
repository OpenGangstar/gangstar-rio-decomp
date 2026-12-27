/* _ZN9GS3DStuff17UpdateSpecFactorsEv
 * GS3DStuff::UpdateSpecFactors()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29575
 * Address: 0x003b90e0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 29575
 * Status: analysis listing
 */

003b90e0 <_ZN9GS3DStuff17UpdateSpecFactorsEv>:
  3b90e0:	e59f3028 	ldr	r3, [pc, #40]	; 3b9110 <_ZN9GS3DStuff17UpdateSpecFactorsEv+0x30>
  3b90e4:	eeb77a08 	fconsts	s14, #120
  3b90e8:	e79f3003 	ldr	r3, [pc, r3]
  3b90ec:	e5933000 	ldr	r3, [r3]
  3b90f0:	e5d3310d 	ldrb	r3, [r3, #269]
  3b90f4:	e3530000 	cmp	r3, #0	; 0x0
  3b90f8:	e59f3014 	ldr	r3, [pc, #20]	; 3b9114 <_ZN9GS3DStuff17UpdateSpecFactorsEv+0x34>
  3b90fc:	eef07a08 	fconsts	s15, #8
  3b9100:	e79f3003 	ldr	r3, [pc, r3]
  3b9104:	1ef07a47 	fcpysne	s15, s14
  3b9108:	edc37a00 	fsts	s15, [r3]
  3b910c:	eaffffe2 	b	3b909c <_ZN9GS3DStuff18UpdateGroundShaderEv>
  3b9110:	00acddb4 	.word	0x00acddb4
  3b9114:	00ad047c 	.word	0x00ad047c

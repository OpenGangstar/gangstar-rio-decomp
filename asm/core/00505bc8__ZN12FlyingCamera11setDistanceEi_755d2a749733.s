/* _ZN12FlyingCamera11setDistanceEi
 * FlyingCamera::setDistance(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25233
 * Address: 0x00505bc8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25233
 * Status: analysis listing
 */

00505bc8 <_ZN12FlyingCamera11setDistanceEi>:
  505bc8:	ee071a10 	fmsr	s14, r1
  505bcc:	eef87ac7 	fsitos	s15, s14
  505bd0:	e59f3008 	ldr	r3, [pc, #8]	; 505be0 <_ZN12FlyingCamera11setDistanceEi+0x18>
  505bd4:	e79f3003 	ldr	r3, [pc, r3]
  505bd8:	edc37a00 	fsts	s15, [r3]
  505bdc:	e12fff1e 	bx	lr
  505be0:	00980480 	.word	0x00980480

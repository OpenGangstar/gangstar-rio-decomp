/* _ZNK15TouchScreenBase12getNumPointsEl
 * TouchScreenBase::getNumPoints(long) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28402
 * Address: 0x00530954  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28402
 * Status: analysis listing
 */

00530954 <_ZNK15TouchScreenBase12getNumPointsEl>:
  530954:	e1a03181 	lsl	r3, r1, #3
  530958:	e0633301 	rsb	r3, r3, r1, lsl #6
  53095c:	e0803003 	add	r3, r0, r3
  530960:	e5d32034 	ldrb	r2, [r3, #52]
  530964:	e3520000 	cmp	r2, #0	; 0x0
  530968:	0a000004 	beq	530980 <_ZNK15TouchScreenBase12getNumPointsEl+0x2c>
  53096c:	e5d32028 	ldrb	r2, [r3, #40]
  530970:	e2833028 	add	r3, r3, #40	; 0x28
  530974:	e3520000 	cmp	r2, #0	; 0x0
  530978:	15930004 	ldrne	r0, [r3, #4]
  53097c:	112fff1e 	bxne	lr
  530980:	e3a00000 	mov	r0, #0	; 0x0
  530984:	e12fff1e 	bx	lr

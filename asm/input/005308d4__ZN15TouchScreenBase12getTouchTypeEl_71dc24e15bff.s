/* _ZN15TouchScreenBase12getTouchTypeEl
 * TouchScreenBase::getTouchType(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20572
 * Address: 0x005308d4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20572
 * Status: analysis listing
 */

005308d4 <_ZN15TouchScreenBase12getTouchTypeEl>:
  5308d4:	e1a03301 	lsl	r3, r1, #6
  5308d8:	e0433181 	sub	r3, r3, r1, lsl #3
  5308dc:	e0803003 	add	r3, r0, r3
  5308e0:	e5d32034 	ldrb	r2, [r3, #52]
  5308e4:	e3520000 	cmp	r2, #0	; 0x0
  5308e8:	0a000008 	beq	530910 <_ZN15TouchScreenBase12getTouchTypeEl+0x3c>
  5308ec:	e5d33028 	ldrb	r3, [r3, #40]
  5308f0:	e3530000 	cmp	r3, #0	; 0x0
  5308f4:	0a000005 	beq	530910 <_ZN15TouchScreenBase12getTouchTypeEl+0x3c>
  5308f8:	e2811001 	add	r1, r1, #1	; 0x1
  5308fc:	e1a03301 	lsl	r3, r1, #6
  530900:	e0431181 	sub	r1, r3, r1, lsl #3
  530904:	e0800001 	add	r0, r0, r1
  530908:	e5900004 	ldr	r0, [r0, #4]
  53090c:	e12fff1e 	bx	lr
  530910:	e3a00000 	mov	r0, #0	; 0x0
  530914:	e12fff1e 	bx	lr

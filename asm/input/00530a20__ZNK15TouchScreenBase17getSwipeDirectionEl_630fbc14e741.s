/* _ZNK15TouchScreenBase17getSwipeDirectionEl
 * TouchScreenBase::getSwipeDirection(long) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32120
 * Address: 0x00530a20  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32120
 * Status: analysis listing
 */

00530a20 <_ZNK15TouchScreenBase17getSwipeDirectionEl>:
  530a20:	e1a03181 	lsl	r3, r1, #3
  530a24:	e0633301 	rsb	r3, r3, r1, lsl #6
  530a28:	e0803003 	add	r3, r0, r3
  530a2c:	e5d32034 	ldrb	r2, [r3, #52]
  530a30:	e3520000 	cmp	r2, #0	; 0x0
  530a34:	0a000003 	beq	530a48 <_ZNK15TouchScreenBase17getSwipeDirectionEl+0x28>
  530a38:	e5d32028 	ldrb	r2, [r3, #40]
  530a3c:	e3520000 	cmp	r2, #0	; 0x0
  530a40:	15930030 	ldrne	r0, [r3, #48]
  530a44:	112fff1e 	bxne	lr
  530a48:	e3a00000 	mov	r0, #0	; 0x0
  530a4c:	e12fff1e 	bx	lr

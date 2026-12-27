/* _ZN15TouchScreenBase18getFirstTouchPointEl
 * TouchScreenBase::getFirstTouchPoint(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27143
 * Address: 0x00530918  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27143
 * Status: analysis listing
 */

00530918 <_ZN15TouchScreenBase18getFirstTouchPointEl>:
  530918:	e1a02181 	lsl	r2, r1, #3
  53091c:	e0623301 	rsb	r3, r2, r1, lsl #6
  530920:	e0803003 	add	r3, r0, r3
  530924:	e5d3c034 	ldrb	ip, [r3, #52]
  530928:	e35c0000 	cmp	ip, #0	; 0x0
  53092c:	1a000001 	bne	530938 <_ZN15TouchScreenBase18getFirstTouchPointEl+0x20>
  530930:	e3a00000 	mov	r0, #0	; 0x0
  530934:	e12fff1e 	bx	lr
  530938:	e5d33028 	ldrb	r3, [r3, #40]
  53093c:	e3530000 	cmp	r3, #0	; 0x0
  530940:	0afffffa 	beq	530930 <_ZN15TouchScreenBase18getFirstTouchPointEl+0x18>
  530944:	e0612002 	rsb	r2, r1, r2
  530948:	e2822001 	add	r2, r2, #1	; 0x1
  53094c:	e0800182 	add	r0, r0, r2, lsl #3
  530950:	e12fff1e 	bx	lr

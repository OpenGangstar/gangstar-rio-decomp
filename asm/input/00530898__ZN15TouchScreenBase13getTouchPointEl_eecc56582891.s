/* _ZN15TouchScreenBase13getTouchPointEl
 * TouchScreenBase::getTouchPoint(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15233
 * Address: 0x00530898  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15233
 * Status: analysis listing
 */

00530898 <_ZN15TouchScreenBase13getTouchPointEl>:
  530898:	e1a02181 	lsl	r2, r1, #3
  53089c:	e0623301 	rsb	r3, r2, r1, lsl #6
  5308a0:	e0803003 	add	r3, r0, r3
  5308a4:	e5d3c034 	ldrb	ip, [r3, #52]
  5308a8:	e35c0000 	cmp	ip, #0	; 0x0
  5308ac:	1a000001 	bne	5308b8 <_ZN15TouchScreenBase13getTouchPointEl+0x20>
  5308b0:	e3a00000 	mov	r0, #0	; 0x0
  5308b4:	e12fff1e 	bx	lr
  5308b8:	e5d33028 	ldrb	r3, [r3, #40]
  5308bc:	e3530000 	cmp	r3, #0	; 0x0
  5308c0:	0afffffa 	beq	5308b0 <_ZN15TouchScreenBase13getTouchPointEl+0x18>
  5308c4:	e0612002 	rsb	r2, r1, r2
  5308c8:	e0800182 	add	r0, r0, r2, lsl #3
  5308cc:	e280000c 	add	r0, r0, #12	; 0xc
  5308d0:	e12fff1e 	bx	lr

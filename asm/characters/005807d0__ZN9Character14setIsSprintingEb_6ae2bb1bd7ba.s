/* _ZN9Character14setIsSprintingEb
 * Character::setIsSprinting(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15393
 * Address: 0x005807d0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15393
 * Status: analysis listing
 */

005807d0 <_ZN9Character14setIsSprintingEb>:
  5807d0:	e3510000 	cmp	r1, #0	; 0x0
  5807d4:	0a000002 	beq	5807e4 <_ZN9Character14setIsSprintingEb+0x14>
  5807d8:	e5d035e8 	ldrb	r3, [r0, #1512]
  5807dc:	e3530000 	cmp	r3, #0	; 0x0
  5807e0:	0a000002 	beq	5807f0 <_ZN9Character14setIsSprintingEb+0x20>
  5807e4:	e3a03000 	mov	r3, #0	; 0x0
  5807e8:	e5c0397e 	strb	r3, [r0, #2430]
  5807ec:	e12fff1e 	bx	lr
  5807f0:	e5d03623 	ldrb	r3, [r0, #1571]
  5807f4:	e3530000 	cmp	r3, #0	; 0x0
  5807f8:	1afffff9 	bne	5807e4 <_ZN9Character14setIsSprintingEb+0x14>
  5807fc:	e5d03624 	ldrb	r3, [r0, #1572]
  580800:	e2233001 	eor	r3, r3, #1	; 0x1
  580804:	e5c0397e 	strb	r3, [r0, #2430]
  580808:	e12fff1e 	bx	lr

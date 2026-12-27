/* _ZN20OnFootControlHandler4exitEv
 * OnFootControlHandler::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30901
 * Address: 0x004415c8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30901
 * Status: analysis listing
 */

004415c8 <_ZN20OnFootControlHandler4exitEv>:
  4415c8:	e5902004 	ldr	r2, [r0, #4]
  4415cc:	e3a03000 	mov	r3, #0	; 0x0
  4415d0:	e5c23aac 	strb	r3, [r2, #2732]
  4415d4:	e5902004 	ldr	r2, [r0, #4]
  4415d8:	e5c23aad 	strb	r3, [r2, #2733]
  4415dc:	e5902004 	ldr	r2, [r0, #4]
  4415e0:	e5c23aae 	strb	r3, [r2, #2734]
  4415e4:	e12fff1e 	bx	lr

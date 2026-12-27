/* _ZN11InteractionC2Ev
 * Interaction::Interaction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24250
 * Address: 0x005d93c8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Interaction
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24250
 * Status: analysis listing
 */

005d93c8 <_ZN11InteractionC2Ev>:
  5d93c8:	eeff7a00 	fconsts	s15, #240
  5d93cc:	e3e02000 	mvn	r2, #0	; 0x0
  5d93d0:	e3a01000 	mov	r1, #0	; 0x0
  5d93d4:	e5802010 	str	r2, [r0, #16]
  5d93d8:	e8800006 	stm	r0, {r1, r2}
  5d93dc:	e5802008 	str	r2, [r0, #8]
  5d93e0:	e580200c 	str	r2, [r0, #12]
  5d93e4:	edc07a05 	fsts	s15, [r0, #20]
  5d93e8:	e12fff1e 	bx	lr

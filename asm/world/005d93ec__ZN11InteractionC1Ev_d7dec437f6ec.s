/* _ZN11InteractionC1Ev
 * Interaction::Interaction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32278
 * Address: 0x005d93ec  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Interaction
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32278
 * Status: analysis listing
 */

005d93ec <_ZN11InteractionC1Ev>:
  5d93ec:	eeff7a00 	fconsts	s15, #240
  5d93f0:	e3e02000 	mvn	r2, #0	; 0x0
  5d93f4:	e3a01000 	mov	r1, #0	; 0x0
  5d93f8:	e5802010 	str	r2, [r0, #16]
  5d93fc:	e8800006 	stm	r0, {r1, r2}
  5d9400:	e5802008 	str	r2, [r0, #8]
  5d9404:	e580200c 	str	r2, [r0, #12]
  5d9408:	edc07a05 	fsts	s15, [r0, #20]
  5d940c:	e12fff1e 	bx	lr

/* _ZN9Character8knockOutEv
 * Character::knockOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24512
 * Address: 0x0057d66c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24512
 * Status: analysis listing
 */

0057d66c <_ZN9Character8knockOutEv>:
  57d66c:	e5d0277d 	ldrb	r2, [r0, #1917]
  57d670:	e3520000 	cmp	r2, #0	; 0x0
  57d674:	112fff1e 	bxne	lr
  57d678:	e5d0277e 	ldrb	r2, [r0, #1918]
  57d67c:	e3a01001 	mov	r1, #1	; 0x1
  57d680:	e5c018df 	strb	r1, [r0, #2271]
  57d684:	e3520000 	cmp	r2, #0	; 0x0
  57d688:	112fff1e 	bxne	lr
  57d68c:	eafffff1 	b	57d658 <_ZN9Character8fallDownEv>

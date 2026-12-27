/* _ZNK9Character14wantToMeleeHitEv
 * Character::wantToMeleeHit() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17697
 * Address: 0x005697c8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 17697
 * Status: analysis listing
 */

005697c8 <_ZNK9Character14wantToMeleeHitEv>:
  5697c8:	e59035f4 	ldr	r3, [r0, #1524]
  5697cc:	e3730001 	cmn	r3, #1	; 0x1
  5697d0:	13a00001 	movne	r0, #1	; 0x1
  5697d4:	112fff1e 	bxne	lr
  5697d8:	e59005f0 	ldr	r0, [r0, #1520]
  5697dc:	e3500000 	cmp	r0, #0	; 0x0
  5697e0:	d3a00000 	movle	r0, #0	; 0x0
  5697e4:	c3a00001 	movgt	r0, #1	; 0x1
  5697e8:	e12fff1e 	bx	lr

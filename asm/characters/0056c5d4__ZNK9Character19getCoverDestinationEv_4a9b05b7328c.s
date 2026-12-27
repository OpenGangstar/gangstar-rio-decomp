/* _ZNK9Character19getCoverDestinationEv
 * Character::getCoverDestination() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27154
 * Address: 0x0056c5d4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 27154
 * Status: analysis listing
 */

0056c5d4 <_ZNK9Character19getCoverDestinationEv>:
  56c5d4:	e2812e56 	add	r2, r1, #1376	; 0x560
  56c5d8:	e2822008 	add	r2, r2, #8	; 0x8
  56c5dc:	edd27a00 	flds	s15, [r2]
  56c5e0:	e2812e56 	add	r2, r1, #1376	; 0x560
  56c5e4:	edc07a00 	fsts	s15, [r0]
  56c5e8:	e282200c 	add	r2, r2, #12	; 0xc
  56c5ec:	e2811e57 	add	r1, r1, #1392	; 0x570
  56c5f0:	edd27a00 	flds	s15, [r2]
  56c5f4:	edc07a01 	fsts	s15, [r0, #4]
  56c5f8:	edd17a00 	flds	s15, [r1]
  56c5fc:	edc07a02 	fsts	s15, [r0, #8]
  56c600:	e12fff1e 	bx	lr

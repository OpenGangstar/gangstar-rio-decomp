/* _ZNK9Character14getCoverFacingEv
 * Character::getCoverFacing() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1314
 * Address: 0x0056c604  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1314
 * Status: analysis listing
 */

0056c604 <_ZNK9Character14getCoverFacingEv>:
  56c604:	eddf7a1e 	flds	s15, [pc, #120]
  56c608:	edc07a00 	fsts	s15, [r0]
  56c60c:	edc07a02 	fsts	s15, [r0, #8]
  56c610:	edc07a01 	fsts	s15, [r0, #4]
  56c614:	e5d12556 	ldrb	r2, [r1, #1366]
  56c618:	e1a03000 	mov	r3, r0
  56c61c:	e2810e57 	add	r0, r1, #1392	; 0x570
  56c620:	e3520000 	cmp	r2, #0	; 0x0
  56c624:	e2812e57 	add	r2, r1, #1392	; 0x570
  56c628:	e2800004 	add	r0, r0, #4	; 0x4
  56c62c:	e2822008 	add	r2, r2, #8	; 0x8
  56c630:	ed907a00 	flds	s14, [r0]
  56c634:	edd27a00 	flds	s15, [r2]
  56c638:	eef16a47 	fnegs	s13, s14
  56c63c:	0a00000c 	beq	56c674 <_ZNK9Character14getCoverFacingEv+0x70>
  56c640:	eeb26a00 	fconsts	s12, #32
  56c644:	eec75a86 	fdivs	s11, s15, s12
  56c648:	ee766ae5 	fsubs	s13, s13, s11
  56c64c:	ee877a06 	fdivs	s14, s14, s12
  56c650:	e2811e57 	add	r1, r1, #1392	; 0x570
  56c654:	e281100c 	add	r1, r1, #12	; 0xc
  56c658:	e1a00003 	mov	r0, r3
  56c65c:	ed916a00 	flds	s12, [r1]
  56c660:	edc36a00 	fsts	s13, [r3]
  56c664:	ed836a02 	fsts	s12, [r3, #8]
  56c668:	ee777a67 	fsubs	s15, s14, s15
  56c66c:	edc37a01 	fsts	s15, [r3, #4]
  56c670:	e12fff1e 	bx	lr
  56c674:	eeba6a00 	fconsts	s12, #160
  56c678:	eec75a86 	fdivs	s11, s15, s12
  56c67c:	ee766ae5 	fsubs	s13, s13, s11
  56c680:	eafffff1 	b	56c64c <_ZNK9Character14getCoverFacingEv+0x48>
  56c684:	00000000 	.word	0x00000000

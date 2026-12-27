/* _ZN3GPS13getPathLengthEv
 * GPS::getPathLength()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16639
 * Address: 0x00430a34  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 16639
 * Status: analysis listing
 */

00430a34 <_ZN3GPS13getPathLengthEv>:
  430a34:	e5901050 	ldr	r1, [r0, #80]
  430a38:	e590204c 	ldr	r2, [r0, #76]
  430a3c:	e1520001 	cmp	r2, r1
  430a40:	0a000019 	beq	430aac <_ZN3GPS13getPathLengthEv+0x78>
  430a44:	e282300c 	add	r3, r2, #12	; 0xc
  430a48:	ed924a00 	flds	s8, [r2]
  430a4c:	edd24a01 	flds	s9, [r2, #4]
  430a50:	ed925a02 	flds	s10, [r2, #8]
  430a54:	eddf5a17 	flds	s11, [pc, #92]
  430a58:	ea00000d 	b	430a94 <_ZN3GPS13getPathLengthEv+0x60>
  430a5c:	ed137a02 	flds	s14, [r3, #-8]
  430a60:	ee747ac7 	fsubs	s15, s9, s14
  430a64:	ed136a03 	flds	s12, [r3, #-12]
  430a68:	ed536a01 	flds	s13, [r3, #-4]
  430a6c:	ee677aa7 	fmuls	s15, s15, s15
  430a70:	eef04a47 	fcpys	s9, s14
  430a74:	ee347a46 	fsubs	s14, s8, s12
  430a78:	ee477a07 	fmacs	s15, s14, s14
  430a7c:	ee357a66 	fsubs	s14, s10, s13
  430a80:	ee477a07 	fmacs	s15, s14, s14
  430a84:	eef17ae7 	fsqrts	s15, s15
  430a88:	ee755aa7 	fadds	s11, s11, s15
  430a8c:	eeb04a46 	fcpys	s8, s12
  430a90:	eeb05a66 	fcpys	s10, s13
  430a94:	e1a02003 	mov	r2, r3
  430a98:	e283300c 	add	r3, r3, #12	; 0xc
  430a9c:	e1510002 	cmp	r1, r2
  430aa0:	1affffed 	bne	430a5c <_ZN3GPS13getPathLengthEv+0x28>
  430aa4:	ee150a90 	fmrs	r0, s11
  430aa8:	e12fff1e 	bx	lr
  430aac:	eddf5a01 	flds	s11, [pc, #4]
  430ab0:	ee150a90 	fmrs	r0, s11
  430ab4:	e12fff1e 	bx	lr
  430ab8:	00000000 	.word	0x00000000

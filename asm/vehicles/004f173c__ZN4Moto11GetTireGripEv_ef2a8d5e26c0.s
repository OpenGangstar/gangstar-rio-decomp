/* _ZN4Moto11GetTireGripEv
 * Moto::GetTireGrip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10221
 * Address: 0x004f173c  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 10221
 * Status: analysis listing
 */

004f173c <_ZN4Moto11GetTireGripEv>:
  4f173c:	e92d4010 	push	{r4, lr}
  4f1740:	e59037d0 	ldr	r3, [r0, #2000]
  4f1744:	e1a04000 	mov	r4, r0
  4f1748:	e3530000 	cmp	r3, #0	; 0x0
  4f174c:	da00001c 	ble	4f17c4 <_ZN4Moto11GetTireGripEv+0x88>
  4f1750:	e59037dc 	ldr	r3, [r0, #2012]
  4f1754:	e5930000 	ldr	r0, [r3]
  4f1758:	e3500000 	cmp	r0, #0	; 0x0
  4f175c:	0a000018 	beq	4f17c4 <_ZN4Moto11GetTireGripEv+0x88>
  4f1760:	eb01e567 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f1764:	e3500000 	cmp	r0, #0	; 0x0
  4f1768:	0a000015 	beq	4f17c4 <_ZN4Moto11GetTireGripEv+0x88>
  4f176c:	e59f305c 	ldr	r3, [pc, #92]	; 4f17d0 <_ZN4Moto11GetTireGripEv+0x94>
  4f1770:	e79f3003 	ldr	r3, [pc, r3]
  4f1774:	e5d33000 	ldrb	r3, [r3]
  4f1778:	e3530000 	cmp	r3, #0	; 0x0
  4f177c:	0dd47abd 	fldseq	s15, [r4, #756]
  4f1780:	159f204c 	ldrne	r2, [pc, #76]	; 4f17d4 <_ZN4Moto11GetTireGripEv+0x98>
  4f1784:	179f2002 	ldrne	r2, [pc, r2]
  4f1788:	1dd27a00 	fldsne	s15, [r2]
  4f178c:	e2842e83 	add	r2, r4, #2096	; 0x830
  4f1790:	e282200c 	add	r2, r2, #12	; 0xc
  4f1794:	ed927a00 	flds	s14, [r2]
  4f1798:	eeb57ac0 	fcmpezs	s14
  4f179c:	eef1fa10 	fmstat
  4f17a0:	da000008 	ble	4f17c8 <_ZN4Moto11GetTireGripEv+0x8c>
  4f17a4:	e3530000 	cmp	r3, #0	; 0x0
  4f17a8:	0d947abe 	fldseq	s14, [r4, #760]
  4f17ac:	159f3024 	ldrne	r3, [pc, #36]	; 4f17d8 <_ZN4Moto11GetTireGripEv+0x9c>
  4f17b0:	179f3003 	ldrne	r3, [pc, r3]
  4f17b4:	1d937a00 	fldsne	s14, [r3]
  4f17b8:	ee677a87 	fmuls	s15, s15, s14
  4f17bc:	ee170a90 	fmrs	r0, s15
  4f17c0:	e8bd8010 	pop	{r4, pc}
  4f17c4:	edd47abd 	flds	s15, [r4, #756]
  4f17c8:	ee170a90 	fmrs	r0, s15
  4f17cc:	e8bd8010 	pop	{r4, pc}
  4f17d0:	00994de4 	.word	0x00994de4
  4f17d4:	00996bdc 	.word	0x00996bdc
  4f17d8:	0099763c 	.word	0x0099763c

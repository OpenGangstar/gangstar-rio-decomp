/* _ZN15TaxiSideMissionC1Ev
 * TaxiSideMission::TaxiSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34915
 * Address: 0x0047d294  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34915
 * Status: analysis listing
 */

0047d294 <_ZN15TaxiSideMissionC1Ev>:
  47d294:	e59f3068 	ldr	r3, [pc, #104]	; 47d304 <_ZN15TaxiSideMissionC1Ev+0x70>
  47d298:	eddf7a18 	flds	s15, [pc, #96]
  47d29c:	e59f1064 	ldr	r1, [pc, #100]	; 47d308 <_ZN15TaxiSideMissionC1Ev+0x74>
  47d2a0:	e59f2064 	ldr	r2, [pc, #100]	; 47d30c <_ZN15TaxiSideMissionC1Ev+0x78>
  47d2a4:	e08f3003 	add	r3, pc, r3
  47d2a8:	e92d4070 	push	{r4, r5, r6, lr}
  47d2ac:	edc07a04 	fsts	s15, [r0, #16]
  47d2b0:	e7931001 	ldr	r1, [r3, r1]
  47d2b4:	e7932002 	ldr	r2, [r3, r2]
  47d2b8:	e1a04000 	mov	r4, r0
  47d2bc:	e3a05000 	mov	r5, #0	; 0x0
  47d2c0:	e281100c 	add	r1, r1, #12	; 0xc
  47d2c4:	e5805004 	str	r5, [r0, #4]
  47d2c8:	e2822008 	add	r2, r2, #8	; 0x8
  47d2cc:	e5801024 	str	r1, [r0, #36]
  47d2d0:	e5802000 	str	r2, [r0]
  47d2d4:	e5805008 	str	r5, [r0, #8]
  47d2d8:	e580500c 	str	r5, [r0, #12]
  47d2dc:	e5805014 	str	r5, [r0, #20]
  47d2e0:	e5805018 	str	r5, [r0, #24]
  47d2e4:	e5c0501c 	strb	r5, [r0, #28]
  47d2e8:	e5805020 	str	r5, [r0, #32]
  47d2ec:	ebfffbc4 	bl	47c204 <_ZN11SideMission4initEv>
  47d2f0:	e5c4501c 	strb	r5, [r4, #28]
  47d2f4:	e5845028 	str	r5, [r4, #40]
  47d2f8:	e1a00004 	mov	r0, r4
  47d2fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  47d300:	00000000 	.word	0x00000000
  47d304:	00a08200 	.word	0x00a08200
  47d308:	000041b8 	.word	0x000041b8
  47d30c:	0000263c 	.word	0x0000263c

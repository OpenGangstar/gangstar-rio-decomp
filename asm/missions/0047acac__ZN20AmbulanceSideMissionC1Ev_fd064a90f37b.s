/* _ZN20AmbulanceSideMissionC1Ev
 * AmbulanceSideMission::AmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5270
 * Address: 0x0047acac  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5270
 * Status: analysis listing
 */

0047acac <_ZN20AmbulanceSideMissionC1Ev>:
  47acac:	e59f307c 	ldr	r3, [pc, #124]	; 47ad30 <_ZN20AmbulanceSideMissionC1Ev+0x84>
  47acb0:	eddf7a1d 	flds	s15, [pc, #116]
  47acb4:	e59f1078 	ldr	r1, [pc, #120]	; 47ad34 <_ZN20AmbulanceSideMissionC1Ev+0x88>
  47acb8:	e59f2078 	ldr	r2, [pc, #120]	; 47ad38 <_ZN20AmbulanceSideMissionC1Ev+0x8c>
  47acbc:	e08f3003 	add	r3, pc, r3
  47acc0:	e92d4070 	push	{r4, r5, r6, lr}
  47acc4:	edc07a04 	fsts	s15, [r0, #16]
  47acc8:	e7931001 	ldr	r1, [r3, r1]
  47accc:	e7932002 	ldr	r2, [r3, r2]
  47acd0:	e1a04000 	mov	r4, r0
  47acd4:	e3a05000 	mov	r5, #0	; 0x0
  47acd8:	e281100c 	add	r1, r1, #12	; 0xc
  47acdc:	e2822008 	add	r2, r2, #8	; 0x8
  47ace0:	e8800024 	stm	r0, {r2, r5}
  47ace4:	e5801024 	str	r1, [r0, #36]
  47ace8:	e5805008 	str	r5, [r0, #8]
  47acec:	e580500c 	str	r5, [r0, #12]
  47acf0:	e5805014 	str	r5, [r0, #20]
  47acf4:	e5805018 	str	r5, [r0, #24]
  47acf8:	e5c0501c 	strb	r5, [r0, #28]
  47acfc:	e5805020 	str	r5, [r0, #32]
  47ad00:	e580502c 	str	r5, [r0, #44]
  47ad04:	e5805030 	str	r5, [r0, #48]
  47ad08:	e5805034 	str	r5, [r0, #52]
  47ad0c:	eb00053c 	bl	47c204 <_ZN11SideMission4initEv>
  47ad10:	e5c4501c 	strb	r5, [r4, #28]
  47ad14:	e5845028 	str	r5, [r4, #40]
  47ad18:	e3a00065 	mov	r0, #101	; 0x65
  47ad1c:	e284102c 	add	r1, r4, #44	; 0x2c
  47ad20:	eb0002af 	bl	47b7e4 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>
  47ad24:	e1a00004 	mov	r0, r4
  47ad28:	e8bd8070 	pop	{r4, r5, r6, pc}
  47ad2c:	00000000 	.word	0x00000000
  47ad30:	00a0a7e8 	.word	0x00a0a7e8
  47ad34:	000041b8 	.word	0x000041b8
  47ad38:	00000cd8 	.word	0x00000cd8

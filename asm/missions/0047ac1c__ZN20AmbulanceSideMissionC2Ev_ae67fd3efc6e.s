/* _ZN20AmbulanceSideMissionC2Ev
 * AmbulanceSideMission::AmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10611
 * Address: 0x0047ac1c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10611
 * Status: analysis listing
 */

0047ac1c <_ZN20AmbulanceSideMissionC2Ev>:
  47ac1c:	e59f307c 	ldr	r3, [pc, #124]	; 47aca0 <_ZN20AmbulanceSideMissionC2Ev+0x84>
  47ac20:	eddf7a1d 	flds	s15, [pc, #116]
  47ac24:	e59f1078 	ldr	r1, [pc, #120]	; 47aca4 <_ZN20AmbulanceSideMissionC2Ev+0x88>
  47ac28:	e59f2078 	ldr	r2, [pc, #120]	; 47aca8 <_ZN20AmbulanceSideMissionC2Ev+0x8c>
  47ac2c:	e08f3003 	add	r3, pc, r3
  47ac30:	e92d4070 	push	{r4, r5, r6, lr}
  47ac34:	edc07a04 	fsts	s15, [r0, #16]
  47ac38:	e7931001 	ldr	r1, [r3, r1]
  47ac3c:	e7932002 	ldr	r2, [r3, r2]
  47ac40:	e1a04000 	mov	r4, r0
  47ac44:	e3a05000 	mov	r5, #0	; 0x0
  47ac48:	e281100c 	add	r1, r1, #12	; 0xc
  47ac4c:	e2822008 	add	r2, r2, #8	; 0x8
  47ac50:	e8800024 	stm	r0, {r2, r5}
  47ac54:	e5801024 	str	r1, [r0, #36]
  47ac58:	e5805008 	str	r5, [r0, #8]
  47ac5c:	e580500c 	str	r5, [r0, #12]
  47ac60:	e5805014 	str	r5, [r0, #20]
  47ac64:	e5805018 	str	r5, [r0, #24]
  47ac68:	e5c0501c 	strb	r5, [r0, #28]
  47ac6c:	e5805020 	str	r5, [r0, #32]
  47ac70:	e580502c 	str	r5, [r0, #44]
  47ac74:	e5805030 	str	r5, [r0, #48]
  47ac78:	e5805034 	str	r5, [r0, #52]
  47ac7c:	eb000560 	bl	47c204 <_ZN11SideMission4initEv>
  47ac80:	e5c4501c 	strb	r5, [r4, #28]
  47ac84:	e5845028 	str	r5, [r4, #40]
  47ac88:	e3a00065 	mov	r0, #101	; 0x65
  47ac8c:	e284102c 	add	r1, r4, #44	; 0x2c
  47ac90:	eb0002d3 	bl	47b7e4 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>
  47ac94:	e1a00004 	mov	r0, r4
  47ac98:	e8bd8070 	pop	{r4, r5, r6, pc}
  47ac9c:	00000000 	.word	0x00000000
  47aca0:	00a0a878 	.word	0x00a0a878
  47aca4:	000041b8 	.word	0x000041b8
  47aca8:	00000cd8 	.word	0x00000cd8

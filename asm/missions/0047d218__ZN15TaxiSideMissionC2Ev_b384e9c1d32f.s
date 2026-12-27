/* _ZN15TaxiSideMissionC2Ev
 * TaxiSideMission::TaxiSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10283
 * Address: 0x0047d218  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10283
 * Status: analysis listing
 */

0047d218 <_ZN15TaxiSideMissionC2Ev>:
  47d218:	e59f3068 	ldr	r3, [pc, #104]	; 47d288 <_ZN15TaxiSideMissionC2Ev+0x70>
  47d21c:	eddf7a18 	flds	s15, [pc, #96]
  47d220:	e59f1064 	ldr	r1, [pc, #100]	; 47d28c <_ZN15TaxiSideMissionC2Ev+0x74>
  47d224:	e59f2064 	ldr	r2, [pc, #100]	; 47d290 <_ZN15TaxiSideMissionC2Ev+0x78>
  47d228:	e08f3003 	add	r3, pc, r3
  47d22c:	e92d4070 	push	{r4, r5, r6, lr}
  47d230:	edc07a04 	fsts	s15, [r0, #16]
  47d234:	e7931001 	ldr	r1, [r3, r1]
  47d238:	e7932002 	ldr	r2, [r3, r2]
  47d23c:	e1a04000 	mov	r4, r0
  47d240:	e3a05000 	mov	r5, #0	; 0x0
  47d244:	e281100c 	add	r1, r1, #12	; 0xc
  47d248:	e5805004 	str	r5, [r0, #4]
  47d24c:	e2822008 	add	r2, r2, #8	; 0x8
  47d250:	e5801024 	str	r1, [r0, #36]
  47d254:	e5802000 	str	r2, [r0]
  47d258:	e5805008 	str	r5, [r0, #8]
  47d25c:	e580500c 	str	r5, [r0, #12]
  47d260:	e5805014 	str	r5, [r0, #20]
  47d264:	e5805018 	str	r5, [r0, #24]
  47d268:	e5c0501c 	strb	r5, [r0, #28]
  47d26c:	e5805020 	str	r5, [r0, #32]
  47d270:	ebfffbe3 	bl	47c204 <_ZN11SideMission4initEv>
  47d274:	e5c4501c 	strb	r5, [r4, #28]
  47d278:	e5845028 	str	r5, [r4, #40]
  47d27c:	e1a00004 	mov	r0, r4
  47d280:	e8bd8070 	pop	{r4, r5, r6, pc}
  47d284:	00000000 	.word	0x00000000
  47d288:	00a0827c 	.word	0x00a0827c
  47d28c:	000041b8 	.word	0x000041b8
  47d290:	0000263c 	.word	0x0000263c

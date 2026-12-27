/* _ZN22RandomEncounterManagerC1Ev
 * RandomEncounterManager::RandomEncounterManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13737
 * Address: 0x004816c8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 13737
 * Status: analysis listing
 */

004816c8 <_ZN22RandomEncounterManagerC1Ev>:
  4816c8:	e59f103c 	ldr	r1, [pc, #60]	; 48170c <_ZN22RandomEncounterManagerC1Ev+0x44>
  4816cc:	e3a02000 	mov	r2, #0	; 0x0
  4816d0:	e59fc038 	ldr	ip, [pc, #56]	; 481710 <_ZN22RandomEncounterManagerC1Ev+0x48>
  4816d4:	e08f1001 	add	r1, pc, r1
  4816d8:	e5802028 	str	r2, [r0, #40]
  4816dc:	e5802004 	str	r2, [r0, #4]
  4816e0:	e791c00c 	ldr	ip, [r1, ip]
  4816e4:	e5c02010 	strb	r2, [r0, #16]
  4816e8:	e28cc008 	add	ip, ip, #8	; 0x8
  4816ec:	e5c02011 	strb	r2, [r0, #17]
  4816f0:	e580c000 	str	ip, [r0]
  4816f4:	e5802014 	str	r2, [r0, #20]
  4816f8:	e5802018 	str	r2, [r0, #24]
  4816fc:	e580201c 	str	r2, [r0, #28]
  481700:	e5802020 	str	r2, [r0, #32]
  481704:	e5802024 	str	r2, [r0, #36]
  481708:	e12fff1e 	bx	lr
  48170c:	00a03dd0 	.word	0x00a03dd0
  481710:	000017f4 	.word	0x000017f4

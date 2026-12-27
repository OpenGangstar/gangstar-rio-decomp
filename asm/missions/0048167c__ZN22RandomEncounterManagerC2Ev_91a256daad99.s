/* _ZN22RandomEncounterManagerC2Ev
 * RandomEncounterManager::RandomEncounterManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1914
 * Address: 0x0048167c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 1914
 * Status: analysis listing
 */

0048167c <_ZN22RandomEncounterManagerC2Ev>:
  48167c:	e59f103c 	ldr	r1, [pc, #60]	; 4816c0 <_ZN22RandomEncounterManagerC2Ev+0x44>
  481680:	e3a02000 	mov	r2, #0	; 0x0
  481684:	e59fc038 	ldr	ip, [pc, #56]	; 4816c4 <_ZN22RandomEncounterManagerC2Ev+0x48>
  481688:	e08f1001 	add	r1, pc, r1
  48168c:	e5802028 	str	r2, [r0, #40]
  481690:	e5802004 	str	r2, [r0, #4]
  481694:	e791c00c 	ldr	ip, [r1, ip]
  481698:	e5c02010 	strb	r2, [r0, #16]
  48169c:	e28cc008 	add	ip, ip, #8	; 0x8
  4816a0:	e5c02011 	strb	r2, [r0, #17]
  4816a4:	e580c000 	str	ip, [r0]
  4816a8:	e5802014 	str	r2, [r0, #20]
  4816ac:	e5802018 	str	r2, [r0, #24]
  4816b0:	e580201c 	str	r2, [r0, #28]
  4816b4:	e5802020 	str	r2, [r0, #32]
  4816b8:	e5802024 	str	r2, [r0, #36]
  4816bc:	e12fff1e 	bx	lr
  4816c0:	00a03e1c 	.word	0x00a03e1c
  4816c4:	000017f4 	.word	0x000017f4

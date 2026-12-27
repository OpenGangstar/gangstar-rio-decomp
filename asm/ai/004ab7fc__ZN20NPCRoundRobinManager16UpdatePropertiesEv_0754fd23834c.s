/* _ZN20NPCRoundRobinManager16UpdatePropertiesEv
 * NPCRoundRobinManager::UpdateProperties()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2919
 * Address: 0x004ab7fc  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 2919
 * Status: analysis listing
 */

004ab7fc <_ZN20NPCRoundRobinManager16UpdatePropertiesEv>:
  4ab7fc:	e59f3050 	ldr	r3, [pc, #80]	; 4ab854 <_ZN20NPCRoundRobinManager16UpdatePropertiesEv+0x58>
  4ab800:	e3a01001 	mov	r1, #1	; 0x1
  4ab804:	e59f204c 	ldr	r2, [pc, #76]	; 4ab858 <_ZN20NPCRoundRobinManager16UpdatePropertiesEv+0x5c>
  4ab808:	e59f004c 	ldr	r0, [pc, #76]	; 4ab85c <_ZN20NPCRoundRobinManager16UpdatePropertiesEv+0x60>
  4ab80c:	e08f3003 	add	r3, pc, r3
  4ab810:	e59fc048 	ldr	ip, [pc, #72]	; 4ab860 <_ZN20NPCRoundRobinManager16UpdatePropertiesEv+0x64>
  4ab814:	e7932002 	ldr	r2, [r3, r2]
  4ab818:	e7930000 	ldr	r0, [r3, r0]
  4ab81c:	e793c00c 	ldr	ip, [r3, ip]
  4ab820:	e5922000 	ldr	r2, [r2]
  4ab824:	e5c01000 	strb	r1, [r0]
  4ab828:	e5cc1000 	strb	r1, [ip]
  4ab82c:	e59f1030 	ldr	r1, [pc, #48]	; 4ab864 <_ZN20NPCRoundRobinManager16UpdatePropertiesEv+0x68>
  4ab830:	e59200bc 	ldr	r0, [r2, #188]
  4ab834:	e7931001 	ldr	r1, [r3, r1]
  4ab838:	e5810000 	str	r0, [r1]
  4ab83c:	edd27a2e 	flds	s15, [r2, #184]
  4ab840:	eef87ae7 	fsitos	s15, s15
  4ab844:	e59f201c 	ldr	r2, [pc, #28]	; 4ab868 <_ZN20NPCRoundRobinManager16UpdatePropertiesEv+0x6c>
  4ab848:	e7933002 	ldr	r3, [r3, r2]
  4ab84c:	edc37a00 	fsts	s15, [r3]
  4ab850:	e12fff1e 	bx	lr
  4ab854:	009d9c98 	.word	0x009d9c98
  4ab858:	000019f8 	.word	0x000019f8
  4ab85c:	00003cac 	.word	0x00003cac
  4ab860:	00000fa0 	.word	0x00000fa0
  4ab864:	000037a4 	.word	0x000037a4
  4ab868:	00002a8c 	.word	0x00002a8c

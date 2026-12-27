/* _ZN18SideMissionManager11initMissionEv
 * SideMissionManager::initMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22761
 * Address: 0x0047cf5c  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 22761
 * Status: analysis listing
 */

0047cf5c <_ZN18SideMissionManager11initMissionEv>:
  47cf5c:	e92d4010 	push	{r4, lr}
  47cf60:	e59f4094 	ldr	r4, [pc, #148]	; 47cffc <_ZN18SideMissionManager11initMissionEv+0xa0>
  47cf64:	e59f3094 	ldr	r3, [pc, #148]	; 47d000 <_ZN18SideMissionManager11initMissionEv+0xa4>
  47cf68:	e08f4004 	add	r4, pc, r4
  47cf6c:	e7943003 	ldr	r3, [r4, r3]
  47cf70:	e5933000 	ldr	r3, [r3]
  47cf74:	e1a00003 	mov	r0, r3
  47cf78:	e5933000 	ldr	r3, [r3]
  47cf7c:	e1a0e00f 	mov	lr, pc
  47cf80:	e593f140 	ldr	pc, [r3, #320]
  47cf84:	e3500000 	cmp	r0, #0	; 0x0
  47cf88:	08bd8010 	popeq	{r4, pc}
  47cf8c:	e5903050 	ldr	r3, [r0, #80]
  47cf90:	e3530f65 	cmp	r3, #404	; 0x194
  47cf94:	0a000011 	beq	47cfe0 <_ZN18SideMissionManager11initMissionEv+0x84>
  47cf98:	e3530e1f 	cmp	r3, #496	; 0x1f0
  47cf9c:	0a000008 	beq	47cfc4 <_ZN18SideMissionManager11initMissionEv+0x68>
  47cfa0:	e353000b 	cmp	r3, #11	; 0xb
  47cfa4:	18bd8010 	popne	{r4, pc}
  47cfa8:	e59f3054 	ldr	r3, [pc, #84]	; 47d004 <_ZN18SideMissionManager11initMissionEv+0xa8>
  47cfac:	e7942003 	ldr	r2, [r4, r3]
  47cfb0:	e59f3050 	ldr	r3, [pc, #80]	; 47d008 <_ZN18SideMissionManager11initMissionEv+0xac>
  47cfb4:	e5922000 	ldr	r2, [r2]
  47cfb8:	e7943003 	ldr	r3, [r4, r3]
  47cfbc:	e5832000 	str	r2, [r3]
  47cfc0:	e8bd8010 	pop	{r4, pc}
  47cfc4:	e59f3040 	ldr	r3, [pc, #64]	; 47d00c <_ZN18SideMissionManager11initMissionEv+0xb0>
  47cfc8:	e7942003 	ldr	r2, [r4, r3]
  47cfcc:	e59f3034 	ldr	r3, [pc, #52]	; 47d008 <_ZN18SideMissionManager11initMissionEv+0xac>
  47cfd0:	e5922000 	ldr	r2, [r2]
  47cfd4:	e7943003 	ldr	r3, [r4, r3]
  47cfd8:	e5832000 	str	r2, [r3]
  47cfdc:	e8bd8010 	pop	{r4, pc}
  47cfe0:	e59f3028 	ldr	r3, [pc, #40]	; 47d010 <_ZN18SideMissionManager11initMissionEv+0xb4>
  47cfe4:	e7942003 	ldr	r2, [r4, r3]
  47cfe8:	e59f3018 	ldr	r3, [pc, #24]	; 47d008 <_ZN18SideMissionManager11initMissionEv+0xac>
  47cfec:	e5922000 	ldr	r2, [r2]
  47cff0:	e7943003 	ldr	r3, [r4, r3]
  47cff4:	e5832000 	str	r2, [r3]
  47cff8:	e8bd8010 	pop	{r4, pc}
  47cffc:	00a0853c 	.word	0x00a0853c
  47d000:	00003748 	.word	0x00003748
  47d004:	00003be8 	.word	0x00003be8
  47d008:	00002638 	.word	0x00002638
  47d00c:	000007a4 	.word	0x000007a4
  47d010:	00003274 	.word	0x00003274

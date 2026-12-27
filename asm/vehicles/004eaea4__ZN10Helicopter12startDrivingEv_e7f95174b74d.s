/* _ZN10Helicopter12startDrivingEv
 * Helicopter::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2238
 * Address: 0x004eaea4  Size: 0x250
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 2238
 * Status: analysis listing
 */

004eaea4 <_ZN10Helicopter12startDrivingEv>:
  4eaea4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4eaea8:	e59f4224 	ldr	r4, [pc, #548]	; 4eb0d4 <_ZN10Helicopter12startDrivingEv+0x230>
  4eaeac:	e59f3224 	ldr	r3, [pc, #548]	; 4eb0d8 <_ZN10Helicopter12startDrivingEv+0x234>
  4eaeb0:	e3a0a001 	mov	sl, #1	; 0x1
  4eaeb4:	e08f4004 	add	r4, pc, r4
  4eaeb8:	e580a838 	str	sl, [r0, #2104]
  4eaebc:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  4eaec0:	e1a05000 	mov	r5, r0
  4eaec4:	e7946003 	ldr	r6, [r4, r3]
  4eaec8:	e5968000 	ldr	r8, [r6]
  4eaecc:	e3580000 	cmp	r8, #0	; 0x0
  4eaed0:	0a000054 	beq	4eb028 <_ZN10Helicopter12startDrivingEv+0x184>
  4eaed4:	e2856e86 	add	r6, r5, #2144	; 0x860
  4eaed8:	e1a00008 	mov	r0, r8
  4eaedc:	e2866008 	add	r6, r6, #8	; 0x8
  4eaee0:	e1a01006 	mov	r1, r6
  4eaee4:	eb015d3d 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4eaee8:	e3500000 	cmp	r0, #0	; 0x0
  4eaeec:	0a00001f 	beq	4eaf70 <_ZN10Helicopter12startDrivingEv+0xcc>
  4eaef0:	ebfa978e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4eaef4:	e1a01006 	mov	r1, r6
  4eaef8:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  4eaefc:	e28d6030 	add	r6, sp, #48	; 0x30
  4eaf00:	eb01596f 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4eaf04:	ebfa9789 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4eaf08:	eef67a00 	fconsts	s15, #96
  4eaf0c:	e59f21c8 	ldr	r2, [pc, #456]	; 4eb0dc <_ZN10Helicopter12startDrivingEv+0x238>
  4eaf10:	e3a03000 	mov	r3, #0	; 0x0
  4eaf14:	e08f2002 	add	r2, pc, r2
  4eaf18:	edcd7a00 	fsts	s15, [sp]
  4eaf1c:	e1a01000 	mov	r1, r0
  4eaf20:	e1a00006 	mov	r0, r6
  4eaf24:	eb00c8a1 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4eaf28:	e2850d21 	add	r0, r5, #2112	; 0x840
  4eaf2c:	e1a01006 	mov	r1, r6
  4eaf30:	eb10b693 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4eaf34:	e1a00006 	mov	r0, r6
  4eaf38:	eb10b62e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4eaf3c:	ebfdd7d6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4eaf40:	e5903000 	ldr	r3, [r0]
  4eaf44:	e3130001 	tst	r3, #1	; 0x1
  4eaf48:	0a000004 	beq	4eaf60 <_ZN10Helicopter12startDrivingEv+0xbc>
  4eaf4c:	e59f318c 	ldr	r3, [pc, #396]	; 4eb0e0 <_ZN10Helicopter12startDrivingEv+0x23c>
  4eaf50:	e7946003 	ldr	r6, [r4, r3]
  4eaf54:	e5d63000 	ldrb	r3, [r6]
  4eaf58:	e3530000 	cmp	r3, #0	; 0x0
  4eaf5c:	0a000019 	beq	4eafc8 <_ZN10Helicopter12startDrivingEv+0x124>
  4eaf60:	e1a00005 	mov	r0, r5
  4eaf64:	eb04d2ab 	bl	61fa18 <_ZN7Vehicle12startDrivingEv>
  4eaf68:	e28dd05c 	add	sp, sp, #92	; 0x5c
  4eaf6c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4eaf70:	e2856d21 	add	r6, r5, #2112	; 0x840
  4eaf74:	ebfa976d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4eaf78:	e1a01006 	mov	r1, r6
  4eaf7c:	eb015d17 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4eaf80:	e2508000 	subs	r8, r0, #0	; 0x0
  4eaf84:	1affffec 	bne	4eaf3c <_ZN10Helicopter12startDrivingEv+0x98>
  4eaf88:	ebfa9768 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4eaf8c:	e59f2150 	ldr	r2, [pc, #336]	; 4eb0e4 <_ZN10Helicopter12startDrivingEv+0x240>
  4eaf90:	e28d7008 	add	r7, sp, #8	; 0x8
  4eaf94:	e1a03008 	mov	r3, r8
  4eaf98:	e08f2002 	add	r2, pc, r2
  4eaf9c:	eddf7a4b 	flds	s15, [pc, #300]
  4eafa0:	edcd7a00 	fsts	s15, [sp]
  4eafa4:	e1a01000 	mov	r1, r0
  4eafa8:	e1a00007 	mov	r0, r7
  4eafac:	eb00c87f 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4eafb0:	e1a00006 	mov	r0, r6
  4eafb4:	e1a01007 	mov	r1, r7
  4eafb8:	eb10b671 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4eafbc:	e1a00007 	mov	r0, r7
  4eafc0:	eb10b60c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4eafc4:	eaffffdc 	b	4eaf3c <_ZN10Helicopter12startDrivingEv+0x98>
  4eafc8:	ebfa9714 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4eafcc:	eb01ae4e 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4eafd0:	e2507000 	subs	r7, r0, #0	; 0x0
  4eafd4:	1affffe1 	bne	4eaf60 <_ZN10Helicopter12startDrivingEv+0xbc>
  4eafd8:	e3a03001 	mov	r3, #1	; 0x1
  4eafdc:	e5c63000 	strb	r3, [r6]
  4eafe0:	ebfa9689 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4eafe4:	e5903004 	ldr	r3, [r0, #4]
  4eafe8:	e3530000 	cmp	r3, #0	; 0x0
  4eafec:	0affffdb 	beq	4eaf60 <_ZN10Helicopter12startDrivingEv+0xbc>
  4eaff0:	e59f30f0 	ldr	r3, [pc, #240]	; 4eb0e8 <_ZN10Helicopter12startDrivingEv+0x244>
  4eaff4:	e7943003 	ldr	r3, [r4, r3]
  4eaff8:	e5930000 	ldr	r0, [r3]
  4eaffc:	ebfa9a4b 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  4eb000:	e3500000 	cmp	r0, #0	; 0x0
  4eb004:	1a000020 	bne	4eb08c <_ZN10Helicopter12startDrivingEv+0x1e8>
  4eb008:	e59f60dc 	ldr	r6, [pc, #220]	; 4eb0ec <_ZN10Helicopter12startDrivingEv+0x248>
  4eb00c:	e7943006 	ldr	r3, [r4, r6]
  4eb010:	e5d37000 	ldrb	r7, [r3]
  4eb014:	e3570000 	cmp	r7, #0	; 0x0
  4eb018:	0a00000f 	beq	4eb05c <_ZN10Helicopter12startDrivingEv+0x1b8>
  4eb01c:	e3a02000 	mov	r2, #0	; 0x0
  4eb020:	e5c32000 	strb	r2, [r3]
  4eb024:	eaffffcd 	b	4eaf60 <_ZN10Helicopter12startDrivingEv+0xbc>
  4eb028:	eb1095aa 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4eb02c:	e59f10bc 	ldr	r1, [pc, #188]	; 4eb0f0 <_ZN10Helicopter12startDrivingEv+0x24c>
  4eb030:	e1a0300a 	mov	r3, sl
  4eb034:	e30021df 	movw	r2, #479	; 0x1df
  4eb038:	e08f1001 	add	r1, pc, r1
  4eb03c:	e1a07000 	mov	r7, r0
  4eb040:	e3a00f56 	mov	r0, #344	; 0x158
  4eb044:	ebfa8498 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4eb048:	e1a01007 	mov	r1, r7
  4eb04c:	e1a08000 	mov	r8, r0
  4eb050:	eb01556e 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4eb054:	e5868000 	str	r8, [r6]
  4eb058:	eaffff9d 	b	4eaed4 <_ZN10Helicopter12startDrivingEv+0x30>
  4eb05c:	ebfa28b6 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  4eb060:	ebfa28e5 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  4eb064:	e2508000 	subs	r8, r0, #0	; 0x0
  4eb068:	0a000010 	beq	4eb0b0 <_ZN10Helicopter12startDrivingEv+0x20c>
  4eb06c:	ebfa9666 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4eb070:	e1a03007 	mov	r3, r7
  4eb074:	e303110c 	movw	r1, #12556	; 0x310c
  4eb078:	e3032259 	movw	r2, #12889	; 0x3259
  4eb07c:	e5900004 	ldr	r0, [r0, #4]
  4eb080:	eb034c86 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4eb084:	e7943006 	ldr	r3, [r4, r6]
  4eb088:	eaffffe3 	b	4eb01c <_ZN10Helicopter12startDrivingEv+0x178>
  4eb08c:	ebfa965e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4eb090:	e59f6054 	ldr	r6, [pc, #84]	; 4eb0ec <_ZN10Helicopter12startDrivingEv+0x248>
  4eb094:	e1a03007 	mov	r3, r7
  4eb098:	e303110c 	movw	r1, #12556	; 0x310c
  4eb09c:	e3032275 	movw	r2, #12917	; 0x3275
  4eb0a0:	e5900004 	ldr	r0, [r0, #4]
  4eb0a4:	eb034c7d 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4eb0a8:	e7943006 	ldr	r3, [r4, r6]
  4eb0ac:	eaffffda 	b	4eb01c <_ZN10Helicopter12startDrivingEv+0x178>
  4eb0b0:	ebfa9655 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4eb0b4:	e1a03008 	mov	r3, r8
  4eb0b8:	e303110c 	movw	r1, #12556	; 0x310c
  4eb0bc:	e303210d 	movw	r2, #12557	; 0x310d
  4eb0c0:	e5900004 	ldr	r0, [r0, #4]
  4eb0c4:	eb034c75 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4eb0c8:	e7943006 	ldr	r3, [r4, r6]
  4eb0cc:	eaffffd2 	b	4eb01c <_ZN10Helicopter12startDrivingEv+0x178>
  4eb0d0:	00000000 	.word	0x00000000
  4eb0d4:	0099a5f0 	.word	0x0099a5f0
  4eb0d8:	00001ad4 	.word	0x00001ad4
  4eb0dc:	00858b04 	.word	0x00858b04
  4eb0e0:	0000086c 	.word	0x0000086c
  4eb0e4:	00858a80 	.word	0x00858a80
  4eb0e8:	000047e0 	.word	0x000047e0
  4eb0ec:	00003f24 	.word	0x00003f24
  4eb0f0:	0083ef00 	.word	0x0083ef00

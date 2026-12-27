/* _ZN12StoryManager10recordKillEv
 * StoryManager::recordKill()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33142
 * Address: 0x004630a0  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 33142
 * Status: analysis listing
 */

004630a0 <_ZN12StoryManager10recordKillEv>:
  4630a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4630a4:	e59f4144 	ldr	r4, [pc, #324]	; 4631f0 <_ZN12StoryManager10recordKillEv+0x150>
  4630a8:	e59f1144 	ldr	r1, [pc, #324]	; 4631f4 <_ZN12StoryManager10recordKillEv+0x154>
  4630ac:	e3073abc 	movw	r3, #31420	; 0x7abc
  4630b0:	e59f7140 	ldr	r7, [pc, #320]	; 4631f8 <_ZN12StoryManager10recordKillEv+0x158>
  4630b4:	e08f4004 	add	r4, pc, r4
  4630b8:	e24ddf42 	sub	sp, sp, #264	; 0x108
  4630bc:	e3403001 	movt	r3, #1	; 0x1
  4630c0:	e794a001 	ldr	sl, [r4, r1]
  4630c4:	e1a05000 	mov	r5, r0
  4630c8:	e7942007 	ldr	r2, [r4, r7]
  4630cc:	e5921000 	ldr	r1, [r2]
  4630d0:	e59a2000 	ldr	r2, [sl]
  4630d4:	e58d1104 	str	r1, [sp, #260]
  4630d8:	e7923003 	ldr	r3, [r2, r3]
  4630dc:	e593301c 	ldr	r3, [r3, #28]
  4630e0:	e1a00003 	mov	r0, r3
  4630e4:	e5933000 	ldr	r3, [r3]
  4630e8:	e1a0e00f 	mov	lr, pc
  4630ec:	e593f00c 	ldr	pc, [r3, #12]
  4630f0:	e5952084 	ldr	r2, [r5, #132]
  4630f4:	e3013387 	movw	r3, #4999	; 0x1387
  4630f8:	e0622000 	rsb	r2, r2, r0
  4630fc:	e1a06000 	mov	r6, r0
  463100:	e1520003 	cmp	r2, r3
  463104:	8a00002c 	bhi	4631bc <_ZN12StoryManager10recordKillEv+0x11c>
  463108:	e5953088 	ldr	r3, [r5, #136]
  46310c:	e2833001 	add	r3, r3, #1	; 0x1
  463110:	e5853088 	str	r3, [r5, #136]
  463114:	e3530001 	cmp	r3, #1	; 0x1
  463118:	da00001f 	ble	46319c <_ZN12StoryManager10recordKillEv+0xfc>
  46311c:	e59f30d8 	ldr	r3, [pc, #216]	; 4631fc <_ZN12StoryManager10recordKillEv+0x15c>
  463120:	e28d8004 	add	r8, sp, #4	; 0x4
  463124:	e7943003 	ldr	r3, [r4, r3]
  463128:	e5939000 	ldr	r9, [r3]
  46312c:	e1a00009 	mov	r0, r9
  463130:	eb015165 	bl	4b76cc <_ZN6Player13getReputationEv>
  463134:	e2801007 	add	r1, r0, #7	; 0x7
  463138:	e1a00009 	mov	r0, r9
  46313c:	eb015167 	bl	4b76e0 <_ZN6Player13setReputationEi>
  463140:	e59a2000 	ldr	r2, [sl]
  463144:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  463148:	e303121c 	movw	r1, #12828	; 0x321c
  46314c:	e3403001 	movt	r3, #1	; 0x1
  463150:	e7920003 	ldr	r0, [r2, r3]
  463154:	eb0304fb 	bl	524548 <_ZNK13StringManager9getStringEi>
  463158:	e5952088 	ldr	r2, [r5, #136]
  46315c:	e0623182 	rsb	r3, r2, r2, lsl #3
  463160:	e1a01000 	mov	r1, r0
  463164:	e1a00008 	mov	r0, r8
  463168:	ebfc3827 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  46316c:	ebfcb626 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  463170:	e5903004 	ldr	r3, [r0, #4]
  463174:	e3530000 	cmp	r3, #0	; 0x0
  463178:	0a000003 	beq	46318c <_ZN12StoryManager10recordKillEv+0xec>
  46317c:	ebfcb622 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  463180:	e1a01008 	mov	r1, r8
  463184:	e5900004 	ldr	r0, [r0, #4]
  463188:	eb05694e 	bl	5bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>
  46318c:	e59f306c 	ldr	r3, [pc, #108]	; 463200 <_ZN12StoryManager10recordKillEv+0x160>
  463190:	e5951088 	ldr	r1, [r5, #136]
  463194:	e7940003 	ldr	r0, [r4, r3]
  463198:	ebffee15 	bl	45e9f4 <_ZN18AchievementManager16recordKillStreakEi>
  46319c:	e7943007 	ldr	r3, [r4, r7]
  4631a0:	e5856084 	str	r6, [r5, #132]
  4631a4:	e59d2104 	ldr	r2, [sp, #260]
  4631a8:	e5933000 	ldr	r3, [r3]
  4631ac:	e1520003 	cmp	r2, r3
  4631b0:	1a00000d 	bne	4631ec <_ZN12StoryManager10recordKillEv+0x14c>
  4631b4:	e28ddf42 	add	sp, sp, #264	; 0x108
  4631b8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4631bc:	e3a03001 	mov	r3, #1	; 0x1
  4631c0:	e5853088 	str	r3, [r5, #136]
  4631c4:	ebfcb610 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4631c8:	e5903004 	ldr	r3, [r0, #4]
  4631cc:	e3530000 	cmp	r3, #0	; 0x0
  4631d0:	0afffff1 	beq	46319c <_ZN12StoryManager10recordKillEv+0xfc>
  4631d4:	ebfcb60c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4631d8:	e59f1024 	ldr	r1, [pc, #36]	; 463204 <_ZN12StoryManager10recordKillEv+0x164>
  4631dc:	e08f1001 	add	r1, pc, r1
  4631e0:	e5900004 	ldr	r0, [r0, #4]
  4631e4:	eb056937 	bl	5bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>
  4631e8:	eaffffeb 	b	46319c <_ZN12StoryManager10recordKillEv+0xfc>
  4631ec:	ebfc360e 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4631f0:	00a223f0 	.word	0x00a223f0
  4631f4:	000047e0 	.word	0x000047e0
  4631f8:	00004038 	.word	0x00004038
  4631fc:	00003748 	.word	0x00003748
  463200:	00001670 	.word	0x00001670
  463204:	00911308 	.word	0x00911308

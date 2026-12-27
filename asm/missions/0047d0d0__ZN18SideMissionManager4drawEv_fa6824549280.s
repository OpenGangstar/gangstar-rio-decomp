/* _ZN18SideMissionManager4drawEv
 * SideMissionManager::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2463
 * Address: 0x0047d0d0  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 2463
 * Status: analysis listing
 */

0047d0d0 <_ZN18SideMissionManager4drawEv>:
  47d0d0:	e59f3114 	ldr	r3, [pc, #276]	; 47d1ec <_ZN18SideMissionManager4drawEv+0x11c>
  47d0d4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47d0d8:	e79f4003 	ldr	r4, [pc, r3]
  47d0dc:	e24dd008 	sub	sp, sp, #8	; 0x8
  47d0e0:	e5943000 	ldr	r3, [r4]
  47d0e4:	e3530000 	cmp	r3, #0	; 0x0
  47d0e8:	0a000007 	beq	47d10c <_ZN18SideMissionManager4drawEv+0x3c>
  47d0ec:	ebff8f6a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  47d0f0:	e5900004 	ldr	r0, [r0, #4]
  47d0f4:	eb053f67 	bl	5cce98 <_ZNK7Mission8getStateEv>
  47d0f8:	e3500005 	cmp	r0, #5	; 0x5
  47d0fc:	0a000002 	beq	47d10c <_ZN18SideMissionManager4drawEv+0x3c>
  47d100:	ebffffdc 	bl	47d078 <_ZN18SideMissionManager15isInSideMissionEv>
  47d104:	e3500000 	cmp	r0, #0	; 0x0
  47d108:	1a000001 	bne	47d114 <_ZN18SideMissionManager4drawEv+0x44>
  47d10c:	e28dd008 	add	sp, sp, #8	; 0x8
  47d110:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47d114:	e5940000 	ldr	r0, [r4]
  47d118:	ebfffdc1 	bl	47c824 <_ZN11SideMission8getTimerEv>
  47d11c:	e1a04000 	mov	r4, r0
  47d120:	ebfc4e39 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47d124:	e5903004 	ldr	r3, [r0, #4]
  47d128:	e3530000 	cmp	r3, #0	; 0x0
  47d12c:	0afffff6 	beq	47d10c <_ZN18SideMissionManager4drawEv+0x3c>
  47d130:	e3540000 	cmp	r4, #0	; 0x0
  47d134:	ba000004 	blt	47d14c <_ZN18SideMissionManager4drawEv+0x7c>
  47d138:	e59f30b0 	ldr	r3, [pc, #176]	; 47d1f0 <_ZN18SideMissionManager4drawEv+0x120>
  47d13c:	e79f3003 	ldr	r3, [pc, r3]
  47d140:	e5d33000 	ldrb	r3, [r3]
  47d144:	e3530000 	cmp	r3, #0	; 0x0
  47d148:	0a000008 	beq	47d170 <_ZN18SideMissionManager4drawEv+0xa0>
  47d14c:	ebfc4e2e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47d150:	e3a0c000 	mov	ip, #0	; 0x0
  47d154:	e1a0100c 	mov	r1, ip
  47d158:	e1a0200c 	mov	r2, ip
  47d15c:	e1a0300c 	mov	r3, ip
  47d160:	e5900004 	ldr	r0, [r0, #4]
  47d164:	e58dc000 	str	ip, [sp]
  47d168:	eb050098 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47d16c:	eaffffe6 	b	47d10c <_ZN18SideMissionManager4drawEv+0x3c>
  47d170:	ebfc4e25 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47d174:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  47d178:	e3413062 	movt	r3, #4194	; 0x1062
  47d17c:	e30bc273 	movw	ip, #45683	; 0xb273
  47d180:	e344c5e7 	movt	ip, #17895	; 0x45e7
  47d184:	e1a02fc4 	asr	r2, r4, #31
  47d188:	e0c31493 	smull	r1, r3, r3, r4
  47d18c:	e308e889 	movw	lr, #34953	; 0x8889
  47d190:	e0c7649c 	smull	r6, r7, ip, r4
  47d194:	e3a0cffa 	mov	ip, #1000	; 0x3e8
  47d198:	e348e888 	movt	lr, #34952	; 0x8888
  47d19c:	e3065667 	movw	r5, #26215	; 0x6667
  47d1a0:	e0623343 	rsb	r3, r2, r3, asr #6
  47d1a4:	e3465666 	movt	r5, #26214	; 0x6666
  47d1a8:	e3a01001 	mov	r1, #1	; 0x1
  47d1ac:	e06c439c 	mls	ip, ip, r3, r4
  47d1b0:	e1a06fc3 	asr	r6, r3, #31
  47d1b4:	e0c4839e 	smull	r8, r4, lr, r3
  47d1b8:	e0622747 	rsb	r2, r2, r7, asr #14
  47d1bc:	e0844003 	add	r4, r4, r3
  47d1c0:	e1a0efcc 	asr	lr, ip, #31
  47d1c4:	e0cc7c95 	smull	r7, ip, r5, ip
  47d1c8:	e06642c4 	rsb	r4, r6, r4, asr #5
  47d1cc:	e1a05304 	lsl	r5, r4, #6
  47d1d0:	e0454104 	sub	r4, r5, r4, lsl #2
  47d1d4:	e0643003 	rsb	r3, r4, r3
  47d1d8:	e06ec14c 	rsb	ip, lr, ip, asr #2
  47d1dc:	e5900004 	ldr	r0, [r0, #4]
  47d1e0:	e58dc000 	str	ip, [sp]
  47d1e4:	eb050079 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47d1e8:	eaffffc7 	b	47d10c <_ZN18SideMissionManager4drawEv+0x3c>
  47d1ec:	00a0aa04 	.word	0x00a0aa04
  47d1f0:	00a091b8 	.word	0x00a091b8

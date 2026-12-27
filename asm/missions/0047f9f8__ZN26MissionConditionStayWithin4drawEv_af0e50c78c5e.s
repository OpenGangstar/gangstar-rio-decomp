/* _ZN26MissionConditionStayWithin4drawEv
 * MissionConditionStayWithin::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8784
 * Address: 0x0047f9f8  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8784
 * Status: analysis listing
 */

0047f9f8 <_ZN26MissionConditionStayWithin4drawEv>:
  47f9f8:	e59f31a0 	ldr	r3, [pc, #416]	; 47fba0 <_ZN26MissionConditionStayWithin4drawEv+0x1a8>
  47f9fc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47fa00:	e79f3003 	ldr	r3, [pc, r3]
  47fa04:	e24dd008 	sub	sp, sp, #8	; 0x8
  47fa08:	e1a04000 	mov	r4, r0
  47fa0c:	e5933000 	ldr	r3, [r3]
  47fa10:	e1500003 	cmp	r0, r3
  47fa14:	0a000022 	beq	47faa4 <_ZN26MissionConditionStayWithin4drawEv+0xac>
  47fa18:	e5945004 	ldr	r5, [r4, #4]
  47fa1c:	e3a01000 	mov	r1, #0	; 0x0
  47fa20:	e3a00002 	mov	r0, #2	; 0x2
  47fa24:	e595304c 	ldr	r3, [r5, #76]
  47fa28:	e1c361d8 	ldrd	r6, [r3, #24]
  47fa2c:	e0062000 	and	r2, r6, r0
  47fa30:	e0073001 	and	r3, r7, r1
  47fa34:	e1921003 	orrs	r1, r2, r3
  47fa38:	1a000001 	bne	47fa44 <_ZN26MissionConditionStayWithin4drawEv+0x4c>
  47fa3c:	e28dd008 	add	sp, sp, #8	; 0x8
  47fa40:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47fa44:	e5953000 	ldr	r3, [r5]
  47fa48:	e1a00005 	mov	r0, r5
  47fa4c:	e1a0e00f 	mov	lr, pc
  47fa50:	e593f140 	ldr	pc, [r3, #320]
  47fa54:	e3500000 	cmp	r0, #0	; 0x0
  47fa58:	0a000044 	beq	47fb70 <_ZN26MissionConditionStayWithin4drawEv+0x178>
  47fa5c:	e5940004 	ldr	r0, [r4, #4]
  47fa60:	e5903028 	ldr	r3, [r0, #40]
  47fa64:	e3530000 	cmp	r3, #0	; 0x0
  47fa68:	0afffff3 	beq	47fa3c <_ZN26MissionConditionStayWithin4drawEv+0x44>
  47fa6c:	e59330f8 	ldr	r3, [r3, #248]
  47fa70:	e2033018 	and	r3, r3, #24	; 0x18
  47fa74:	e3530018 	cmp	r3, #24	; 0x18
  47fa78:	1affffef 	bne	47fa3c <_ZN26MissionConditionStayWithin4drawEv+0x44>
  47fa7c:	e3e01000 	mvn	r1, #0	; 0x0
  47fa80:	ebfd2ede 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47fa84:	e1a00005 	mov	r0, r5
  47fa88:	e5953000 	ldr	r3, [r5]
  47fa8c:	e1a0e00f 	mov	lr, pc
  47fa90:	e593f140 	ldr	pc, [r3, #320]
  47fa94:	e3a01001 	mov	r1, #1	; 0x1
  47fa98:	e28dd008 	add	sp, sp, #8	; 0x8
  47fa9c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  47faa0:	eafd2ed6 	b	3cb600 <_ZN11LevelObject13showHighlightEi>
  47faa4:	ebfc43d8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47faa8:	e5903004 	ldr	r3, [r0, #4]
  47faac:	e3530000 	cmp	r3, #0	; 0x0
  47fab0:	0affffd8 	beq	47fa18 <_ZN26MissionConditionStayWithin4drawEv+0x20>
  47fab4:	e5d45029 	ldrb	r5, [r4, #41]
  47fab8:	e3550000 	cmp	r5, #0	; 0x0
  47fabc:	1a00000b 	bne	47faf0 <_ZN26MissionConditionStayWithin4drawEv+0xf8>
  47fac0:	ebfc43d1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47fac4:	e1a01005 	mov	r1, r5
  47fac8:	e1a02005 	mov	r2, r5
  47facc:	e1a03005 	mov	r3, r5
  47fad0:	e5900004 	ldr	r0, [r0, #4]
  47fad4:	e58d5000 	str	r5, [sp]
  47fad8:	eb04f63c 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47fadc:	ebfc43ca 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47fae0:	e5941020 	ldr	r1, [r4, #32]
  47fae4:	e5900004 	ldr	r0, [r0, #4]
  47fae8:	eb04f678 	bl	5bd4d0 <_ZN16InGameTextLayout10setWarningEi>
  47faec:	eaffffc9 	b	47fa18 <_ZN26MissionConditionStayWithin4drawEv+0x20>
  47faf0:	ebfc43c5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47faf4:	e594c00c 	ldr	ip, [r4, #12]
  47faf8:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  47fafc:	e30be273 	movw	lr, #45683	; 0xb273
  47fb00:	e3413062 	movt	r3, #4194	; 0x1062
  47fb04:	e344e5e7 	movt	lr, #17895	; 0x45e7
  47fb08:	e1a02fcc 	asr	r2, ip, #31
  47fb0c:	e3087889 	movw	r7, #34953	; 0x8889
  47fb10:	e0c31c93 	smull	r1, r3, r3, ip
  47fb14:	e3487888 	movt	r7, #34952	; 0x8888
  47fb18:	e0ce6c9e 	smull	r6, lr, lr, ip
  47fb1c:	e3a06ffa 	mov	r6, #1000	; 0x3e8
  47fb20:	e3065667 	movw	r5, #26215	; 0x6667
  47fb24:	e3a01001 	mov	r1, #1	; 0x1
  47fb28:	e0623343 	rsb	r3, r2, r3, asr #6
  47fb2c:	e3465666 	movt	r5, #26214	; 0x6666
  47fb30:	e06cc396 	mls	ip, r6, r3, ip
  47fb34:	e062274e 	rsb	r2, r2, lr, asr #14
  47fb38:	e0c78397 	smull	r8, r7, r7, r3
  47fb3c:	e1a06fc3 	asr	r6, r3, #31
  47fb40:	e0877003 	add	r7, r7, r3
  47fb44:	e1a0efcc 	asr	lr, ip, #31
  47fb48:	e0cc8c95 	smull	r8, ip, r5, ip
  47fb4c:	e06652c7 	rsb	r5, r6, r7, asr #5
  47fb50:	e1a06305 	lsl	r6, r5, #6
  47fb54:	e0465105 	sub	r5, r6, r5, lsl #2
  47fb58:	e0653003 	rsb	r3, r5, r3
  47fb5c:	e06ec14c 	rsb	ip, lr, ip, asr #2
  47fb60:	e5900004 	ldr	r0, [r0, #4]
  47fb64:	e58dc000 	str	ip, [sp]
  47fb68:	eb04f618 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47fb6c:	eaffffda 	b	47fadc <_ZN26MissionConditionStayWithin4drawEv+0xe4>
  47fb70:	e5940004 	ldr	r0, [r4, #4]
  47fb74:	e5903028 	ldr	r3, [r0, #40]
  47fb78:	e3530000 	cmp	r3, #0	; 0x0
  47fb7c:	0a000003 	beq	47fb90 <_ZN26MissionConditionStayWithin4drawEv+0x198>
  47fb80:	e59330f8 	ldr	r3, [r3, #248]
  47fb84:	e2033018 	and	r3, r3, #24	; 0x18
  47fb88:	e3530018 	cmp	r3, #24	; 0x18
  47fb8c:	0affffaa 	beq	47fa3c <_ZN26MissionConditionStayWithin4drawEv+0x44>
  47fb90:	e3a01001 	mov	r1, #1	; 0x1
  47fb94:	e28dd008 	add	sp, sp, #8	; 0x8
  47fb98:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  47fb9c:	eafd2e97 	b	3cb600 <_ZN11LevelObject13showHighlightEi>
  47fba0:	00a07b7c 	.word	0x00a07b7c

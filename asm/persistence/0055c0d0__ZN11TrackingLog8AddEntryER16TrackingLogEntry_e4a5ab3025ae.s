/* _ZN11TrackingLog8AddEntryER16TrackingLogEntry
 * TrackingLog::AddEntry(TrackingLogEntry&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11406
 * Address: 0x0055c0d0  Size: 0x238
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 11406
 * Status: analysis listing
 */

0055c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>:
  55c0d0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55c0d4:	e5902008 	ldr	r2, [r0, #8]
  55c0d8:	e5903004 	ldr	r3, [r0, #4]
  55c0dc:	e3048ec5 	movw	r8, #20165	; 0x4ec5
  55c0e0:	e34c84ec 	movt	r8, #50412	; 0xc4ec
  55c0e4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  55c0e8:	e0633002 	rsb	r3, r3, r2
  55c0ec:	e1a04000 	mov	r4, r0
  55c0f0:	e1a05001 	mov	r5, r1
  55c0f4:	e1a03143 	asr	r3, r3, #2
  55c0f8:	e0030398 	mul	r3, r8, r3
  55c0fc:	e3530ffa 	cmp	r3, #1000	; 0x3e8
  55c100:	3a000001 	bcc	55c10c <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x3c>
  55c104:	e28dd00c 	add	sp, sp, #12	; 0xc
  55c108:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  55c10c:	e2810004 	add	r0, r1, #4	; 0x4
  55c110:	ebfffe7c 	bl	55bb08 <_Z14GetCurrentDateRl>
  55c114:	e5947008 	ldr	r7, [r4, #8]
  55c118:	e594600c 	ldr	r6, [r4, #12]
  55c11c:	e1570006 	cmp	r7, r6
  55c120:	0a000029 	beq	55c1cc <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0xfc>
  55c124:	e3570000 	cmp	r7, #0	; 0x0
  55c128:	0a00001b 	beq	55c19c <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0xcc>
  55c12c:	e5953000 	ldr	r3, [r5]
  55c130:	e285e00c 	add	lr, r5, #12	; 0xc
  55c134:	e287c00c 	add	ip, r7, #12	; 0xc
  55c138:	e5873000 	str	r3, [r7]
  55c13c:	e5953004 	ldr	r3, [r5, #4]
  55c140:	e5873004 	str	r3, [r7, #4]
  55c144:	e5953008 	ldr	r3, [r5, #8]
  55c148:	e5873008 	str	r3, [r7, #8]
  55c14c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  55c150:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  55c154:	e89e0007 	ldm	lr, {r0, r1, r2}
  55c158:	e88c0007 	stm	ip, {r0, r1, r2}
  55c15c:	e5953028 	ldr	r3, [r5, #40]
  55c160:	e5873028 	str	r3, [r7, #40]
  55c164:	e595302c 	ldr	r3, [r5, #44]
  55c168:	e587302c 	str	r3, [r7, #44]
  55c16c:	e5956030 	ldr	r6, [r5, #48]
  55c170:	e246600c 	sub	r6, r6, #12	; 0xc
  55c174:	e5963008 	ldr	r3, [r6, #8]
  55c178:	e3530000 	cmp	r3, #0	; 0x0
  55c17c:	ba00005a 	blt	55c2ec <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x21c>
  55c180:	e59f3178 	ldr	r3, [pc, #376]	; 55c300 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x230>
  55c184:	e79f3003 	ldr	r3, [pc, r3]
  55c188:	e1560003 	cmp	r6, r3
  55c18c:	1a000052 	bne	55c2dc <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x20c>
  55c190:	e286000c 	add	r0, r6, #12	; 0xc
  55c194:	e5870030 	str	r0, [r7, #48]
  55c198:	e5947008 	ldr	r7, [r4, #8]
  55c19c:	e2877034 	add	r7, r7, #52	; 0x34
  55c1a0:	e5847008 	str	r7, [r4, #8]
  55c1a4:	e1a00004 	mov	r0, r4
  55c1a8:	eb0007cc 	bl	55e0e0 <_ZN11TrackingLog7SaveLogEv>
  55c1ac:	e59f3150 	ldr	r3, [pc, #336]	; 55c304 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x234>
  55c1b0:	e79f3003 	ldr	r3, [pc, r3]
  55c1b4:	e5d33000 	ldrb	r3, [r3]
  55c1b8:	e3530000 	cmp	r3, #0	; 0x0
  55c1bc:	0affffd0 	beq	55c104 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x34>
  55c1c0:	e1a00005 	mov	r0, r5
  55c1c4:	eb000804 	bl	55e1dc <_ZNK16TrackingLogEntry5debugEv>
  55c1c8:	eaffffcd 	b	55c104 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x34>
  55c1cc:	e5943004 	ldr	r3, [r4, #4]
  55c1d0:	e0633006 	rsb	r3, r3, r6
  55c1d4:	e1a02143 	asr	r2, r3, #2
  55c1d8:	e0080298 	mul	r8, r8, r2
  55c1dc:	e3580000 	cmp	r8, #0	; 0x0
  55c1e0:	03a01001 	moveq	r1, #1	; 0x1
  55c1e4:	1a000035 	bne	55c2c0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x1f0>
  55c1e8:	e3042ec4 	movw	r2, #20164	; 0x4ec4
  55c1ec:	e3a0a034 	mov	sl, #52	; 0x34
  55c1f0:	e34024ec 	movt	r2, #1260	; 0x4ec
  55c1f4:	e1510002 	cmp	r1, r2
  55c1f8:	31a08001 	movcc	r8, r1
  55c1fc:	21a08002 	movcs	r8, r2
  55c200:	e00a089a 	mul	sl, sl, r8
  55c204:	e3042ec5 	movw	r2, #20165	; 0x4ec5
  55c208:	e1a03143 	asr	r3, r3, #2
  55c20c:	e34c24ec 	movt	r2, #50412	; 0xc4ec
  55c210:	e3580000 	cmp	r8, #0	; 0x0
  55c214:	e0070392 	mul	r7, r2, r3
  55c218:	0a000002 	beq	55c228 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x158>
  55c21c:	e1a0000a 	mov	r0, sl
  55c220:	ebf8c10d 	bl	38c65c <_Znwj>
  55c224:	e1a08000 	mov	r8, r0
  55c228:	e3a03034 	mov	r3, #52	; 0x34
  55c22c:	e0308793 	mlas	r0, r3, r7, r8
  55c230:	0a000001 	beq	55c23c <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x16c>
  55c234:	e1a01005 	mov	r1, r5
  55c238:	eb0006c3 	bl	55dd4c <_ZN16TrackingLogEntryC1ERKS_>
  55c23c:	e2847004 	add	r7, r4, #4	; 0x4
  55c240:	e1a01006 	mov	r1, r6
  55c244:	e1a03007 	mov	r3, r7
  55c248:	e1a02008 	mov	r2, r8
  55c24c:	e5940004 	ldr	r0, [r4, #4]
  55c250:	eb000e97 	bl	55fcb4 <_ZSt22__uninitialized_move_aIP16TrackingLogEntryS1_SaIS0_EET0_T_S4_S3_RT1_>
  55c254:	e1a03007 	mov	r3, r7
  55c258:	e5941008 	ldr	r1, [r4, #8]
  55c25c:	e2802034 	add	r2, r0, #52	; 0x34
  55c260:	e1a00006 	mov	r0, r6
  55c264:	eb000e92 	bl	55fcb4 <_ZSt22__uninitialized_move_aIP16TrackingLogEntryS1_SaIS0_EET0_T_S4_S3_RT1_>
  55c268:	e99400c0 	ldmib	r4, {r6, r7}
  55c26c:	e1560007 	cmp	r6, r7
  55c270:	e1a0b000 	mov	fp, r0
  55c274:	e1a00006 	mov	r0, r6
  55c278:	0a000008 	beq	55c2a0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x1d0>
  55c27c:	e28d9004 	add	r9, sp, #4	; 0x4
  55c280:	e5960030 	ldr	r0, [r6, #48]
  55c284:	e1a01009 	mov	r1, r9
  55c288:	e2866034 	add	r6, r6, #52	; 0x34
  55c28c:	e240000c 	sub	r0, r0, #12	; 0xc
  55c290:	ebfaa372 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  55c294:	e1570006 	cmp	r7, r6
  55c298:	1afffff8 	bne	55c280 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x1b0>
  55c29c:	e5940004 	ldr	r0, [r4, #4]
  55c2a0:	e3500000 	cmp	r0, #0	; 0x0
  55c2a4:	0a000000 	beq	55c2ac <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x1dc>
  55c2a8:	ebf8c0ed 	bl	38c664 <_ZdlPv>
  55c2ac:	e088a00a 	add	sl, r8, sl
  55c2b0:	e584b008 	str	fp, [r4, #8]
  55c2b4:	e584a00c 	str	sl, [r4, #12]
  55c2b8:	e5848004 	str	r8, [r4, #4]
  55c2bc:	eaffffb8 	b	55c1a4 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0xd4>
  55c2c0:	e1a01088 	lsl	r1, r8, #1
  55c2c4:	e1510008 	cmp	r1, r8
  55c2c8:	33048ec4 	movwcc	r8, #20164	; 0x4ec4
  55c2cc:	33e0a02f 	mvncc	sl, #47	; 0x2f
  55c2d0:	334084ec 	movtcc	r8, #1260	; 0x4ec
  55c2d4:	3affffca 	bcc	55c204 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x134>
  55c2d8:	eaffffc2 	b	55c1e8 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0x118>
  55c2dc:	e2860008 	add	r0, r6, #8	; 0x8
  55c2e0:	e3a01001 	mov	r1, #1	; 0x1
  55c2e4:	eb1c9f46 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  55c2e8:	eaffffa8 	b	55c190 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0xc0>
  55c2ec:	e1a00006 	mov	r0, r6
  55c2f0:	e1a0100d 	mov	r1, sp
  55c2f4:	e3a02000 	mov	r2, #0	; 0x0
  55c2f8:	ebfab8b0 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  55c2fc:	eaffffa4 	b	55c194 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry+0xc4>
  55c300:	0092d4d8 	.word	0x0092d4d8
  55c304:	0092d00c 	.word	0x0092d00c

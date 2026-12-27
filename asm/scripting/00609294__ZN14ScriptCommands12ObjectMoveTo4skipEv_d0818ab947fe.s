/* _ZN14ScriptCommands12ObjectMoveTo4skipEv
 * ScriptCommands::ObjectMoveTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29406
 * Address: 0x00609294  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29406
 * Status: analysis listing
 */

00609294 <_ZN14ScriptCommands12ObjectMoveTo4skipEv>:
  609294:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  609298:	e2801014 	add	r1, r0, #20	; 0x14
  60929c:	e24dd008 	sub	sp, sp, #8	; 0x8
  6092a0:	e5900004 	ldr	r0, [r0, #4]
  6092a4:	ebf9e5f4 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6092a8:	e2504000 	subs	r4, r0, #0	; 0x0
  6092ac:	0a00000b 	beq	6092e0 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x4c>
  6092b0:	e594304c 	ldr	r3, [r4, #76]
  6092b4:	e3a06002 	mov	r6, #2	; 0x2
  6092b8:	e3a07000 	mov	r7, #0	; 0x0
  6092bc:	e1c381d8 	ldrd	r8, [r3, #24]
  6092c0:	e0082006 	and	r2, r8, r6
  6092c4:	e0093007 	and	r3, r9, r7
  6092c8:	e1921003 	orrs	r1, r2, r3
  6092cc:	0a000003 	beq	6092e0 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x4c>
  6092d0:	ebfd74ff 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  6092d4:	e5d4397c 	ldrb	r3, [r4, #2428]
  6092d8:	e3530000 	cmp	r3, #0	; 0x0
  6092dc:	1a000001 	bne	6092e8 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x54>
  6092e0:	e28dd008 	add	sp, sp, #8	; 0x8
  6092e4:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  6092e8:	e59fc034 	ldr	ip, [pc, #52]	; 609324 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x90>
  6092ec:	e3a0104f 	mov	r1, #79	; 0x4f
  6092f0:	e1a00004 	mov	r0, r4
  6092f4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  6092f8:	e3a0307d 	mov	r3, #125	; 0x7d
  6092fc:	e79fc00c 	ldr	ip, [pc, ip]
  609300:	e58dc000 	str	ip, [sp]
  609304:	e3a0c000 	mov	ip, #0	; 0x0
  609308:	e58dc004 	str	ip, [sp, #4]
  60930c:	ebfdb7db 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  609310:	e1a00004 	mov	r0, r4
  609314:	e3a01001 	mov	r1, #1	; 0x1
  609318:	e28dd008 	add	sp, sp, #8	; 0x8
  60931c:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  609320:	eafd9e00 	b	570b28 <_ZN9Character12resetTurningEb>
  609324:	0087e4e8 	.word	0x0087e4e8

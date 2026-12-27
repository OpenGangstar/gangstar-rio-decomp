/* _Z17NativeSkipMissionRKN7gameswf12FunctionCallE
 * NativeSkipMission(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29181
 * Address: 0x005a6fbc  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29181
 * Status: analysis listing
 */

005a6fbc <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE>:
  5a6fbc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5a6fc0:	e59f4184 	ldr	r4, [pc, #388]	; 5a714c <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x190>
  5a6fc4:	e59f3184 	ldr	r3, [pc, #388]	; 5a7150 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x194>
  5a6fc8:	e24dd024 	sub	sp, sp, #36	; 0x24
  5a6fcc:	e08f4004 	add	r4, pc, r4
  5a6fd0:	e7943003 	ldr	r3, [r4, r3]
  5a6fd4:	e5d33000 	ldrb	r3, [r3]
  5a6fd8:	e3530000 	cmp	r3, #0	; 0x0
  5a6fdc:	1a000055 	bne	5a7138 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x17c>
  5a6fe0:	ebfae7ad 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a6fe4:	e5905004 	ldr	r5, [r0, #4]
  5a6fe8:	e1a00005 	mov	r0, r5
  5a6fec:	ebf7a66e 	bl	3909ac <_ZN7Mission6decodeEv>
  5a6ff0:	e5953038 	ldr	r3, [r5, #56]
  5a6ff4:	e3530000 	cmp	r3, #0	; 0x0
  5a6ff8:	da00004c 	ble	5a7130 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x174>
  5a6ffc:	e59f3150 	ldr	r3, [pc, #336]	; 5a7154 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x198>
  5a7000:	e3075af4 	movw	r5, #31476	; 0x7af4
  5a7004:	e3405001 	movt	r5, #1	; 0x1
  5a7008:	e3a06001 	mov	r6, #1	; 0x1
  5a700c:	e7947003 	ldr	r7, [r4, r3]
  5a7010:	e5973000 	ldr	r3, [r7]
  5a7014:	e7930005 	ldr	r0, [r3, r5]
  5a7018:	ebfa5df4 	bl	43e7f0 <_ZN15CControlManager13resetToPlayerEv>
  5a701c:	e5973000 	ldr	r3, [r7]
  5a7020:	e1a01006 	mov	r1, r6
  5a7024:	e1a02006 	mov	r2, r6
  5a7028:	e7930005 	ldr	r0, [r3, r5]
  5a702c:	ebfa5c59 	bl	43e198 <_ZN15CControlManager11exitVehicleEbb>
  5a7030:	e59f3120 	ldr	r3, [pc, #288]	; 5a7158 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x19c>
  5a7034:	e7943003 	ldr	r3, [r4, r3]
  5a7038:	e5930000 	ldr	r0, [r3]
  5a703c:	ebfc4853 	bl	4b9190 <_ZN6Player9miniResetEv>
  5a7040:	ebfae795 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a7044:	ebfaeb30 	bl	461d0c <_ZN12StoryManager19clearFailConditionsEv>
  5a7048:	e59f310c 	ldr	r3, [pc, #268]	; 5a715c <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x1a0>
  5a704c:	e3a02000 	mov	r2, #0	; 0x0
  5a7050:	e7943003 	ldr	r3, [r4, r3]
  5a7054:	e5832000 	str	r2, [r3]
  5a7058:	ebfae78f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a705c:	e5905004 	ldr	r5, [r0, #4]
  5a7060:	e1a00005 	mov	r0, r5
  5a7064:	ebf7a650 	bl	3909ac <_ZN7Mission6decodeEv>
  5a7068:	e59fe0f0 	ldr	lr, [pc, #240]	; 5a7160 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x1a4>
  5a706c:	e5957038 	ldr	r7, [r5, #56]
  5a7070:	e28dc004 	add	ip, sp, #4	; 0x4
  5a7074:	e08fe00e 	add	lr, pc, lr
  5a7078:	e2577001 	subs	r7, r7, #1	; 0x1
  5a707c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  5a7080:	43a07000 	movmi	r7, #0	; 0x0
  5a7084:	e5857038 	str	r7, [r5, #56]
  5a7088:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5a708c:	e89e0007 	ldm	lr, {r0, r1, r2}
  5a7090:	e88c0007 	stm	ip, {r0, r1, r2}
  5a7094:	ebf72913 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5a7098:	e3022493 	movw	r2, #9363	; 0x2493
  5a709c:	e3492249 	movt	r2, #37449	; 0x9249
  5a70a0:	e595e02c 	ldr	lr, [r5, #44]
  5a70a4:	e595c034 	ldr	ip, [r5, #52]
  5a70a8:	e0c21092 	smull	r1, r2, r2, r0
  5a70ac:	e1a03fc0 	asr	r3, r0, #31
  5a70b0:	e5951038 	ldr	r1, [r5, #56]
  5a70b4:	e0822000 	add	r2, r2, r0
  5a70b8:	e0632142 	rsb	r2, r3, r2, asr #2
  5a70bc:	e28d3020 	add	r3, sp, #32	; 0x20
  5a70c0:	e0622182 	rsb	r2, r2, r2, lsl #3
  5a70c4:	e0620000 	rsb	r0, r2, r0
  5a70c8:	e0830100 	add	r0, r3, r0, lsl #2
  5a70cc:	e510301c 	ldr	r3, [r0, #-28]
  5a70d0:	e002039e 	mul	r2, lr, r3
  5a70d4:	e5853004 	str	r3, [r5, #4]
  5a70d8:	e0010391 	mul	r1, r1, r3
  5a70dc:	e003039c 	mul	r3, ip, r3
  5a70e0:	e5852008 	str	r2, [r5, #8]
  5a70e4:	e5851010 	str	r1, [r5, #16]
  5a70e8:	e585300c 	str	r3, [r5, #12]
  5a70ec:	ebfae76a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a70f0:	e59f306c 	ldr	r3, [pc, #108]	; 5a7164 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x1a8>
  5a70f4:	e7943003 	ldr	r3, [r4, r3]
  5a70f8:	e5902004 	ldr	r2, [r0, #4]
  5a70fc:	e5922014 	ldr	r2, [r2, #20]
  5a7100:	e5832000 	str	r2, [r3]
  5a7104:	ebf7a6c5 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5a7108:	e5903014 	ldr	r3, [r0, #20]
  5a710c:	e5c36029 	strb	r6, [r3, #41]
  5a7110:	ebf7a6c2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5a7114:	e5c06577 	strb	r6, [r0, #1399]
  5a7118:	ebf7a76f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a711c:	ebf7a768 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a7120:	ebf97911 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a7124:	e28dd024 	add	sp, sp, #36	; 0x24
  5a7128:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  5a712c:	eaf86d7f 	b	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  5a7130:	e28dd024 	add	sp, sp, #36	; 0x24
  5a7134:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5a7138:	e59f3018 	ldr	r3, [pc, #24]	; 5a7158 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x19c>
  5a713c:	e7943003 	ldr	r3, [r4, r3]
  5a7140:	e5930000 	ldr	r0, [r3]
  5a7144:	ebfc3b16 	bl	4b5da4 <_ZN6Player9clearGotoEv>
  5a7148:	eaffffa4 	b	5a6fe0 <_Z17NativeSkipMissionRKN7gameswf12FunctionCallE+0x24>
  5a714c:	008de4d8 	.word	0x008de4d8
  5a7150:	0000195c 	.word	0x0000195c
  5a7154:	000047e0 	.word	0x000047e0
  5a7158:	00003748 	.word	0x00003748
  5a715c:	00003d24 	.word	0x00003d24
  5a7160:	007aa620 	.word	0x007aa620
  5a7164:	00002858 	.word	0x00002858

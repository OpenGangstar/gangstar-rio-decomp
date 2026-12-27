/* _Z20NativeRestartMissionRKN7gameswf12FunctionCallE
 * NativeRestartMission(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24933
 * Address: 0x005a6c34  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24933
 * Status: analysis listing
 */

005a6c34 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE>:
  5a6c34:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5a6c38:	e24dd038 	sub	sp, sp, #56	; 0x38
  5a6c3c:	ebf7a8a6 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6c40:	e5903014 	ldr	r3, [r0, #20]
  5a6c44:	e5902010 	ldr	r2, [r0, #16]
  5a6c48:	e0620003 	rsb	r0, r2, r3
  5a6c4c:	e1b00140 	asrs	r0, r0, #2
  5a6c50:	15130004 	ldrne	r0, [r3, #-4]
  5a6c54:	ebf97a44 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6c58:	e5903030 	ldr	r3, [r0, #48]
  5a6c5c:	e3530002 	cmp	r3, #2	; 0x2
  5a6c60:	0a000037 	beq	5a6d44 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x110>
  5a6c64:	ebf7a831 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a6c68:	e59f21c4 	ldr	r2, [pc, #452]	; 5a6e34 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x200>
  5a6c6c:	e08f2002 	add	r2, pc, r2
  5a6c70:	e1a01000 	mov	r1, r0
  5a6c74:	e1a0000d 	mov	r0, sp
  5a6c78:	eb003b9e 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a6c7c:	e1a0000d 	mov	r0, sp
  5a6c80:	eb0dc6dc 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a6c84:	ebfae884 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a6c88:	e5900004 	ldr	r0, [r0, #4]
  5a6c8c:	e3500000 	cmp	r0, #0	; 0x0
  5a6c90:	0a00002d 	beq	5a6d4c <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x118>
  5a6c94:	e5901014 	ldr	r1, [r0, #20]
  5a6c98:	eb0091fa 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a6c9c:	e3500000 	cmp	r0, #0	; 0x0
  5a6ca0:	0a000029 	beq	5a6d4c <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x118>
  5a6ca4:	ebfae87c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a6ca8:	e28d702c 	add	r7, sp, #44	; 0x2c
  5a6cac:	e28da034 	add	sl, sp, #52	; 0x34
  5a6cb0:	e28d8030 	add	r8, sp, #48	; 0x30
  5a6cb4:	e1a04000 	mov	r4, r0
  5a6cb8:	ebfae877 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a6cbc:	e5905004 	ldr	r5, [r0, #4]
  5a6cc0:	e1a00005 	mov	r0, r5
  5a6cc4:	eb009877 	bl	5ccea8 <_ZNK7Mission12failureCountEv>
  5a6cc8:	e2801001 	add	r1, r0, #1	; 0x1
  5a6ccc:	e1a00005 	mov	r0, r5
  5a6cd0:	eb00987c 	bl	5ccec8 <_ZN7Mission15setFailureCountEi>
  5a6cd4:	e1a00004 	mov	r0, r4
  5a6cd8:	ebfaeb93 	bl	461b2c <_ZN12StoryManager12missionAbortEv>
  5a6cdc:	e3a00002 	mov	r0, #2	; 0x2
  5a6ce0:	ebf84581 	bl	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
  5a6ce4:	e59f314c 	ldr	r3, [pc, #332]	; 5a6e38 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x204>
  5a6ce8:	e3a05000 	mov	r5, #0	; 0x0
  5a6cec:	e79f6003 	ldr	r6, [pc, r3]
  5a6cf0:	e1a01005 	mov	r1, r5
  5a6cf4:	e5960000 	ldr	r0, [r6]
  5a6cf8:	ebfb7237 	bl	4835dc <_ZNK6Script11peekCommandEi>
  5a6cfc:	e2855001 	add	r5, r5, #1	; 0x1
  5a6d00:	e2504000 	subs	r4, r0, #0	; 0x0
  5a6d04:	0a00000a 	beq	5a6d34 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x100>
  5a6d08:	e5943000 	ldr	r3, [r4]
  5a6d0c:	e1a0e00f 	mov	lr, pc
  5a6d10:	e593f020 	ldr	pc, [r3, #32]
  5a6d14:	e35000cf 	cmp	r0, #207	; 0xcf
  5a6d18:	0a000025 	beq	5a6db4 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x180>
  5a6d1c:	e1a00004 	mov	r0, r4
  5a6d20:	e5943000 	ldr	r3, [r4]
  5a6d24:	e1a0e00f 	mov	lr, pc
  5a6d28:	e593f020 	ldr	pc, [r3, #32]
  5a6d2c:	e35000cf 	cmp	r0, #207	; 0xcf
  5a6d30:	1affffee 	bne	5a6cf0 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0xbc>
  5a6d34:	ebf7a868 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6d38:	ebf7a861 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a6d3c:	ebf97a0a 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6d40:	ebf86e7a 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  5a6d44:	e28dd038 	add	sp, sp, #56	; 0x38
  5a6d48:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5a6d4c:	e59f30e8 	ldr	r3, [pc, #232]	; 5a6e3c <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x208>
  5a6d50:	e79f4003 	ldr	r4, [pc, r3]
  5a6d54:	e5940000 	ldr	r0, [r4]
  5a6d58:	e3500000 	cmp	r0, #0	; 0x0
  5a6d5c:	0afffff4 	beq	5a6d34 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x100>
  5a6d60:	ebfb56ab 	bl	47c814 <_ZN11SideMission10inProgressEv>
  5a6d64:	e3500000 	cmp	r0, #0	; 0x0
  5a6d68:	0afffff1 	beq	5a6d34 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x100>
  5a6d6c:	e5944000 	ldr	r4, [r4]
  5a6d70:	e3a01000 	mov	r1, #0	; 0x0
  5a6d74:	e1a00004 	mov	r0, r4
  5a6d78:	ebfb553a 	bl	47c268 <_ZN11SideMission4stopEb>
  5a6d7c:	e1a00004 	mov	r0, r4
  5a6d80:	ebfb551f 	bl	47c204 <_ZN11SideMission4initEv>
  5a6d84:	e1a00004 	mov	r0, r4
  5a6d88:	ebfb552b 	bl	47c23c <_ZN11SideMission5startEv>
  5a6d8c:	ebf7a852 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6d90:	ebf7a84b 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a6d94:	ebf979f4 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6d98:	e3a03001 	mov	r3, #1	; 0x1
  5a6d9c:	e5c03084 	strb	r3, [r0, #132]
  5a6da0:	ebf7a84d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6da4:	ebf7a846 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a6da8:	ebf979ef 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6dac:	ebf86e5f 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  5a6db0:	eaffffe3 	b	5a6d44 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x110>
  5a6db4:	e1a00004 	mov	r0, r4
  5a6db8:	eb01a635 	bl	610694 <_ZNK14ScriptCommands19StoryWaitCheckpoint17getCheckpointNameEv>
  5a6dbc:	e1a0200a 	mov	r2, sl
  5a6dc0:	e1a01000 	mov	r1, r0
  5a6dc4:	e1a00007 	mov	r0, r7
  5a6dc8:	ebf9389e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a6dcc:	e1a00007 	mov	r0, r7
  5a6dd0:	ebfebdfe 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a6dd4:	e1a01008 	mov	r1, r8
  5a6dd8:	e1a09000 	mov	r9, r0
  5a6ddc:	e59d002c 	ldr	r0, [sp, #44]
  5a6de0:	e240000c 	sub	r0, r0, #12	; 0xc
  5a6de4:	ebf9789d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a6de8:	e3590000 	cmp	r9, #0	; 0x0
  5a6dec:	0affffca 	beq	5a6d1c <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0xe8>
  5a6df0:	e59f3048 	ldr	r3, [pc, #72]	; 5a6e40 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x20c>
  5a6df4:	e79f4003 	ldr	r4, [pc, r3]
  5a6df8:	e5940000 	ldr	r0, [r4]
  5a6dfc:	ebfc48e3 	bl	4b9190 <_ZN6Player9miniResetEv>
  5a6e00:	e5943000 	ldr	r3, [r4]
  5a6e04:	e1a01009 	mov	r1, r9
  5a6e08:	e1a00003 	mov	r0, r3
  5a6e0c:	e5933000 	ldr	r3, [r3]
  5a6e10:	e1a0e00f 	mov	lr, pc
  5a6e14:	e593f088 	ldr	pc, [r3, #136]
  5a6e18:	e3a01000 	mov	r1, #0	; 0x0
  5a6e1c:	e5940000 	ldr	r0, [r4]
  5a6e20:	ebfc2ba4 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  5a6e24:	ebf86e36 	bl	3c2704 <_ZN12GSInGameMenu10skipFadeInEv>
  5a6e28:	ebfae81b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a6e2c:	ebfaebae 	bl	461cec <_ZN12StoryManager18missionSkipFadeOutEv>
  5a6e30:	eaffffbf 	b	5a6d34 <_Z20NativeRestartMissionRKN7gameswf12FunctionCallE+0x100>
  5a6e34:	00786698 	.word	0x00786698
  5a6e38:	008e24dc 	.word	0x008e24dc
  5a6e3c:	008e0d8c 	.word	0x008e0d8c
  5a6e40:	008e1df8 	.word	0x008e1df8

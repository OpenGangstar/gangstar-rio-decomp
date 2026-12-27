/* _Z18NativeAbortMissionRKN7gameswf12FunctionCallE
 * NativeAbortMission(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14743
 * Address: 0x005a6e44  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14743
 * Status: analysis listing
 */

005a6e44 <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE>:
  5a6e44:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5a6e48:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5a6e4c:	ebf7a822 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6e50:	e59f414c 	ldr	r4, [pc, #332]	; 5a6fa4 <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x160>
  5a6e54:	e08f4004 	add	r4, pc, r4
  5a6e58:	e5903014 	ldr	r3, [r0, #20]
  5a6e5c:	e5902010 	ldr	r2, [r0, #16]
  5a6e60:	e0620003 	rsb	r0, r2, r3
  5a6e64:	e1b00140 	asrs	r0, r0, #2
  5a6e68:	15130004 	ldrne	r0, [r3, #-4]
  5a6e6c:	ebf979be 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6e70:	e5903030 	ldr	r3, [r0, #48]
  5a6e74:	e3530002 	cmp	r3, #2	; 0x2
  5a6e78:	0a00003f 	beq	5a6f7c <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x138>
  5a6e7c:	e59f3124 	ldr	r3, [pc, #292]	; 5a6fa8 <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x164>
  5a6e80:	e7943003 	ldr	r3, [r4, r3]
  5a6e84:	e5930000 	ldr	r0, [r3]
  5a6e88:	e3500000 	cmp	r0, #0	; 0x0
  5a6e8c:	0a000002 	beq	5a6e9c <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x58>
  5a6e90:	ebfb565f 	bl	47c814 <_ZN11SideMission10inProgressEv>
  5a6e94:	e3500000 	cmp	r0, #0	; 0x0
  5a6e98:	1a000039 	bne	5a6f84 <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x140>
  5a6e9c:	ebf7a7a3 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a6ea0:	e59f2104 	ldr	r2, [pc, #260]	; 5a6fac <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x168>
  5a6ea4:	e3a05000 	mov	r5, #0	; 0x0
  5a6ea8:	e08f2002 	add	r2, pc, r2
  5a6eac:	e1a01000 	mov	r1, r0
  5a6eb0:	e1a0000d 	mov	r0, sp
  5a6eb4:	eb003b0f 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a6eb8:	e1a0000d 	mov	r0, sp
  5a6ebc:	eb0dc64d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a6ec0:	ebfae7f5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a6ec4:	e1a06000 	mov	r6, r0
  5a6ec8:	ebfae7f3 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a6ecc:	e5907004 	ldr	r7, [r0, #4]
  5a6ed0:	e1a00007 	mov	r0, r7
  5a6ed4:	eb0097f3 	bl	5ccea8 <_ZNK7Mission12failureCountEv>
  5a6ed8:	e2801001 	add	r1, r0, #1	; 0x1
  5a6edc:	e1a00007 	mov	r0, r7
  5a6ee0:	eb0097f8 	bl	5ccec8 <_ZN7Mission15setFailureCountEi>
  5a6ee4:	e1a00006 	mov	r0, r6
  5a6ee8:	ebfaeb0f 	bl	461b2c <_ZN12StoryManager12missionAbortEv>
  5a6eec:	e59f30bc 	ldr	r3, [pc, #188]	; 5a6fb0 <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x16c>
  5a6ef0:	e7946003 	ldr	r6, [r4, r3]
  5a6ef4:	e59f30b8 	ldr	r3, [pc, #184]	; 5a6fb4 <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x170>
  5a6ef8:	e5960000 	ldr	r0, [r6]
  5a6efc:	e7943003 	ldr	r3, [r4, r3]
  5a6f00:	e5835000 	str	r5, [r3]
  5a6f04:	ebfc48a1 	bl	4b9190 <_ZN6Player9miniResetEv>
  5a6f08:	e5960000 	ldr	r0, [r6]
  5a6f0c:	e3001182 	movw	r1, #386	; 0x182
  5a6f10:	ebfc37b2 	bl	4b4de0 <_ZN6Player6MoveToEi>
  5a6f14:	e5960000 	ldr	r0, [r6]
  5a6f18:	e1a01005 	mov	r1, r5
  5a6f1c:	ebfc2b65 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  5a6f20:	ebf7a7ed 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6f24:	e3a05001 	mov	r5, #1	; 0x1
  5a6f28:	e5903014 	ldr	r3, [r0, #20]
  5a6f2c:	e5902010 	ldr	r2, [r0, #16]
  5a6f30:	e0620003 	rsb	r0, r2, r3
  5a6f34:	e1b00140 	asrs	r0, r0, #2
  5a6f38:	15130004 	ldrne	r0, [r3, #-4]
  5a6f3c:	ebf9798a 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6f40:	e5c05084 	strb	r5, [r0, #132]
  5a6f44:	ebf7a6b0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a6f48:	e5c050dd 	strb	r5, [r0, #221]
  5a6f4c:	ebf7a7e2 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6f50:	e5903014 	ldr	r3, [r0, #20]
  5a6f54:	e5902010 	ldr	r2, [r0, #16]
  5a6f58:	e0620003 	rsb	r0, r2, r3
  5a6f5c:	e1b00140 	asrs	r0, r0, #2
  5a6f60:	15130004 	ldrne	r0, [r3, #-4]
  5a6f64:	ebf97980 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6f68:	ebf86df0 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  5a6f6c:	e59f3044 	ldr	r3, [pc, #68]	; 5a6fb8 <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0x174>
  5a6f70:	e3a02000 	mov	r2, #0	; 0x0
  5a6f74:	e7943003 	ldr	r3, [r4, r3]
  5a6f78:	e5c32000 	strb	r2, [r3]
  5a6f7c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5a6f80:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5a6f84:	e3a00001 	mov	r0, #1	; 0x1
  5a6f88:	ebfb5745 	bl	47cca4 <_ZN18SideMissionManager4stopEb>
  5a6f8c:	ebf7a7d2 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6f90:	ebf7a7cb 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a6f94:	ebf97974 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6f98:	e3a03001 	mov	r3, #1	; 0x1
  5a6f9c:	e5c03084 	strb	r3, [r0, #132]
  5a6fa0:	eaffffde 	b	5a6f20 <_Z18NativeAbortMissionRKN7gameswf12FunctionCallE+0xdc>
  5a6fa4:	008de650 	.word	0x008de650
  5a6fa8:	00002638 	.word	0x00002638
  5a6fac:	0078645c 	.word	0x0078645c
  5a6fb0:	00003748 	.word	0x00003748
  5a6fb4:	00003d24 	.word	0x00003d24
  5a6fb8:	00000700 	.word	0x00000700

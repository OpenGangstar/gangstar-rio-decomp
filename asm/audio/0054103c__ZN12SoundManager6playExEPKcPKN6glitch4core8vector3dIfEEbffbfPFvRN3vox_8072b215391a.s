/* _ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE
 * SoundManager::playEx(char const*, glitch::core::vector3d<float> const*, bool, float, float, bool, float, void (*)(vox::EmitterHandle&, void*, vox::EmitterExternState))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4643
 * Address: 0x0054103c  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 4643
 * Status: analysis listing
 */

0054103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>:
  54103c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  541040:	e59f5154 	ldr	r5, [pc, #340]	; 54119c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x160>
  541044:	e59f6154 	ldr	r6, [pc, #340]	; 5411a0 <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x164>
  541048:	e1a04000 	mov	r4, r0
  54104c:	e08f5005 	add	r5, pc, r5
  541050:	e59fc14c 	ldr	ip, [pc, #332]	; 5411a4 <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x168>
  541054:	e3a00000 	mov	r0, #0	; 0x0
  541058:	e3e0a000 	mvn	sl, #0	; 0x0
  54105c:	e7957006 	ldr	r7, [r5, r6]
  541060:	e3e0b000 	mvn	fp, #0	; 0x0
  541064:	e795c00c 	ldr	ip, [r5, ip]
  541068:	e24dd044 	sub	sp, sp, #68	; 0x44
  54106c:	e1c4a0f8 	strd	sl, [r4, #8]
  541070:	e1a0a003 	mov	sl, r3
  541074:	e5840020 	str	r0, [r4, #32]
  541078:	e28cc008 	add	ip, ip, #8	; 0x8
  54107c:	e5840010 	str	r0, [r4, #16]
  541080:	e1a06001 	mov	r6, r1
  541084:	e584c000 	str	ip, [r4]
  541088:	e1a08002 	mov	r8, r2
  54108c:	e5840014 	str	r0, [r4, #20]
  541090:	e5840018 	str	r0, [r4, #24]
  541094:	e584001c 	str	r0, [r4, #28]
  541098:	e5d73000 	ldrb	r3, [r7]
  54109c:	e59db07c 	ldr	fp, [sp, #124]
  5410a0:	e1530000 	cmp	r3, r0
  5410a4:	e5dd7068 	ldrb	r7, [sp, #104]
  5410a8:	1a000002 	bne	5410b8 <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x7c>
  5410ac:	e1a00004 	mov	r0, r4
  5410b0:	e28dd044 	add	sp, sp, #68	; 0x44
  5410b4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5410b8:	eb000586 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  5410bc:	e2509000 	subs	r9, r0, #0	; 0x0
  5410c0:	1afffff9 	bne	5410ac <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x70>
  5410c4:	e1a02008 	mov	r2, r8
  5410c8:	e1a00006 	mov	r0, r6
  5410cc:	e1a01004 	mov	r1, r4
  5410d0:	e28d303f 	add	r3, sp, #63	; 0x3f
  5410d4:	e3e0c000 	mvn	ip, #0	; 0x0
  5410d8:	e58da004 	str	sl, [sp, #4]
  5410dc:	e58dc038 	str	ip, [sp, #56]
  5410e0:	e28dc038 	add	ip, sp, #56	; 0x38
  5410e4:	e5cd903f 	strb	r9, [sp, #63]
  5410e8:	e58dc000 	str	ip, [sp]
  5410ec:	e58d9008 	str	r9, [sp, #8]
  5410f0:	eb000382 	bl	541f00 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb>
  5410f4:	e3500000 	cmp	r0, #0	; 0x0
  5410f8:	0affffeb 	beq	5410ac <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x70>
  5410fc:	e35b0000 	cmp	fp, #0	; 0x0
  541100:	0a000004 	beq	541118 <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0xdc>
  541104:	eb0f3d73 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  541108:	e1a01004 	mov	r1, r4
  54110c:	e1a0200b 	mov	r2, fp
  541110:	e1a03009 	mov	r3, r9
  541114:	eb0f41f2 	bl	9118e4 <_ZN3vox9VoxEngine41RegisterForEmitterStateChangeNotificationERNS_13EmitterHandleEPFvS2_PvNS_18EmitterExternStateEES3_>
  541118:	eb0f3d6e 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  54111c:	e59d3070 	ldr	r3, [sp, #112]
  541120:	e1a01004 	mov	r1, r4
  541124:	e1a02007 	mov	r2, r7
  541128:	eb0f4038 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  54112c:	e5dd303f 	ldrb	r3, [sp, #63]
  541130:	e3530000 	cmp	r3, #0	; 0x0
  541134:	0affffdc 	beq	5410ac <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x70>
  541138:	e59d3038 	ldr	r3, [sp, #56]
  54113c:	e3730001 	cmn	r3, #1	; 0x1
  541140:	0affffd9 	beq	5410ac <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x70>
  541144:	e59f205c 	ldr	r2, [pc, #92]	; 5411a8 <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x16c>
  541148:	e0830103 	add	r0, r3, r3, lsl #2
  54114c:	e5961064 	ldr	r1, [r6, #100]
  541150:	e28d6040 	add	r6, sp, #64	; 0x40
  541154:	e3a03000 	mov	r3, #0	; 0x0
  541158:	e3e08000 	mvn	r8, #0	; 0x0
  54115c:	e7952002 	ldr	r2, [r5, r2]
  541160:	e0810180 	add	r0, r1, r0, lsl #3
  541164:	e58d3030 	str	r3, [sp, #48]
  541168:	e3e09000 	mvn	r9, #0	; 0x0
  54116c:	e2822008 	add	r2, r2, #8	; 0x8
  541170:	e5262030 	str	r2, [r6, #-48]!
  541174:	e1a01006 	mov	r1, r6
  541178:	e58d3020 	str	r3, [sp, #32]
  54117c:	e1cd81f8 	strd	r8, [sp, #24]
  541180:	e58d3024 	str	r3, [sp, #36]
  541184:	e58d3028 	str	r3, [sp, #40]
  541188:	e58d302c 	str	r3, [sp, #44]
  54118c:	eb0f5d19 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  541190:	e1a00006 	mov	r0, r6
  541194:	eb0f5cb4 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  541198:	eaffffc3 	b	5410ac <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE+0x70>
  54119c:	00944458 	.word	0x00944458
  5411a0:	00000da8 	.word	0x00000da8
  5411a4:	00002e28 	.word	0x00002e28
  5411a8:	00001950 	.word	0x00001950

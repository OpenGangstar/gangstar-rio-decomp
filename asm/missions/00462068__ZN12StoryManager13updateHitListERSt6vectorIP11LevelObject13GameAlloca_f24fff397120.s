/* _ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb
 * StoryManager::updateHitList(std::vector<LevelObject*, GameAllocator<LevelObject*> >&, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6601
 * Address: 0x00462068  Size: 0x2d4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 6601
 * Status: analysis listing
 */

00462068 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb>:
  462068:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46206c:	e24dd014 	sub	sp, sp, #20	; 0x14
  462070:	e1a04001 	mov	r4, r1
  462074:	e59fa2b8 	ldr	sl, [pc, #696]	; 462334 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x2cc>
  462078:	e58d200c 	str	r2, [sp, #12]
  46207c:	e1a08003 	mov	r8, r3
  462080:	e5917000 	ldr	r7, [r1]
  462084:	e5911004 	ldr	r1, [r1, #4]
  462088:	e59f52a8 	ldr	r5, [pc, #680]	; 462338 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x2d0>
  46208c:	e08f5005 	add	r5, pc, r5
  462090:	e1570001 	cmp	r7, r1
  462094:	0a00001b 	beq	462108 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0xa0>
  462098:	e5976000 	ldr	r6, [r7]
  46209c:	e1a00006 	mov	r0, r6
  4620a0:	ebfda853 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4620a4:	e3500000 	cmp	r0, #0	; 0x0
  4620a8:	0a00003a 	beq	462198 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x130>
  4620ac:	e596304c 	ldr	r3, [r6, #76]
  4620b0:	e5d33020 	ldrb	r3, [r3, #32]
  4620b4:	e3530000 	cmp	r3, #0	; 0x0
  4620b8:	0a000014 	beq	462110 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0xa8>
  4620bc:	e5d63791 	ldrb	r3, [r6, #1937]
  4620c0:	e3530000 	cmp	r3, #0	; 0x0
  4620c4:	1a000033 	bne	462198 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x130>
  4620c8:	e5963050 	ldr	r3, [r6, #80]
  4620cc:	e795200a 	ldr	r2, [r5, sl]
  4620d0:	e1a01303 	lsl	r1, r3, #6
  4620d4:	e5922010 	ldr	r2, [r2, #16]
  4620d8:	e0413183 	sub	r3, r1, r3, lsl #3
  4620dc:	e0823003 	add	r3, r2, r3
  4620e0:	e5933010 	ldr	r3, [r3, #16]
  4620e4:	e3530006 	cmp	r3, #6	; 0x6
  4620e8:	0a000089 	beq	462314 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x2ac>
  4620ec:	e5d634f4 	ldrb	r3, [r6, #1268]
  4620f0:	e3530000 	cmp	r3, #0	; 0x0
  4620f4:	1a000027 	bne	462198 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x130>
  4620f8:	e5941004 	ldr	r1, [r4, #4]
  4620fc:	e2877004 	add	r7, r7, #4	; 0x4
  462100:	e1570001 	cmp	r7, r1
  462104:	1affffe3 	bne	462098 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x30>
  462108:	e28dd014 	add	sp, sp, #20	; 0x14
  46210c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  462110:	e5963000 	ldr	r3, [r6]
  462114:	e1a00006 	mov	r0, r6
  462118:	e1a0e00f 	mov	lr, pc
  46211c:	e593f098 	ldr	pc, [r3, #152]
  462120:	e3500000 	cmp	r0, #0	; 0x0
  462124:	0a000002 	beq	462134 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0xcc>
  462128:	e59d000c 	ldr	r0, [sp, #12]
  46212c:	e3500000 	cmp	r0, #0	; 0x0
  462130:	1a000018 	bne	462198 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x130>
  462134:	e596304c 	ldr	r3, [r6, #76]
  462138:	e1c301d8 	ldrd	r0, [r3, #24]
  46213c:	e1a02000 	mov	r2, r0
  462140:	e1a03001 	mov	r3, r1
  462144:	e1cd00f0 	strd	r0, [sp]
  462148:	e3a01000 	mov	r1, #0	; 0x0
  46214c:	e3a00002 	mov	r0, #2	; 0x2
  462150:	e0033001 	and	r3, r3, r1
  462154:	e0022000 	and	r2, r2, r0
  462158:	e1921003 	orrs	r1, r2, r3
  46215c:	0a00005e 	beq	4622dc <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x274>
  462160:	e59d100c 	ldr	r1, [sp, #12]
  462164:	e3510000 	cmp	r1, #0	; 0x0
  462168:	1a00003f 	bne	46226c <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x204>
  46216c:	e1a00006 	mov	r0, r6
  462170:	eb04464f 	bl	573ab4 <_ZNK9Character12isKnockedOutEv>
  462174:	e3500000 	cmp	r0, #0	; 0x0
  462178:	0a00003b 	beq	46226c <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x204>
  46217c:	e5963000 	ldr	r3, [r6]
  462180:	e1a00006 	mov	r0, r6
  462184:	e1a0e00f 	mov	lr, pc
  462188:	e593f090 	ldr	pc, [r3, #144]
  46218c:	e1a01000 	mov	r1, r0
  462190:	e1a00006 	mov	r0, r6
  462194:	eb04c793 	bl	593fe8 <_ZN9Character9setHealthEi>
  462198:	e5943004 	ldr	r3, [r4, #4]
  46219c:	e2871004 	add	r1, r7, #4	; 0x4
  4621a0:	e1510003 	cmp	r1, r3
  4621a4:	0a000004 	beq	4621bc <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x154>
  4621a8:	e0613003 	rsb	r3, r1, r3
  4621ac:	e1a00007 	mov	r0, r7
  4621b0:	e3c32003 	bic	r2, r3, #3	; 0x3
  4621b4:	ebfc391d 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4621b8:	e5941004 	ldr	r1, [r4, #4]
  4621bc:	e3580000 	cmp	r8, #0	; 0x0
  4621c0:	e2411004 	sub	r1, r1, #4	; 0x4
  4621c4:	e5841004 	str	r1, [r4, #4]
  4621c8:	0affffb0 	beq	462090 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x28>
  4621cc:	e596304c 	ldr	r3, [r6, #76]
  4621d0:	e1c301d8 	ldrd	r0, [r3, #24]
  4621d4:	e1a02000 	mov	r2, r0
  4621d8:	e1a03001 	mov	r3, r1
  4621dc:	e3a00002 	mov	r0, #2	; 0x2
  4621e0:	e3a01000 	mov	r1, #0	; 0x0
  4621e4:	e0022000 	and	r2, r2, r0
  4621e8:	e0033001 	and	r3, r3, r1
  4621ec:	e1921003 	orrs	r1, r2, r3
  4621f0:	1a00002c 	bne	4622a8 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x240>
  4621f4:	e3e01000 	mvn	r1, #0	; 0x0
  4621f8:	e1a00006 	mov	r0, r6
  4621fc:	ebfda4ff 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  462200:	ebfca23c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  462204:	e1a00006 	mov	r0, r6
  462208:	e3a01000 	mov	r1, #0	; 0x0
  46220c:	e3a02001 	mov	r2, #1	; 0x1
  462210:	ebfef8bc 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  462214:	ebfcb9fc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  462218:	e1a0b000 	mov	fp, r0
  46221c:	e5bb30fc 	ldr	r3, [fp, #252]!
  462220:	e153000b 	cmp	r3, fp
  462224:	0a000006 	beq	462244 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x1dc>
  462228:	e5932008 	ldr	r2, [r3, #8]
  46222c:	e5939000 	ldr	r9, [r3]
  462230:	e1560002 	cmp	r6, r2
  462234:	0a000004 	beq	46224c <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x1e4>
  462238:	e15b0009 	cmp	fp, r9
  46223c:	e1a03009 	mov	r3, r9
  462240:	1afffff8 	bne	462228 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x1c0>
  462244:	e5941004 	ldr	r1, [r4, #4]
  462248:	eaffff90 	b	462090 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x28>
  46224c:	e1a00003 	mov	r0, r3
  462250:	e58d3008 	str	r3, [sp, #8]
  462254:	eb1f6477 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  462258:	e59d3008 	ldr	r3, [sp, #8]
  46225c:	e3a01000 	mov	r1, #0	; 0x0
  462260:	e1a00003 	mov	r0, r3
  462264:	ebfca845 	bl	38c380 <_Z10CustomFreePvi>
  462268:	eafffff2 	b	462238 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x1d0>
  46226c:	e5963000 	ldr	r3, [r6]
  462270:	e1a00006 	mov	r0, r6
  462274:	e1a0e00f 	mov	lr, pc
  462278:	e593f140 	ldr	pc, [r3, #320]
  46227c:	e3500000 	cmp	r0, #0	; 0x0
  462280:	0affff9c 	beq	4620f8 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x90>
  462284:	e5963000 	ldr	r3, [r6]
  462288:	e1a00006 	mov	r0, r6
  46228c:	e1a0e00f 	mov	lr, pc
  462290:	e593f140 	ldr	pc, [r3, #320]
  462294:	e1d613db 	ldrsb	r1, [r6, #59]
  462298:	ebfda4d8 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  46229c:	e1a00006 	mov	r0, r6
  4622a0:	ebfda596 	bl	3cb900 <_ZN11LevelObject13hideHighlightEv>
  4622a4:	eaffff93 	b	4620f8 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x90>
  4622a8:	e5963000 	ldr	r3, [r6]
  4622ac:	e1a00006 	mov	r0, r6
  4622b0:	e1a0e00f 	mov	lr, pc
  4622b4:	e593f140 	ldr	pc, [r3, #320]
  4622b8:	e3500000 	cmp	r0, #0	; 0x0
  4622bc:	0affffcc 	beq	4621f4 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x18c>
  4622c0:	e5963000 	ldr	r3, [r6]
  4622c4:	e1a00006 	mov	r0, r6
  4622c8:	e1a0e00f 	mov	lr, pc
  4622cc:	e593f140 	ldr	pc, [r3, #320]
  4622d0:	e3e01000 	mvn	r1, #0	; 0x0
  4622d4:	ebfda4c9 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  4622d8:	eaffffc5 	b	4621f4 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x18c>
  4622dc:	e1cd00d0 	ldrd	r0, [sp]
  4622e0:	e3a03000 	mov	r3, #0	; 0x0
  4622e4:	e3a02008 	mov	r2, #8	; 0x8
  4622e8:	e0000002 	and	r0, r0, r2
  4622ec:	e0011003 	and	r1, r1, r3
  4622f0:	e1903001 	orrs	r3, r0, r1
  4622f4:	0affff7f 	beq	4620f8 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x90>
  4622f8:	e5963000 	ldr	r3, [r6]
  4622fc:	e1a00006 	mov	r0, r6
  462300:	e1a0e00f 	mov	lr, pc
  462304:	e593f098 	ldr	pc, [r3, #152]
  462308:	e3500000 	cmp	r0, #0	; 0x0
  46230c:	0affff79 	beq	4620f8 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x90>
  462310:	eaffffa0 	b	462198 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x130>
  462314:	e5963000 	ldr	r3, [r6]
  462318:	e1a00006 	mov	r0, r6
  46231c:	e3a010a8 	mov	r1, #168	; 0xa8
  462320:	e1a0e00f 	mov	lr, pc
  462324:	e593f024 	ldr	pc, [r3, #36]
  462328:	e3500000 	cmp	r0, #0	; 0x0
  46232c:	1affff99 	bne	462198 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x130>
  462330:	eaffff6d 	b	4620ec <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb+0x84>
  462334:	00003600 	.word	0x00003600
  462338:	00a23418 	.word	0x00a23418

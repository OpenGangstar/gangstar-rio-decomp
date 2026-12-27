/* _ZN14ScriptCommands15StoryWaitEscape6updateEi
 * ScriptCommands::StoryWaitEscape::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14830
 * Address: 0x0060f144  Size: 0x274
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14830
 * Status: analysis listing
 */

0060f144 <_ZN14ScriptCommands15StoryWaitEscape6updateEi>:
  60f144:	e59f3260 	ldr	r3, [pc, #608]	; 60f3ac <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x268>
  60f148:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  60f14c:	e79f3003 	ldr	r3, [pc, r3]
  60f150:	e24dd00c 	sub	sp, sp, #12	; 0xc
  60f154:	e1a06000 	mov	r6, r0
  60f158:	e5d33000 	ldrb	r3, [r3]
  60f15c:	e3530000 	cmp	r3, #0	; 0x0
  60f160:	13a01000 	movne	r1, #0	; 0x0
  60f164:	158d1004 	strne	r1, [sp, #4]
  60f168:	1a00006d 	bne	60f324 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x1e0>
  60f16c:	e59f323c 	ldr	r3, [pc, #572]	; 60f3b0 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x26c>
  60f170:	e79f3003 	ldr	r3, [pc, r3]
  60f174:	e5d33000 	ldrb	r3, [r3]
  60f178:	e3530000 	cmp	r3, #0	; 0x0
  60f17c:	1a000085 	bne	60f398 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x254>
  60f180:	ebf94745 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60f184:	ebf94afe 	bl	461d84 <_ZNK12StoryManager13getEscapeListEv>
  60f188:	e5905000 	ldr	r5, [r0]
  60f18c:	ebf94742 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60f190:	ebf94afb 	bl	461d84 <_ZNK12StoryManager13getEscapeListEv>
  60f194:	e5907004 	ldr	r7, [r0, #4]
  60f198:	e1550007 	cmp	r5, r7
  60f19c:	0a00005c 	beq	60f314 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x1d0>
  60f1a0:	e3a03001 	mov	r3, #1	; 0x1
  60f1a4:	e58d3004 	str	r3, [sp, #4]
  60f1a8:	ea000009 	b	60f1d4 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x90>
  60f1ac:	e1a0200a 	mov	r2, sl
  60f1b0:	e1a00006 	mov	r0, r6
  60f1b4:	e1a01004 	mov	r1, r4
  60f1b8:	eb00007e 	bl	60f3b8 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti>
  60f1bc:	e3500000 	cmp	r0, #0	; 0x0
  60f1c0:	058d0004 	streq	r0, [sp, #4]
  60f1c4:	1a000022 	bne	60f254 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x110>
  60f1c8:	e2855008 	add	r5, r5, #8	; 0x8
  60f1cc:	e1570005 	cmp	r7, r5
  60f1d0:	0a00004c 	beq	60f308 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x1c4>
  60f1d4:	e5954000 	ldr	r4, [r5]
  60f1d8:	e3a09000 	mov	r9, #0	; 0x0
  60f1dc:	e3a08002 	mov	r8, #2	; 0x2
  60f1e0:	e595a004 	ldr	sl, [r5, #4]
  60f1e4:	e594304c 	ldr	r3, [r4, #76]
  60f1e8:	e1c301d8 	ldrd	r0, [r3, #24]
  60f1ec:	e0002008 	and	r2, r0, r8
  60f1f0:	e0013009 	and	r3, r1, r9
  60f1f4:	e1929003 	orrs	r9, r2, r3
  60f1f8:	0affffeb 	beq	60f1ac <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x68>
  60f1fc:	e5943000 	ldr	r3, [r4]
  60f200:	e1a00004 	mov	r0, r4
  60f204:	e1a0e00f 	mov	lr, pc
  60f208:	e593f140 	ldr	pc, [r3, #320]
  60f20c:	e3500000 	cmp	r0, #0	; 0x0
  60f210:	0a00005c 	beq	60f388 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x244>
  60f214:	e5943000 	ldr	r3, [r4]
  60f218:	e1a00004 	mov	r0, r4
  60f21c:	e1a0e00f 	mov	lr, pc
  60f220:	e593f140 	ldr	pc, [r3, #320]
  60f224:	e1d413db 	ldrsb	r1, [r4, #59]
  60f228:	ebf6f0f4 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60f22c:	e1a00004 	mov	r0, r4
  60f230:	e3a01000 	mov	r1, #0	; 0x0
  60f234:	ebf6f1bb 	bl	3cb928 <_ZN11LevelObject19setHighlightVisibleEb>
  60f238:	e1a0200a 	mov	r2, sl
  60f23c:	e1a00006 	mov	r0, r6
  60f240:	e1a01004 	mov	r1, r4
  60f244:	eb00005b 	bl	60f3b8 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti>
  60f248:	e3500000 	cmp	r0, #0	; 0x0
  60f24c:	058d0004 	streq	r0, [sp, #4]
  60f250:	0affffdc 	beq	60f1c8 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x84>
  60f254:	e5943000 	ldr	r3, [r4]
  60f258:	e1a00004 	mov	r0, r4
  60f25c:	e1a0e00f 	mov	lr, pc
  60f260:	e593f098 	ldr	pc, [r3, #152]
  60f264:	e3500000 	cmp	r0, #0	; 0x0
  60f268:	0affffd6 	beq	60f1c8 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x84>
  60f26c:	e1a00004 	mov	r0, r4
  60f270:	ebff75b8 	bl	5ec958 <_ZNK11LevelObject12hasHighlightEv>
  60f274:	e3500000 	cmp	r0, #0	; 0x0
  60f278:	0affffd2 	beq	60f1c8 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x84>
  60f27c:	e594304c 	ldr	r3, [r4, #76]
  60f280:	e3a09000 	mov	r9, #0	; 0x0
  60f284:	e3a08002 	mov	r8, #2	; 0x2
  60f288:	e1c301d8 	ldrd	r0, [r3, #24]
  60f28c:	e0002008 	and	r2, r0, r8
  60f290:	e0013009 	and	r3, r1, r9
  60f294:	e1929003 	orrs	r9, r2, r3
  60f298:	1a000024 	bne	60f330 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x1ec>
  60f29c:	e3e01000 	mvn	r1, #0	; 0x0
  60f2a0:	e1a00004 	mov	r0, r4
  60f2a4:	ebf6f0d5 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60f2a8:	ebf5ee12 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  60f2ac:	e1a00004 	mov	r0, r4
  60f2b0:	e3a01000 	mov	r1, #0	; 0x0
  60f2b4:	e3a02001 	mov	r2, #1	; 0x1
  60f2b8:	ebf84492 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60f2bc:	ebf605d2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60f2c0:	e1a09000 	mov	r9, r0
  60f2c4:	e5b9b0fc 	ldr	fp, [r9, #252]!
  60f2c8:	e15b0009 	cmp	fp, r9
  60f2cc:	1a000003 	bne	60f2e0 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x19c>
  60f2d0:	eaffffbc 	b	60f1c8 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x84>
  60f2d4:	e159000a 	cmp	r9, sl
  60f2d8:	e1a0b00a 	mov	fp, sl
  60f2dc:	0affffb9 	beq	60f1c8 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x84>
  60f2e0:	e59b3008 	ldr	r3, [fp, #8]
  60f2e4:	e59ba000 	ldr	sl, [fp]
  60f2e8:	e1540003 	cmp	r4, r3
  60f2ec:	1afffff8 	bne	60f2d4 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x190>
  60f2f0:	e1a0000b 	mov	r0, fp
  60f2f4:	eb18b04f 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  60f2f8:	e1a0000b 	mov	r0, fp
  60f2fc:	e3a01000 	mov	r1, #0	; 0x0
  60f300:	ebf5f41e 	bl	38c380 <_Z10CustomFreePvi>
  60f304:	eafffff2 	b	60f2d4 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x190>
  60f308:	e59d1004 	ldr	r1, [sp, #4]
  60f30c:	e3510000 	cmp	r1, #0	; 0x0
  60f310:	0a000003 	beq	60f324 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x1e0>
  60f314:	e1a00006 	mov	r0, r6
  60f318:	e3a03001 	mov	r3, #1	; 0x1
  60f31c:	e58d3004 	str	r3, [sp, #4]
  60f320:	eb00005d 	bl	60f49c <_ZN14ScriptCommands15StoryWaitEscape5cleanEv>
  60f324:	e59d0004 	ldr	r0, [sp, #4]
  60f328:	e28dd00c 	add	sp, sp, #12	; 0xc
  60f32c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  60f330:	e5943000 	ldr	r3, [r4]
  60f334:	e1a00004 	mov	r0, r4
  60f338:	e1a0e00f 	mov	lr, pc
  60f33c:	e593f140 	ldr	pc, [r3, #320]
  60f340:	e3500000 	cmp	r0, #0	; 0x0
  60f344:	0affffd4 	beq	60f29c <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x158>
  60f348:	e5943000 	ldr	r3, [r4]
  60f34c:	e1a00004 	mov	r0, r4
  60f350:	e1a0e00f 	mov	lr, pc
  60f354:	e593f140 	ldr	pc, [r3, #320]
  60f358:	e1a0a000 	mov	sl, r0
  60f35c:	ebff757d 	bl	5ec958 <_ZNK11LevelObject12hasHighlightEv>
  60f360:	e3500000 	cmp	r0, #0	; 0x0
  60f364:	0affffcc 	beq	60f29c <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x158>
  60f368:	e1da23db 	ldrsb	r2, [sl, #59]
  60f36c:	e1d433db 	ldrsb	r3, [r4, #59]
  60f370:	e1520003 	cmp	r2, r3
  60f374:	1affffc8 	bne	60f29c <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x158>
  60f378:	e1a0000a 	mov	r0, sl
  60f37c:	e3e01000 	mvn	r1, #0	; 0x0
  60f380:	ebf6f09e 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60f384:	eaffffc4 	b	60f29c <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x158>
  60f388:	e1a00004 	mov	r0, r4
  60f38c:	e3a01001 	mov	r1, #1	; 0x1
  60f390:	ebf6f164 	bl	3cb928 <_ZN11LevelObject19setHighlightVisibleEb>
  60f394:	eaffff84 	b	60f1ac <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x68>
  60f398:	e1a01000 	mov	r1, r0
  60f39c:	e59f0010 	ldr	r0, [pc, #16]	; 60f3b4 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x270>
  60f3a0:	e08f0000 	add	r0, pc, r0
  60f3a4:	eb0bd6d7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60f3a8:	eaffff74 	b	60f180 <_ZN14ScriptCommands15StoryWaitEscape6updateEi+0x3c>
  60f3ac:	00877a98 	.word	0x00877a98
  60f3b0:	0087a818 	.word	0x0087a818
  60f3b4:	007455cc 	.word	0x007455cc

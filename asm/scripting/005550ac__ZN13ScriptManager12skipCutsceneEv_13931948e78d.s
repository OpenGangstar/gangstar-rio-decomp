/* _ZN13ScriptManager12skipCutsceneEv
 * ScriptManager::skipCutscene()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15430
 * Address: 0x005550ac  Size: 0x2b4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 15430
 * Status: analysis listing
 */

005550ac <_ZN13ScriptManager12skipCutsceneEv>:
  5550ac:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5550b0:	e24dd034 	sub	sp, sp, #52	; 0x34
  5550b4:	e1a04000 	mov	r4, r0
  5550b8:	eb00060e 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  5550bc:	e59f5270 	ldr	r5, [pc, #624]	; 555334 <_ZN13ScriptManager12skipCutsceneEv+0x288>
  5550c0:	e08f5005 	add	r5, pc, r5
  5550c4:	e2506000 	subs	r6, r0, #0	; 0x0
  5550c8:	0a000001 	beq	5550d4 <_ZN13ScriptManager12skipCutsceneEv+0x28>
  5550cc:	e28dd034 	add	sp, sp, #52	; 0x34
  5550d0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5550d4:	e59f025c 	ldr	r0, [pc, #604]	; 555338 <_ZN13ScriptManager12skipCutsceneEv+0x28c>
  5550d8:	e08f0000 	add	r0, pc, r0
  5550dc:	eb0ebf89 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5550e0:	e5943540 	ldr	r3, [r4, #1344]
  5550e4:	e3530000 	cmp	r3, #0	; 0x0
  5550e8:	0a00006f 	beq	5552ac <_ZN13ScriptManager12skipCutsceneEv+0x200>
  5550ec:	e5948548 	ldr	r8, [r4, #1352]
  5550f0:	e1a00008 	mov	r0, r8
  5550f4:	e5983000 	ldr	r3, [r8]
  5550f8:	e5937010 	ldr	r7, [r3, #16]
  5550fc:	e1a0e00f 	mov	lr, pc
  555100:	e593f034 	ldr	pc, [r3, #52]
  555104:	e1a01000 	mov	r1, r0
  555108:	e1a00008 	mov	r0, r8
  55510c:	e12fff37 	blx	r7
  555110:	e5943568 	ldr	r3, [r4, #1384]
  555114:	e3530000 	cmp	r3, #0	; 0x0
  555118:	da000022 	ble	5551a8 <_ZN13ScriptManager12skipCutsceneEv+0xfc>
  55511c:	e59f2218 	ldr	r2, [pc, #536]	; 55533c <_ZN13ScriptManager12skipCutsceneEv+0x290>
  555120:	e59f7218 	ldr	r7, [pc, #536]	; 555340 <_ZN13ScriptManager12skipCutsceneEv+0x294>
  555124:	e59fa218 	ldr	sl, [pc, #536]	; 555344 <_ZN13ScriptManager12skipCutsceneEv+0x298>
  555128:	e7958002 	ldr	r8, [r5, r2]
  55512c:	e59f9214 	ldr	r9, [pc, #532]	; 555348 <_ZN13ScriptManager12skipCutsceneEv+0x29c>
  555130:	ea00000b 	b	555164 <_ZN13ScriptManager12skipCutsceneEv+0xb8>
  555134:	e594355c 	ldr	r3, [r4, #1372]
  555138:	e3a02000 	mov	r2, #0	; 0x0
  55513c:	e7950007 	ldr	r0, [r5, r7]
  555140:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  555144:	e2866001 	add	r6, r6, #1	; 0x1
  555148:	eb00056c 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  55514c:	e3e01000 	mvn	r1, #0	; 0x0
  555150:	e3a02000 	mov	r2, #0	; 0x0
  555154:	ebfcb7e1 	bl	4830e0 <_ZN6Script6rewindEib>
  555158:	e5943568 	ldr	r3, [r4, #1384]
  55515c:	e1530006 	cmp	r3, r6
  555160:	da000010 	ble	5551a8 <_ZN13ScriptManager12skipCutsceneEv+0xfc>
  555164:	e5983000 	ldr	r3, [r8]
  555168:	e3130001 	tst	r3, #1	; 0x1
  55516c:	1afffff0 	bne	555134 <_ZN13ScriptManager12skipCutsceneEv+0x88>
  555170:	e1a00008 	mov	r0, r8
  555174:	ebf86f4f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  555178:	e3500000 	cmp	r0, #0	; 0x0
  55517c:	0affffec 	beq	555134 <_ZN13ScriptManager12skipCutsceneEv+0x88>
  555180:	e795b007 	ldr	fp, [r5, r7]
  555184:	e1a0000b 	mov	r0, fp
  555188:	ebfff014 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  55518c:	e1a00008 	mov	r0, r8
  555190:	ebf86ff6 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  555194:	e1a0000b 	mov	r0, fp
  555198:	e795100a 	ldr	r1, [r5, sl]
  55519c:	e7952009 	ldr	r2, [r5, r9]
  5551a0:	ebf86e1e 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5551a4:	eaffffe2 	b	555134 <_ZN13ScriptManager12skipCutsceneEv+0x88>
  5551a8:	e1a00004 	mov	r0, r4
  5551ac:	eb0005bb 	bl	5568a0 <_ZN13ScriptManager20skipBlockingCommandsEv>
  5551b0:	e59f0194 	ldr	r0, [pc, #404]	; 55534c <_ZN13ScriptManager12skipCutsceneEv+0x2a0>
  5551b4:	e3a03001 	mov	r3, #1	; 0x1
  5551b8:	e5c43021 	strb	r3, [r4, #33]
  5551bc:	e08f0000 	add	r0, pc, r0
  5551c0:	eb0ebf50 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5551c4:	e594355c 	ldr	r3, [r4, #1372]
  5551c8:	e5942560 	ldr	r2, [r4, #1376]
  5551cc:	e0632002 	rsb	r2, r3, r2
  5551d0:	e1b02122 	lsrs	r2, r2, #2
  5551d4:	0a000052 	beq	555324 <_ZN13ScriptManager12skipCutsceneEv+0x278>
  5551d8:	e59f215c 	ldr	r2, [pc, #348]	; 55533c <_ZN13ScriptManager12skipCutsceneEv+0x290>
  5551dc:	e3a08000 	mov	r8, #0	; 0x0
  5551e0:	e59f9168 	ldr	r9, [pc, #360]	; 555350 <_ZN13ScriptManager12skipCutsceneEv+0x2a4>
  5551e4:	e1a06008 	mov	r6, r8
  5551e8:	e59f7150 	ldr	r7, [pc, #336]	; 555340 <_ZN13ScriptManager12skipCutsceneEv+0x294>
  5551ec:	e795a002 	ldr	sl, [r5, r2]
  5551f0:	e08f9009 	add	r9, pc, r9
  5551f4:	e59f214c 	ldr	r2, [pc, #332]	; 555348 <_ZN13ScriptManager12skipCutsceneEv+0x29c>
  5551f8:	e59fb144 	ldr	fp, [pc, #324]	; 555344 <_ZN13ScriptManager12skipCutsceneEv+0x298>
  5551fc:	e58d2004 	str	r2, [sp, #4]
  555200:	ea000013 	b	555254 <_ZN13ScriptManager12skipCutsceneEv+0x1a8>
  555204:	e7931108 	ldr	r1, [r3, r8, lsl #2]
  555208:	e3a02000 	mov	r2, #0	; 0x0
  55520c:	e7950007 	ldr	r0, [r5, r7]
  555210:	eb00053a 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  555214:	e2508000 	subs	r8, r0, #0	; 0x0
  555218:	0a000003 	beq	55522c <_ZN13ScriptManager12skipCutsceneEv+0x180>
  55521c:	ebfcb91a 	bl	48368c <_ZN6Script3runEv>
  555220:	e1a00008 	mov	r0, r8
  555224:	e3a01000 	mov	r1, #0	; 0x0
  555228:	ebfcb801 	bl	483234 <_ZN6Script6updateEi>
  55522c:	e1a01006 	mov	r1, r6
  555230:	e1a00009 	mov	r0, r9
  555234:	eb0ebf33 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  555238:	e594355c 	ldr	r3, [r4, #1372]
  55523c:	e5942560 	ldr	r2, [r4, #1376]
  555240:	e2866001 	add	r6, r6, #1	; 0x1
  555244:	e1a08006 	mov	r8, r6
  555248:	e0632002 	rsb	r2, r3, r2
  55524c:	e1560142 	cmp	r6, r2, asr #2
  555250:	2a000033 	bcs	555324 <_ZN13ScriptManager12skipCutsceneEv+0x278>
  555254:	e59a2000 	ldr	r2, [sl]
  555258:	e3120001 	tst	r2, #1	; 0x1
  55525c:	1affffe8 	bne	555204 <_ZN13ScriptManager12skipCutsceneEv+0x158>
  555260:	e1a0000a 	mov	r0, sl
  555264:	ebf86f13 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  555268:	e3500000 	cmp	r0, #0	; 0x0
  55526c:	0594355c 	ldreq	r3, [r4, #1372]
  555270:	0affffe3 	beq	555204 <_ZN13ScriptManager12skipCutsceneEv+0x158>
  555274:	e7953007 	ldr	r3, [r5, r7]
  555278:	e1a00003 	mov	r0, r3
  55527c:	e58d3000 	str	r3, [sp]
  555280:	ebffefd6 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  555284:	e1a0000a 	mov	r0, sl
  555288:	ebf86fb8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  55528c:	e59d3000 	ldr	r3, [sp]
  555290:	e795100b 	ldr	r1, [r5, fp]
  555294:	e1a00003 	mov	r0, r3
  555298:	e59d3004 	ldr	r3, [sp, #4]
  55529c:	e7952003 	ldr	r2, [r5, r3]
  5552a0:	ebf86dde 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5552a4:	e594355c 	ldr	r3, [r4, #1372]
  5552a8:	eaffffd5 	b	555204 <_ZN13ScriptManager12skipCutsceneEv+0x158>
  5552ac:	e5d45021 	ldrb	r5, [r4, #33]
  5552b0:	e3550000 	cmp	r5, #0	; 0x0
  5552b4:	1a00001a 	bne	555324 <_ZN13ScriptManager12skipCutsceneEv+0x278>
  5552b8:	e594300c 	ldr	r3, [r4, #12]
  5552bc:	e3530002 	cmp	r3, #2	; 0x2
  5552c0:	1a000017 	bne	555324 <_ZN13ScriptManager12skipCutsceneEv+0x278>
  5552c4:	ebf8ee99 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5552c8:	e59f2084 	ldr	r2, [pc, #132]	; 555354 <_ZN13ScriptManager12skipCutsceneEv+0x2a8>
  5552cc:	e28d6008 	add	r6, sp, #8	; 0x8
  5552d0:	e1a03005 	mov	r3, r5
  5552d4:	e08f2002 	add	r2, pc, r2
  5552d8:	e1a01000 	mov	r1, r0
  5552dc:	e1a00006 	mov	r0, r6
  5552e0:	eb0019d9 	bl	55ba4c <_ZNSt6vectorI15CineMeshMapping13GameAllocatorIS0_EED1Ev+0x170>
  5552e4:	e1a00006 	mov	r0, r6
  5552e8:	eb0f0d42 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5552ec:	e1a00004 	mov	r0, r4
  5552f0:	eb000893 	bl	557544 <_ZN13ScriptManager17rewindToCineStartEv>
  5552f4:	e1a00004 	mov	r0, r4
  5552f8:	eb000568 	bl	5568a0 <_ZN13ScriptManager20skipBlockingCommandsEv>
  5552fc:	e3a03001 	mov	r3, #1	; 0x1
  555300:	e5c43021 	strb	r3, [r4, #33]
  555304:	ebfc2ee4 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555308:	e1a01005 	mov	r1, r5
  55530c:	e5900004 	ldr	r0, [r0, #4]
  555310:	eb01dca0 	bl	5cc598 <_ZN7Mission6updateEi>
  555314:	ebf98b91 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  555318:	e59f0038 	ldr	r0, [pc, #56]	; 555358 <_ZN13ScriptManager12skipCutsceneEv+0x2ac>
  55531c:	e08f0000 	add	r0, pc, r0
  555320:	eb0ebef8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  555324:	e59f0030 	ldr	r0, [pc, #48]	; 55535c <_ZN13ScriptManager12skipCutsceneEv+0x2b0>
  555328:	e08f0000 	add	r0, pc, r0
  55532c:	eb0ebef5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  555330:	eaffff65 	b	5550cc <_ZN13ScriptManager12skipCutsceneEv+0x20>
  555334:	009303e4 	.word	0x009303e4
  555338:	007f6cb8 	.word	0x007f6cb8
  55533c:	00001684 	.word	0x00001684
  555340:	00000e9c 	.word	0x00000e9c
  555344:	00004830 	.word	0x00004830
  555348:	00001838 	.word	0x00001838
  55534c:	007f6bec 	.word	0x007f6bec
  555350:	007f6bd0 	.word	0x007f6bd0
  555354:	007f6b08 	.word	0x007f6b08
  555358:	007f6ad8 	.word	0x007f6ad8
  55535c:	007f6ae4 	.word	0x007f6ae4

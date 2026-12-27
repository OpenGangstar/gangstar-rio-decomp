/* _ZN8Behavior14resolveScriptsEv
 * Behavior::resolveScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14900
 * Address: 0x0044f480  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 14900
 * Status: analysis listing
 */

0044f480 <_ZN8Behavior14resolveScriptsEv>:
  44f480:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44f484:	e59f7120 	ldr	r7, [pc, #288]	; 44f5ac <_ZN8Behavior14resolveScriptsEv+0x12c>
  44f488:	e59f3120 	ldr	r3, [pc, #288]	; 44f5b0 <_ZN8Behavior14resolveScriptsEv+0x130>
  44f48c:	e1a06000 	mov	r6, r0
  44f490:	e08f7007 	add	r7, pc, r7
  44f494:	e7974003 	ldr	r4, [r7, r3]
  44f498:	e5943000 	ldr	r3, [r4]
  44f49c:	e3130001 	tst	r3, #1	; 0x1
  44f4a0:	0a000030 	beq	44f568 <_ZN8Behavior14resolveScriptsEv+0xe8>
  44f4a4:	e596102c 	ldr	r1, [r6, #44]
  44f4a8:	e3710001 	cmn	r1, #1	; 0x1
  44f4ac:	0a000004 	beq	44f4c4 <_ZN8Behavior14resolveScriptsEv+0x44>
  44f4b0:	e59f30fc 	ldr	r3, [pc, #252]	; 44f5b4 <_ZN8Behavior14resolveScriptsEv+0x134>
  44f4b4:	e3a02001 	mov	r2, #1	; 0x1
  44f4b8:	e7970003 	ldr	r0, [r7, r3]
  44f4bc:	eb041c8f 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  44f4c0:	e5860018 	str	r0, [r6, #24]
  44f4c4:	e5961030 	ldr	r1, [r6, #48]
  44f4c8:	e3710001 	cmn	r1, #1	; 0x1
  44f4cc:	0a000004 	beq	44f4e4 <_ZN8Behavior14resolveScriptsEv+0x64>
  44f4d0:	e59f30dc 	ldr	r3, [pc, #220]	; 44f5b4 <_ZN8Behavior14resolveScriptsEv+0x134>
  44f4d4:	e3a02001 	mov	r2, #1	; 0x1
  44f4d8:	e7970003 	ldr	r0, [r7, r3]
  44f4dc:	eb041c87 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  44f4e0:	e586001c 	str	r0, [r6, #28]
  44f4e4:	e5961034 	ldr	r1, [r6, #52]
  44f4e8:	e3710001 	cmn	r1, #1	; 0x1
  44f4ec:	0a000004 	beq	44f504 <_ZN8Behavior14resolveScriptsEv+0x84>
  44f4f0:	e59f30bc 	ldr	r3, [pc, #188]	; 44f5b4 <_ZN8Behavior14resolveScriptsEv+0x134>
  44f4f4:	e3a02001 	mov	r2, #1	; 0x1
  44f4f8:	e7970003 	ldr	r0, [r7, r3]
  44f4fc:	eb041c7f 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  44f500:	e5860020 	str	r0, [r6, #32]
  44f504:	e59f80a8 	ldr	r8, [pc, #168]	; 44f5b4 <_ZN8Behavior14resolveScriptsEv+0x134>
  44f508:	e2866008 	add	r6, r6, #8	; 0x8
  44f50c:	e3a0a000 	mov	sl, #0	; 0x0
  44f510:	e4960004 	ldr	r0, [r6], #4
  44f514:	e3500000 	cmp	r0, #0	; 0x0
  44f518:	c3a04000 	movgt	r4, #0	; 0x0
  44f51c:	da00000d 	ble	44f558 <_ZN8Behavior14resolveScriptsEv+0xd8>
  44f520:	e5963004 	ldr	r3, [r6, #4]
  44f524:	e3a02001 	mov	r2, #1	; 0x1
  44f528:	e7935104 	ldr	r5, [r3, r4, lsl #2]
  44f52c:	e0844002 	add	r4, r4, r2
  44f530:	e5953004 	ldr	r3, [r5, #4]
  44f534:	e3730001 	cmn	r3, #1	; 0x1
  44f538:	e1a01003 	mov	r1, r3
  44f53c:	0a000003 	beq	44f550 <_ZN8Behavior14resolveScriptsEv+0xd0>
  44f540:	e7970008 	ldr	r0, [r7, r8]
  44f544:	eb041c6d 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  44f548:	e5850010 	str	r0, [r5, #16]
  44f54c:	e5160004 	ldr	r0, [r6, #-4]
  44f550:	e1540000 	cmp	r4, r0
  44f554:	bafffff1 	blt	44f520 <_ZN8Behavior14resolveScriptsEv+0xa0>
  44f558:	e28aa001 	add	sl, sl, #1	; 0x1
  44f55c:	e35a0002 	cmp	sl, #2	; 0x2
  44f560:	1affffea 	bne	44f510 <_ZN8Behavior14resolveScriptsEv+0x90>
  44f564:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44f568:	e1a00004 	mov	r0, r4
  44f56c:	ebfc8651 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  44f570:	e3500000 	cmp	r0, #0	; 0x0
  44f574:	0affffca 	beq	44f4a4 <_ZN8Behavior14resolveScriptsEv+0x24>
  44f578:	e59f3034 	ldr	r3, [pc, #52]	; 44f5b4 <_ZN8Behavior14resolveScriptsEv+0x134>
  44f57c:	e7975003 	ldr	r5, [r7, r3]
  44f580:	e1a00005 	mov	r0, r5
  44f584:	eb040715 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  44f588:	e1a00004 	mov	r0, r4
  44f58c:	ebfc86f7 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  44f590:	e59f3020 	ldr	r3, [pc, #32]	; 44f5b8 <_ZN8Behavior14resolveScriptsEv+0x138>
  44f594:	e1a00005 	mov	r0, r5
  44f598:	e7971003 	ldr	r1, [r7, r3]
  44f59c:	e59f3018 	ldr	r3, [pc, #24]	; 44f5bc <_ZN8Behavior14resolveScriptsEv+0x13c>
  44f5a0:	e7972003 	ldr	r2, [r7, r3]
  44f5a4:	ebfc851d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  44f5a8:	eaffffbd 	b	44f4a4 <_ZN8Behavior14resolveScriptsEv+0x24>
  44f5ac:	00a36014 	.word	0x00a36014
  44f5b0:	00001684 	.word	0x00001684
  44f5b4:	00000e9c 	.word	0x00000e9c
  44f5b8:	00004830 	.word	0x00004830
  44f5bc:	00001838 	.word	0x00001838

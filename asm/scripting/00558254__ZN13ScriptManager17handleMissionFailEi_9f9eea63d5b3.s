/* _ZN13ScriptManager17handleMissionFailEi
 * ScriptManager::handleMissionFail(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16760
 * Address: 0x00558254  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 16760
 * Status: analysis listing
 */

00558254 <_ZN13ScriptManager17handleMissionFailEi>:
  558254:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  558258:	e1a07001 	mov	r7, r1
  55825c:	e5901014 	ldr	r1, [r0, #20]
  558260:	eb00008c 	bl	558498 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  558264:	e59f40f8 	ldr	r4, [pc, #248]	; 558364 <_ZN13ScriptManager17handleMissionFailEi+0x110>
  558268:	e08f4004 	add	r4, pc, r4
  55826c:	e2505000 	subs	r5, r0, #0	; 0x0
  558270:	1a000021 	bne	5582fc <_ZN13ScriptManager17handleMissionFailEi+0xa8>
  558274:	e2176004 	ands	r6, r7, #4	; 0x4
  558278:	1a00002c 	bne	558330 <_ZN13ScriptManager17handleMissionFailEi+0xdc>
  55827c:	e2177020 	ands	r7, r7, #32	; 0x20
  558280:	1a000010 	bne	5582c8 <_ZN13ScriptManager17handleMissionFailEi+0x74>
  558284:	ebf8e265 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  558288:	e59f10d8 	ldr	r1, [pc, #216]	; 558368 <_ZN13ScriptManager17handleMissionFailEi+0x114>
  55828c:	e1a02007 	mov	r2, r7
  558290:	e08f1001 	add	r1, pc, r1
  558294:	ebfff926 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  558298:	e1a04000 	mov	r4, r0
  55829c:	e1a00004 	mov	r0, r4
  5582a0:	ebfcacf9 	bl	48368c <_ZN6Script3runEv>
  5582a4:	e1a00004 	mov	r0, r4
  5582a8:	e3a01000 	mov	r1, #0	; 0x0
  5582ac:	ebfcabe0 	bl	483234 <_ZN6Script6updateEi>
  5582b0:	ebf8e25a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5582b4:	e3e02000 	mvn	r2, #0	; 0x0
  5582b8:	e1a01004 	mov	r1, r4
  5582bc:	e1a03002 	mov	r3, r2
  5582c0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5582c4:	eafffb31 	b	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  5582c8:	e59f309c 	ldr	r3, [pc, #156]	; 55836c <_ZN13ScriptManager17handleMissionFailEi+0x118>
  5582cc:	e3001183 	movw	r1, #387	; 0x183
  5582d0:	e3a02001 	mov	r2, #1	; 0x1
  5582d4:	e7943003 	ldr	r3, [r4, r3]
  5582d8:	e5930000 	ldr	r0, [r3]
  5582dc:	ebfd71af 	bl	4b49a0 <_ZN6Player7RespawnEib>
  5582e0:	ebf8e24e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5582e4:	e59f1084 	ldr	r1, [pc, #132]	; 558370 <_ZN13ScriptManager17handleMissionFailEi+0x11c>
  5582e8:	e1a02006 	mov	r2, r6
  5582ec:	e08f1001 	add	r1, pc, r1
  5582f0:	ebfff90f 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5582f4:	e1a04000 	mov	r4, r0
  5582f8:	eaffffe7 	b	55829c <_ZN13ScriptManager17handleMissionFailEi+0x48>
  5582fc:	e59f3070 	ldr	r3, [pc, #112]	; 558374 <_ZN13ScriptManager17handleMissionFailEi+0x120>
  558300:	e7943003 	ldr	r3, [r4, r3]
  558304:	e5930000 	ldr	r0, [r3]
  558308:	ebfd6e89 	bl	4b3d34 <_ZN6Player12switchPlayerEPS_>
  55830c:	e3170004 	tst	r7, #4	; 0x4
  558310:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  558314:	e59f3050 	ldr	r3, [pc, #80]	; 55836c <_ZN13ScriptManager17handleMissionFailEi+0x118>
  558318:	e3a01f61 	mov	r1, #388	; 0x184
  55831c:	e3a02001 	mov	r2, #1	; 0x1
  558320:	e7943003 	ldr	r3, [r4, r3]
  558324:	e5930000 	ldr	r0, [r3]
  558328:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  55832c:	eafd719b 	b	4b49a0 <_ZN6Player7RespawnEib>
  558330:	e59f3034 	ldr	r3, [pc, #52]	; 55836c <_ZN13ScriptManager17handleMissionFailEi+0x118>
  558334:	e3a01f61 	mov	r1, #388	; 0x184
  558338:	e3a02001 	mov	r2, #1	; 0x1
  55833c:	e7943003 	ldr	r3, [r4, r3]
  558340:	e5930000 	ldr	r0, [r3]
  558344:	ebfd7195 	bl	4b49a0 <_ZN6Player7RespawnEib>
  558348:	ebf8e234 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  55834c:	e59f1024 	ldr	r1, [pc, #36]	; 558378 <_ZN13ScriptManager17handleMissionFailEi+0x124>
  558350:	e1a02005 	mov	r2, r5
  558354:	e08f1001 	add	r1, pc, r1
  558358:	ebfff8f5 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  55835c:	e1a04000 	mov	r4, r0
  558360:	eaffffcd 	b	55829c <_ZN13ScriptManager17handleMissionFailEi+0x48>
  558364:	0092d23c 	.word	0x0092d23c
  558368:	007f090c 	.word	0x007f090c
  55836c:	00003748 	.word	0x00003748
  558370:	007f0888 	.word	0x007f0888
  558374:	0000460c 	.word	0x0000460c
  558378:	007f0834 	.word	0x007f0834

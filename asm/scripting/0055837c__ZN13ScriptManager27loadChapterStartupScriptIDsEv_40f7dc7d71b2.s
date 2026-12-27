/* _ZN13ScriptManager27loadChapterStartupScriptIDsEv
 * ScriptManager::loadChapterStartupScriptIDs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14103
 * Address: 0x0055837c  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 14103
 * Status: analysis listing
 */

0055837c <_ZN13ScriptManager27loadChapterStartupScriptIDsEv>:
  55837c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  558380:	e59f60fc 	ldr	r6, [pc, #252]	; 558484 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x108>
  558384:	e59f80fc 	ldr	r8, [pc, #252]	; 558488 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x10c>
  558388:	e24dde43 	sub	sp, sp, #1072	; 0x430
  55838c:	e08f6006 	add	r6, pc, r6
  558390:	e24dd008 	sub	sp, sp, #8	; 0x8
  558394:	e28d7018 	add	r7, sp, #24	; 0x18
  558398:	e59f10ec 	ldr	r1, [pc, #236]	; 55848c <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x110>
  55839c:	e7963008 	ldr	r3, [r6, r8]
  5583a0:	e2477004 	sub	r7, r7, #4	; 0x4
  5583a4:	e28d5008 	add	r5, sp, #8	; 0x8
  5583a8:	e1a04000 	mov	r4, r0
  5583ac:	e3a02001 	mov	r2, #1	; 0x1
  5583b0:	e08f1001 	add	r1, pc, r1
  5583b4:	e5933000 	ldr	r3, [r3]
  5583b8:	e2455004 	sub	r5, r5, #4	; 0x4
  5583bc:	e1a00007 	mov	r0, r7
  5583c0:	e58d3434 	str	r3, [sp, #1076]
  5583c4:	ebff779b 	bl	536238 <_ZN9ResStreamC1EPKci>
  5583c8:	e1a01007 	mov	r1, r7
  5583cc:	e3a02000 	mov	r2, #0	; 0x0
  5583d0:	e1a00005 	mov	r0, r5
  5583d4:	ebff73a4 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5583d8:	e1a00005 	mov	r0, r5
  5583dc:	ebff7401 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5583e0:	e59f10a8 	ldr	r1, [pc, #168]	; 558490 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x114>
  5583e4:	e3a03002 	mov	r3, #2	; 0x2
  5583e8:	e3002a27 	movw	r2, #2599	; 0xa27
  5583ec:	e08f1001 	add	r1, pc, r1
  5583f0:	e5840534 	str	r0, [r4, #1332]
  5583f4:	e1a00100 	lsl	r0, r0, #2
  5583f8:	ebf8cfab 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5583fc:	e5943534 	ldr	r3, [r4, #1332]
  558400:	e3530000 	cmp	r3, #0	; 0x0
  558404:	e1a09000 	mov	r9, r0
  558408:	e5840538 	str	r0, [r4, #1336]
  55840c:	da000009 	ble	558438 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xbc>
  558410:	e3a0a000 	mov	sl, #0	; 0x0
  558414:	ea000000 	b	55841c <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0xa0>
  558418:	e5949538 	ldr	r9, [r4, #1336]
  55841c:	e1a00005 	mov	r0, r5
  558420:	ebff73f0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  558424:	e789010a 	str	r0, [r9, sl, lsl #2]
  558428:	e28aa001 	add	sl, sl, #1	; 0x1
  55842c:	e5943534 	ldr	r3, [r4, #1332]
  558430:	e153000a 	cmp	r3, sl
  558434:	cafffff7 	bgt	558418 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x9c>
  558438:	e1a00005 	mov	r0, r5
  55843c:	ebff77e0 	bl	5363c4 <_ZN6Stream5CloseEv>
  558440:	e1a00007 	mov	r0, r7
  558444:	ebff68bc 	bl	53273c <_ZN12BufferStream5CloseEv>
  558448:	e59f3044 	ldr	r3, [pc, #68]	; 558494 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x118>
  55844c:	e1a00007 	mov	r0, r7
  558450:	e7963003 	ldr	r3, [r6, r3]
  558454:	e2833008 	add	r3, r3, #8	; 0x8
  558458:	e58d3004 	str	r3, [sp, #4]
  55845c:	ebff77a8 	bl	536304 <_ZN9ResStreamD1Ev>
  558460:	e7963008 	ldr	r3, [r6, r8]
  558464:	e59d2434 	ldr	r2, [sp, #1076]
  558468:	e5933000 	ldr	r3, [r3]
  55846c:	e1520003 	cmp	r2, r3
  558470:	1a000002 	bne	558480 <_ZN13ScriptManager27loadChapterStartupScriptIDsEv+0x104>
  558474:	e28dd038 	add	sp, sp, #56	; 0x38
  558478:	e28ddb01 	add	sp, sp, #1024	; 0x400
  55847c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  558480:	ebf86169 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  558484:	0092d118 	.word	0x0092d118
  558488:	00004038 	.word	0x00004038
  55848c:	007f3aac 	.word	0x007f3aac
  558490:	007f37b0 	.word	0x007f37b0
  558494:	00003058 	.word	0x00003058

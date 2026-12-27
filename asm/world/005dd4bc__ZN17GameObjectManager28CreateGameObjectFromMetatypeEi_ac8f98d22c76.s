/* _ZN17GameObjectManager28CreateGameObjectFromMetatypeEi
 * GameObjectManager::CreateGameObjectFromMetatype(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33383
 * Address: 0x005dd4bc  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 33383
 * Status: analysis listing
 */

005dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>:
  5dd4bc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5dd4c0:	e1a02181 	lsl	r2, r1, #3
  5dd4c4:	e59f40a8 	ldr	r4, [pc, #168]	; 5dd574 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0xb8>
  5dd4c8:	e0622301 	rsb	r2, r2, r1, lsl #6
  5dd4cc:	e59f10a4 	ldr	r1, [pc, #164]	; 5dd578 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0xbc>
  5dd4d0:	e24dde43 	sub	sp, sp, #1072	; 0x430
  5dd4d4:	e08f4004 	add	r4, pc, r4
  5dd4d8:	e5903010 	ldr	r3, [r0, #16]
  5dd4dc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5dd4e0:	e1a07000 	mov	r7, r0
  5dd4e4:	e7946001 	ldr	r6, [r4, r1]
  5dd4e8:	e0832002 	add	r2, r3, r2
  5dd4ec:	e28d5018 	add	r5, sp, #24	; 0x18
  5dd4f0:	e28d8008 	add	r8, sp, #8	; 0x8
  5dd4f4:	e2455004 	sub	r5, r5, #4	; 0x4
  5dd4f8:	e3a01001 	mov	r1, #1	; 0x1
  5dd4fc:	e5963000 	ldr	r3, [r6]
  5dd500:	e2488004 	sub	r8, r8, #4	; 0x4
  5dd504:	e1a00005 	mov	r0, r5
  5dd508:	e58d3434 	str	r3, [sp, #1076]
  5dd50c:	e5923008 	ldr	r3, [r2, #8]
  5dd510:	e592200c 	ldr	r2, [r2, #12]
  5dd514:	ebfd5426 	bl	5325b4 <_ZN12BufferStreamC1EiiPv>
  5dd518:	e3a02000 	mov	r2, #0	; 0x0
  5dd51c:	e1a01005 	mov	r1, r5
  5dd520:	e1a00008 	mov	r0, r8
  5dd524:	ebfd5f50 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5dd528:	e1a00007 	mov	r0, r7
  5dd52c:	e1a01008 	mov	r1, r8
  5dd530:	ebfffa30 	bl	5dbdf8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream>
  5dd534:	e59f3040 	ldr	r3, [pc, #64]	; 5dd57c <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0xc0>
  5dd538:	e7943003 	ldr	r3, [r4, r3]
  5dd53c:	e2833008 	add	r3, r3, #8	; 0x8
  5dd540:	e58d3004 	str	r3, [sp, #4]
  5dd544:	e1a07000 	mov	r7, r0
  5dd548:	e1a00005 	mov	r0, r5
  5dd54c:	ebfd5440 	bl	532654 <_ZN12BufferStreamD1Ev>
  5dd550:	e59d2434 	ldr	r2, [sp, #1076]
  5dd554:	e5963000 	ldr	r3, [r6]
  5dd558:	e1a00007 	mov	r0, r7
  5dd55c:	e1520003 	cmp	r2, r3
  5dd560:	1a000002 	bne	5dd570 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi+0xb4>
  5dd564:	e28dd038 	add	sp, sp, #56	; 0x38
  5dd568:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5dd56c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5dd570:	ebf64d2d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5dd574:	008a7fd0 	.word	0x008a7fd0
  5dd578:	00004038 	.word	0x00004038
  5dd57c:	00003058 	.word	0x00003058

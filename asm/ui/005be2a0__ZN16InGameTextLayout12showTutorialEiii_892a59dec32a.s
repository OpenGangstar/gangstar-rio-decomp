/* _ZN16InGameTextLayout12showTutorialEiii
 * InGameTextLayout::showTutorial(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3830
 * Address: 0x005be2a0  Size: 0x21c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3830
 * Status: analysis listing
 */

005be2a0 <_ZN16InGameTextLayout12showTutorialEiii>:
  5be2a0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5be2a4:	e59f41f4 	ldr	r4, [pc, #500]	; 5be4a0 <_ZN16InGameTextLayout12showTutorialEiii+0x200>
  5be2a8:	e59f71f4 	ldr	r7, [pc, #500]	; 5be4a4 <_ZN16InGameTextLayout12showTutorialEiii+0x204>
  5be2ac:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  5be2b0:	e08f4004 	add	r4, pc, r4
  5be2b4:	e1a06001 	mov	r6, r1
  5be2b8:	e58d3000 	str	r3, [sp]
  5be2bc:	e1a08002 	mov	r8, r2
  5be2c0:	e7943007 	ldr	r3, [r4, r7]
  5be2c4:	e58d0004 	str	r0, [sp, #4]
  5be2c8:	e5933000 	ldr	r3, [r3]
  5be2cc:	e58d3084 	str	r3, [sp, #132]
  5be2d0:	ebfa8af1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5be2d4:	e5903000 	ldr	r3, [r0]
  5be2d8:	e3130001 	tst	r3, #1	; 0x1
  5be2dc:	0a00004c 	beq	5be414 <_ZN16InGameTextLayout12showTutorialEiii+0x174>
  5be2e0:	e3780001 	cmn	r8, #1	; 0x1
  5be2e4:	03760001 	cmneq	r6, #1	; 0x1
  5be2e8:	1a000050 	bne	5be430 <_ZN16InGameTextLayout12showTutorialEiii+0x190>
  5be2ec:	e59d0000 	ldr	r0, [sp]
  5be2f0:	e3500001 	cmp	r0, #1	; 0x1
  5be2f4:	0a00005a 	beq	5be464 <_ZN16InGameTextLayout12showTutorialEiii+0x1c4>
  5be2f8:	ebf731fe 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5be2fc:	e59000a4 	ldr	r0, [r0, #164]
  5be300:	ebf9e34e 	bl	437040 <_ZN5Radio9hideRadioEv>
  5be304:	e59f319c 	ldr	r3, [pc, #412]	; 5be4a8 <_ZN16InGameTextLayout12showTutorialEiii+0x208>
  5be308:	e3079ae8 	movw	r9, #31464	; 0x7ae8
  5be30c:	e3409001 	movt	r9, #1	; 0x1
  5be310:	e1a01006 	mov	r1, r6
  5be314:	e28d5034 	add	r5, sp, #52	; 0x34
  5be318:	e3a0a000 	mov	sl, #0	; 0x0
  5be31c:	e794b003 	ldr	fp, [r4, r3]
  5be320:	e59b3000 	ldr	r3, [fp]
  5be324:	e7930009 	ldr	r0, [r3, r9]
  5be328:	ebfd9886 	bl	524548 <_ZNK13StringManager9getStringEi>
  5be32c:	e5cda034 	strb	sl, [sp, #52]
  5be330:	e5cda035 	strb	sl, [sp, #53]
  5be334:	e1a01000 	mov	r1, r0
  5be338:	e1a00005 	mov	r0, r5
  5be33c:	eb116bda 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be340:	e59b3000 	ldr	r3, [fp]
  5be344:	e1a01008 	mov	r1, r8
  5be348:	e7930009 	ldr	r0, [r3, r9]
  5be34c:	ebfd987d 	bl	524548 <_ZNK13StringManager9getStringEi>
  5be350:	e5cda040 	strb	sl, [sp, #64]
  5be354:	e5cda041 	strb	sl, [sp, #65]
  5be358:	e1a01000 	mov	r1, r0
  5be35c:	e285000c 	add	r0, r5, #12	; 0xc
  5be360:	eb116bd1 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be364:	eddd6a00 	flds	s13, [sp]
  5be368:	eeb87be6 	fsitod	d7, s13
  5be36c:	e28d2088 	add	r2, sp, #136	; 0x88
  5be370:	e3031128 	movw	r1, #12584	; 0x3128
  5be374:	e303012a 	movw	r0, #12586	; 0x312a
  5be378:	e5cda04d 	strb	sl, [sp, #77]
  5be37c:	e3a03002 	mov	r3, #2	; 0x2
  5be380:	e1560001 	cmp	r6, r1
  5be384:	11560000 	cmpne	r6, r0
  5be388:	e5cd304c 	strb	r3, [sp, #76]
  5be38c:	e285301c 	add	r3, r5, #28	; 0x1c
  5be390:	ec510b17 	vmov	r0, r1, d7
  5be394:	e16203f0 	strd	r0, [r2, #-48]!
  5be398:	e8920003 	ldm	r2, {r0, r1}
  5be39c:	e8830003 	stm	r3, {r0, r1}
  5be3a0:	0a000004 	beq	5be3b8 <_ZN16InGameTextLayout12showTutorialEiii+0x118>
  5be3a4:	e303312c 	movw	r3, #12588	; 0x312c
  5be3a8:	e3032122 	movw	r2, #12578	; 0x3122
  5be3ac:	e1560003 	cmp	r6, r3
  5be3b0:	11560002 	cmpne	r6, r2
  5be3b4:	1a000003 	bne	5be3c8 <_ZN16InGameTextLayout12showTutorialEiii+0x128>
  5be3b8:	e59f30ec 	ldr	r3, [pc, #236]	; 5be4ac <_ZN16InGameTextLayout12showTutorialEiii+0x20c>
  5be3bc:	e3a02001 	mov	r2, #1	; 0x1
  5be3c0:	e7943003 	ldr	r3, [r4, r3]
  5be3c4:	e5c32000 	strb	r2, [r3]
  5be3c8:	e59d3004 	ldr	r3, [sp, #4]
  5be3cc:	e28d6060 	add	r6, sp, #96	; 0x60
  5be3d0:	e1a00006 	mov	r0, r6
  5be3d4:	e5931004 	ldr	r1, [r3, #4]
  5be3d8:	eb11800a 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5be3dc:	e59f10cc 	ldr	r1, [pc, #204]	; 5be4b0 <_ZN16InGameTextLayout12showTutorialEiii+0x210>
  5be3e0:	e1a02005 	mov	r2, r5
  5be3e4:	e3a03003 	mov	r3, #3	; 0x3
  5be3e8:	e08f1001 	add	r1, pc, r1
  5be3ec:	e1a00006 	mov	r0, r6
  5be3f0:	eb0f71cd 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5be3f4:	e1a00006 	mov	r0, r6
  5be3f8:	eb0f6d7a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5be3fc:	e2850018 	add	r0, r5, #24	; 0x18
  5be400:	eb116930 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be404:	e285000c 	add	r0, r5, #12	; 0xc
  5be408:	eb11692e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be40c:	e1a00005 	mov	r0, r5
  5be410:	eb11692c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be414:	e7943007 	ldr	r3, [r4, r7]
  5be418:	e59d2084 	ldr	r2, [sp, #132]
  5be41c:	e5933000 	ldr	r3, [r3]
  5be420:	e1520003 	cmp	r2, r3
  5be424:	1a00001c 	bne	5be49c <_ZN16InGameTextLayout12showTutorialEiii+0x1fc>
  5be428:	e28dd08c 	add	sp, sp, #140	; 0x8c
  5be42c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5be430:	ebf74a3e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5be434:	e59f2078 	ldr	r2, [pc, #120]	; 5be4b4 <_ZN16InGameTextLayout12showTutorialEiii+0x214>
  5be438:	e28d5008 	add	r5, sp, #8	; 0x8
  5be43c:	e3a03000 	mov	r3, #0	; 0x0
  5be440:	e08f2002 	add	r2, pc, r2
  5be444:	e1a01000 	mov	r1, r0
  5be448:	e1a00005 	mov	r0, r5
  5be44c:	eb0025e1 	bl	5c7bd8 <_ZN15MyHostInterfaceD0Ev+0x1e8>
  5be450:	e1a00005 	mov	r0, r5
  5be454:	eb0d68e7 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5be458:	e59d0000 	ldr	r0, [sp]
  5be45c:	e3500001 	cmp	r0, #1	; 0x1
  5be460:	1affffa4 	bne	5be2f8 <_ZN16InGameTextLayout12showTutorialEiii+0x58>
  5be464:	ebf74a9c 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5be468:	e59f1048 	ldr	r1, [pc, #72]	; 5be4b8 <_ZN16InGameTextLayout12showTutorialEiii+0x218>
  5be46c:	e3a0205f 	mov	r2, #95	; 0x5f
  5be470:	e59d3000 	ldr	r3, [sp]
  5be474:	e08f1001 	add	r1, pc, r1
  5be478:	e1a05000 	mov	r5, r0
  5be47c:	e3a00004 	mov	r0, #4	; 0x4
  5be480:	ebf73789 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5be484:	e1a0a000 	mov	sl, r0
  5be488:	ebf7ec7b 	bl	3b967c <_ZN18GSBlockingTutorialC1Ev>
  5be48c:	e1a00005 	mov	r0, r5
  5be490:	e1a0100a 	mov	r1, sl
  5be494:	ebf79f5a 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5be498:	eaffff99 	b	5be304 <_ZN16InGameTextLayout12showTutorialEiii+0x64>
  5be49c:	ebf6c962 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5be4a0:	008c71f4 	.word	0x008c71f4
  5be4a4:	00004038 	.word	0x00004038
  5be4a8:	000047e0 	.word	0x000047e0
  5be4ac:	00004200 	.word	0x00004200
  5be4b0:	007935c0 	.word	0x007935c0
  5be4b4:	00793558 	.word	0x00793558
  5be4b8:	0076bfdc 	.word	0x0076bfdc

/* _ZN9Character11meleeKickedEv
 * Character::meleeKicked()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8849
 * Address: 0x0057d514  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8849
 * Status: analysis listing
 */

0057d514 <_ZN9Character11meleeKickedEv>:
  57d514:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57d518:	e5d0377d 	ldrb	r3, [r0, #1917]
  57d51c:	e59f4120 	ldr	r4, [pc, #288]	; 57d644 <_ZN9Character11meleeKickedEv+0x130>
  57d520:	e24dd008 	sub	sp, sp, #8	; 0x8
  57d524:	e3530000 	cmp	r3, #0	; 0x0
  57d528:	e1a05000 	mov	r5, r0
  57d52c:	e08f4004 	add	r4, pc, r4
  57d530:	1a000002 	bne	57d540 <_ZN9Character11meleeKickedEv+0x2c>
  57d534:	e5d0377c 	ldrb	r3, [r0, #1916]
  57d538:	e3530000 	cmp	r3, #0	; 0x0
  57d53c:	0a000001 	beq	57d548 <_ZN9Character11meleeKickedEv+0x34>
  57d540:	e28dd008 	add	sp, sp, #8	; 0x8
  57d544:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  57d548:	e59f70f8 	ldr	r7, [pc, #248]	; 57d648 <_ZN9Character11meleeKickedEv+0x134>
  57d54c:	e7946007 	ldr	r6, [r4, r7]
  57d550:	e5960000 	ldr	r0, [r6]
  57d554:	e3500000 	cmp	r0, #0	; 0x0
  57d558:	0a00002c 	beq	57d610 <_ZN9Character11meleeKickedEv+0xfc>
  57d55c:	e2856070 	add	r6, r5, #112	; 0x70
  57d560:	e3a02077 	mov	r2, #119	; 0x77
  57d564:	e1a01006 	mov	r1, r6
  57d568:	e1a03006 	mov	r3, r6
  57d56c:	e3a0c042 	mov	ip, #66	; 0x42
  57d570:	e58dc000 	str	ip, [sp]
  57d574:	eb01a165 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  57d578:	e7947007 	ldr	r7, [r4, r7]
  57d57c:	e5970000 	ldr	r0, [r7]
  57d580:	e3500000 	cmp	r0, #0	; 0x0
  57d584:	0a000014 	beq	57d5dc <_ZN9Character11meleeKickedEv+0xc8>
  57d588:	e1a01006 	mov	r1, r6
  57d58c:	e3a02077 	mov	r2, #119	; 0x77
  57d590:	eb01a62f 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57d594:	e3500000 	cmp	r0, #0	; 0x0
  57d598:	daffffe8 	ble	57d540 <_ZN9Character11meleeKickedEv+0x2c>
  57d59c:	e59fc0a8 	ldr	ip, [pc, #168]	; 57d64c <_ZN9Character11meleeKickedEv+0x138>
  57d5a0:	e3a01077 	mov	r1, #119	; 0x77
  57d5a4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57d5a8:	e1a00005 	mov	r0, r5
  57d5ac:	e3a03001 	mov	r3, #1	; 0x1
  57d5b0:	e3a06000 	mov	r6, #0	; 0x0
  57d5b4:	e794c00c 	ldr	ip, [r4, ip]
  57d5b8:	e58d6004 	str	r6, [sp, #4]
  57d5bc:	e58dc000 	str	ip, [sp]
  57d5c0:	ebffe72e 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57d5c4:	e1a00005 	mov	r0, r5
  57d5c8:	e1a02006 	mov	r2, r6
  57d5cc:	e3a01077 	mov	r1, #119	; 0x77
  57d5d0:	e28dd008 	add	sp, sp, #8	; 0x8
  57d5d4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  57d5d8:	eaffa438 	b	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  57d5dc:	e59f106c 	ldr	r1, [pc, #108]	; 57d650 <_ZN9Character11meleeKickedEv+0x13c>
  57d5e0:	e3a020c0 	mov	r2, #192	; 0xc0
  57d5e4:	e3a03001 	mov	r3, #1	; 0x1
  57d5e8:	e3a0004c 	mov	r0, #76	; 0x4c
  57d5ec:	e08f1001 	add	r1, pc, r1
  57d5f0:	ebf83b2d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57d5f4:	e1a08000 	mov	r8, r0
  57d5f8:	eb01a0ae 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57d5fc:	e1a00008 	mov	r0, r8
  57d600:	e5878000 	str	r8, [r7]
  57d604:	eb01a0fc 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57d608:	e5970000 	ldr	r0, [r7]
  57d60c:	eaffffdd 	b	57d588 <_ZN9Character11meleeKickedEv+0x74>
  57d610:	e59f103c 	ldr	r1, [pc, #60]	; 57d654 <_ZN9Character11meleeKickedEv+0x140>
  57d614:	e3a020c0 	mov	r2, #192	; 0xc0
  57d618:	e3a03001 	mov	r3, #1	; 0x1
  57d61c:	e3a0004c 	mov	r0, #76	; 0x4c
  57d620:	e08f1001 	add	r1, pc, r1
  57d624:	ebf83b20 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57d628:	e1a08000 	mov	r8, r0
  57d62c:	eb01a0a1 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57d630:	e1a00008 	mov	r0, r8
  57d634:	e5868000 	str	r8, [r6]
  57d638:	eb01a0ef 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57d63c:	e5960000 	ldr	r0, [r6]
  57d640:	eaffffc5 	b	57d55c <_ZN9Character11meleeKickedEv+0x48>
  57d644:	00907f78 	.word	0x00907f78
  57d648:	00004638 	.word	0x00004638
  57d64c:	00004598 	.word	0x00004598
  57d650:	007b940c 	.word	0x007b940c
  57d654:	007b93d8 	.word	0x007b93d8

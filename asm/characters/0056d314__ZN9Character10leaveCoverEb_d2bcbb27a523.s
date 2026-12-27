/* _ZN9Character10leaveCoverEb
 * Character::leaveCover(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4177
 * Address: 0x0056d314  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4177
 * Status: analysis listing
 */

0056d314 <_ZN9Character10leaveCoverEb>:
  56d314:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  56d318:	e24dd00c 	sub	sp, sp, #12	; 0xc
  56d31c:	e5903000 	ldr	r3, [r0]
  56d320:	e1a04000 	mov	r4, r0
  56d324:	e1a06001 	mov	r6, r1
  56d328:	e1a0e00f 	mov	lr, pc
  56d32c:	e593f144 	ldr	pc, [r3, #324]
  56d330:	e59f5184 	ldr	r5, [pc, #388]	; 56d4bc <_ZN9Character10leaveCoverEb+0x1a8>
  56d334:	e08f5005 	add	r5, pc, r5
  56d338:	e3500000 	cmp	r0, #0	; 0x0
  56d33c:	0a000010 	beq	56d384 <_ZN9Character10leaveCoverEb+0x70>
  56d340:	e5d43556 	ldrb	r3, [r4, #1366]
  56d344:	e3a02000 	mov	r2, #0	; 0x0
  56d348:	e1a00004 	mov	r0, r4
  56d34c:	e58429c0 	str	r2, [r4, #2496]
  56d350:	e1530002 	cmp	r3, r2
  56d354:	e3a01070 	mov	r1, #112	; 0x70
  56d358:	13a02053 	movne	r2, #83	; 0x53
  56d35c:	03a02055 	moveq	r2, #85	; 0x55
  56d360:	eb002791 	bl	5771ac <_ZN9Character9setActionEii>
  56d364:	e1a00004 	mov	r0, r4
  56d368:	e3a01070 	mov	r1, #112	; 0x70
  56d36c:	eb00276e 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  56d370:	e3500000 	cmp	r0, #0	; 0x0
  56d374:	1a000039 	bne	56d460 <_ZN9Character10leaveCoverEb+0x14c>
  56d378:	e1a00004 	mov	r0, r4
  56d37c:	e3a01000 	mov	r1, #0	; 0x0
  56d380:	eb0098e5 	bl	59371c <_ZN9Character13setCoverStateEb>
  56d384:	e3560000 	cmp	r6, #0	; 0x0
  56d388:	0a000021 	beq	56d414 <_ZN9Character10leaveCoverEb+0x100>
  56d38c:	e5d43554 	ldrb	r3, [r4, #1364]
  56d390:	e3530000 	cmp	r3, #0	; 0x0
  56d394:	1a000020 	bne	56d41c <_ZN9Character10leaveCoverEb+0x108>
  56d398:	e3a03000 	mov	r3, #0	; 0x0
  56d39c:	e5c43554 	strb	r3, [r4, #1364]
  56d3a0:	e59f3118 	ldr	r3, [pc, #280]	; 56d4c0 <_ZN9Character10leaveCoverEb+0x1ac>
  56d3a4:	e7956003 	ldr	r6, [r5, r3]
  56d3a8:	e5967000 	ldr	r7, [r6]
  56d3ac:	e3570000 	cmp	r7, #0	; 0x0
  56d3b0:	0a000034 	beq	56d488 <_ZN9Character10leaveCoverEb+0x174>
  56d3b4:	e5943000 	ldr	r3, [r4]
  56d3b8:	e1a00004 	mov	r0, r4
  56d3bc:	e1a0e00f 	mov	lr, pc
  56d3c0:	e593f164 	ldr	pc, [r3, #356]
  56d3c4:	e1a01004 	mov	r1, r4
  56d3c8:	e1a02000 	mov	r2, r0
  56d3cc:	e1a00007 	mov	r0, r7
  56d3d0:	eb01e1db 	bl	5e5b44 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  56d3d4:	e5943000 	ldr	r3, [r4]
  56d3d8:	e1a00004 	mov	r0, r4
  56d3dc:	e1a0e00f 	mov	lr, pc
  56d3e0:	e593f158 	ldr	pc, [r3, #344]
  56d3e4:	e3a02001 	mov	r2, #1	; 0x1
  56d3e8:	e1a00004 	mov	r0, r4
  56d3ec:	e3a01000 	mov	r1, #0	; 0x0
  56d3f0:	eb0035e8 	bl	57ab98 <_ZN9Character16setMoveAnimationEfb>
  56d3f4:	e59f30c8 	ldr	r3, [pc, #200]	; 56d4c4 <_ZN9Character10leaveCoverEb+0x1b0>
  56d3f8:	e5942670 	ldr	r2, [r4, #1648]
  56d3fc:	e7953003 	ldr	r3, [r5, r3]
  56d400:	e3c22020 	bic	r2, r2, #32	; 0x20
  56d404:	e5842670 	str	r2, [r4, #1648]
  56d408:	e5d33000 	ldrb	r3, [r3]
  56d40c:	e3530000 	cmp	r3, #0	; 0x0
  56d410:	1a000008 	bne	56d438 <_ZN9Character10leaveCoverEb+0x124>
  56d414:	e28dd00c 	add	sp, sp, #12	; 0xc
  56d418:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  56d41c:	e59435ac 	ldr	r3, [r4, #1452]
  56d420:	e3530000 	cmp	r3, #0	; 0x0
  56d424:	13a02000 	movne	r2, #0	; 0x0
  56d428:	15933020 	ldrne	r3, [r3, #32]
  56d42c:	159330a4 	ldrne	r3, [r3, #164]
  56d430:	1583200c 	strne	r2, [r3, #12]
  56d434:	eaffffd7 	b	56d398 <_ZN9Character10leaveCoverEb+0x84>
  56d438:	e1a00004 	mov	r0, r4
  56d43c:	ebfff630 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56d440:	e3500000 	cmp	r0, #0	; 0x0
  56d444:	0afffff2 	beq	56d414 <_ZN9Character10leaveCoverEb+0x100>
  56d448:	e59f3078 	ldr	r3, [pc, #120]	; 56d4c8 <_ZN9Character10leaveCoverEb+0x1b4>
  56d44c:	e7953003 	ldr	r3, [r5, r3]
  56d450:	e5930000 	ldr	r0, [r3]
  56d454:	e28dd00c 	add	sp, sp, #12	; 0xc
  56d458:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  56d45c:	eafd2ecb 	b	4b8f90 <_ZN6Player12grenadeAbortEv>
  56d460:	e59fc064 	ldr	ip, [pc, #100]	; 56d4cc <_ZN9Character10leaveCoverEb+0x1b8>
  56d464:	e1a00004 	mov	r0, r4
  56d468:	e3a01070 	mov	r1, #112	; 0x70
  56d46c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56d470:	e3a03001 	mov	r3, #1	; 0x1
  56d474:	e3a0e000 	mov	lr, #0	; 0x0
  56d478:	e795c00c 	ldr	ip, [r5, ip]
  56d47c:	e88d5000 	stm	sp, {ip, lr}
  56d480:	eb00277e 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56d484:	eaffffbb 	b	56d378 <_ZN9Character10leaveCoverEb+0x64>
  56d488:	e59f1040 	ldr	r1, [pc, #64]	; 56d4d0 <_ZN9Character10leaveCoverEb+0x1bc>
  56d48c:	e3a020c0 	mov	r2, #192	; 0xc0
  56d490:	e3a03001 	mov	r3, #1	; 0x1
  56d494:	e3a0004c 	mov	r0, #76	; 0x4c
  56d498:	e08f1001 	add	r1, pc, r1
  56d49c:	ebf87b82 	bl	38c2ac <_Z11CustomAllocjPKcii>
  56d4a0:	e1a07000 	mov	r7, r0
  56d4a4:	eb01e103 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  56d4a8:	e1a00007 	mov	r0, r7
  56d4ac:	e5867000 	str	r7, [r6]
  56d4b0:	eb01e151 	bl	5e59fc <_ZN16AnimationManager4initEv>
  56d4b4:	e5967000 	ldr	r7, [r6]
  56d4b8:	eaffffbd 	b	56d3b4 <_ZN9Character10leaveCoverEb+0xa0>
  56d4bc:	00918170 	.word	0x00918170
  56d4c0:	00004638 	.word	0x00004638
  56d4c4:	00003768 	.word	0x00003768
  56d4c8:	00003748 	.word	0x00003748
  56d4cc:	00002340 	.word	0x00002340
  56d4d0:	007c9560 	.word	0x007c9560

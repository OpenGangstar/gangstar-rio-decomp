/* _ZN9Character11lowerWeaponEb
 * Character::lowerWeapon(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25927
 * Address: 0x005791ec  Size: 0x364
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 25927
 * Status: analysis listing
 */

005791ec <_ZN9Character11lowerWeaponEb>:
  5791ec:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  5791f0:	e1a04000 	mov	r4, r0
  5791f4:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5791f8:	e5900488 	ldr	r0, [r0, #1160]
  5791fc:	e1a06001 	mov	r6, r1
  579200:	eb01b2a4 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  579204:	e59f5334 	ldr	r5, [pc, #820]	; 579540 <_ZN9Character11lowerWeaponEb+0x354>
  579208:	e08f5005 	add	r5, pc, r5
  57920c:	e3500000 	cmp	r0, #0	; 0x0
  579210:	0284706c 	addeq	r7, r4, #108	; 0x6c
  579214:	1a00002e 	bne	5792d4 <_ZN9Character11lowerWeaponEb+0xe8>
  579218:	e1a00007 	mov	r0, r7
  57921c:	e3a01090 	mov	r1, #144	; 0x90
  579220:	ebfd507b 	bl	4cd414 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  579224:	e3500000 	cmp	r0, #0	; 0x0
  579228:	0a000090 	beq	579470 <_ZN9Character11lowerWeaponEb+0x284>
  57922c:	e1a00004 	mov	r0, r4
  579230:	eb000791 	bl	57b07c <_ZN9Character18updateSubAnimationEv>
  579234:	e1a00004 	mov	r0, r4
  579238:	eb00013a 	bl	579728 <_ZN9Character10resetBurstEv>
  57923c:	e3a03000 	mov	r3, #0	; 0x0
  579240:	e3560000 	cmp	r6, #0	; 0x0
  579244:	e5c436ea 	strb	r3, [r4, #1770]
  579248:	158439c0 	strne	r3, [r4, #2496]
  57924c:	e1a00004 	mov	r0, r4
  579250:	e5c436eb 	strb	r3, [r4, #1771]
  579254:	e5943000 	ldr	r3, [r4]
  579258:	e1a0e00f 	mov	lr, pc
  57925c:	e593f164 	ldr	pc, [r3, #356]
  579260:	e3500000 	cmp	r0, #0	; 0x0
  579264:	0a00000e 	beq	5792a4 <_ZN9Character11lowerWeaponEb+0xb8>
  579268:	e5943000 	ldr	r3, [r4]
  57926c:	e1a00004 	mov	r0, r4
  579270:	e1a0e00f 	mov	lr, pc
  579274:	e593f164 	ldr	pc, [r3, #356]
  579278:	e28d600c 	add	r6, sp, #12	; 0xc
  57927c:	e1a01004 	mov	r1, r4
  579280:	e5943000 	ldr	r3, [r4]
  579284:	e1a07000 	mov	r7, r0
  579288:	e1a00006 	mov	r0, r6
  57928c:	e1a0e00f 	mov	lr, pc
  579290:	e593f06c 	ldr	pc, [r3, #108]
  579294:	e1a00007 	mov	r0, r7
  579298:	e1a01006 	mov	r1, r6
  57929c:	e1a02004 	mov	r2, r4
  5792a0:	ebfb369b 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  5792a4:	e59f3298 	ldr	r3, [pc, #664]	; 579544 <_ZN9Character11lowerWeaponEb+0x358>
  5792a8:	e7955003 	ldr	r5, [r5, r3]
  5792ac:	e5957000 	ldr	r7, [r5]
  5792b0:	e3570000 	cmp	r7, #0	; 0x0
  5792b4:	0a000060 	beq	57943c <_ZN9Character11lowerWeaponEb+0x250>
  5792b8:	e2841ea7 	add	r1, r4, #2672	; 0xa70
  5792bc:	e1a00007 	mov	r0, r7
  5792c0:	e2811008 	add	r1, r1, #8	; 0x8
  5792c4:	e3a02000 	mov	r2, #0	; 0x0
  5792c8:	ebff207d 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  5792cc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5792d0:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  5792d4:	e284706c 	add	r7, r4, #108	; 0x6c
  5792d8:	e3a01090 	mov	r1, #144	; 0x90
  5792dc:	e1a00007 	mov	r0, r7
  5792e0:	ebfd504b 	bl	4cd414 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  5792e4:	e3500000 	cmp	r0, #0	; 0x0
  5792e8:	1affffca 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  5792ec:	e30038b8 	movw	r3, #2232	; 0x8b8
  5792f0:	e3a00001 	mov	r0, #1	; 0x1
  5792f4:	e3a01000 	mov	r1, #0	; 0x0
  5792f8:	e18480d3 	ldrd	r8, [r4, r3]
  5792fc:	e0082000 	and	r2, r8, r0
  579300:	e0093001 	and	r3, r9, r1
  579304:	e3520001 	cmp	r2, #1	; 0x1
  579308:	0a000086 	beq	579528 <_ZN9Character11lowerWeaponEb+0x33c>
  57930c:	e5943000 	ldr	r3, [r4]
  579310:	e1a00004 	mov	r0, r4
  579314:	e1a0e00f 	mov	lr, pc
  579318:	e593f098 	ldr	pc, [r3, #152]
  57931c:	e3500000 	cmp	r0, #0	; 0x0
  579320:	1affffbc 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  579324:	e5943778 	ldr	r3, [r4, #1912]
  579328:	e3530000 	cmp	r3, #0	; 0x0
  57932c:	1affffb9 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  579330:	e5d4377c 	ldrb	r3, [r4, #1916]
  579334:	e3530000 	cmp	r3, #0	; 0x0
  579338:	1affffb6 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  57933c:	e5d4377d 	ldrb	r3, [r4, #1917]
  579340:	e3530000 	cmp	r3, #0	; 0x0
  579344:	1affffb3 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  579348:	e5d4377e 	ldrb	r3, [r4, #1918]
  57934c:	e3530000 	cmp	r3, #0	; 0x0
  579350:	1affffb0 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  579354:	e5d438fa 	ldrb	r3, [r4, #2298]
  579358:	e3530000 	cmp	r3, #0	; 0x0
  57935c:	0a000002 	beq	57936c <_ZN9Character11lowerWeaponEb+0x180>
  579360:	e5d43af0 	ldrb	r3, [r4, #2800]
  579364:	e3530000 	cmp	r3, #0	; 0x0
  579368:	1affffaa 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  57936c:	e5d43af2 	ldrb	r3, [r4, #2802]
  579370:	e3530000 	cmp	r3, #0	; 0x0
  579374:	1affffa7 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  579378:	e5d43554 	ldrb	r3, [r4, #1364]
  57937c:	e3530000 	cmp	r3, #0	; 0x0
  579380:	1affffa4 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  579384:	e30038b8 	movw	r3, #2232	; 0x8b8
  579388:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  57938c:	e3a09000 	mov	r9, #0	; 0x0
  579390:	e18400d3 	ldrd	r0, [r4, r3]
  579394:	e0002008 	and	r2, r0, r8
  579398:	e0013009 	and	r3, r1, r9
  57939c:	e3520102 	cmp	r2, #-2147483648	; 0x80000000
  5793a0:	0a000063 	beq	579534 <_ZN9Character11lowerWeaponEb+0x348>
  5793a4:	e3a08000 	mov	r8, #0	; 0x0
  5793a8:	e3a09001 	mov	r9, #1	; 0x1
  5793ac:	e0002008 	and	r2, r0, r8
  5793b0:	e0013009 	and	r3, r1, r9
  5793b4:	e3520000 	cmp	r2, #0	; 0x0
  5793b8:	1a000001 	bne	5793c4 <_ZN9Character11lowerWeaponEb+0x1d8>
  5793bc:	e3530001 	cmp	r3, #1	; 0x1
  5793c0:	0affff94 	beq	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  5793c4:	e1a00007 	mov	r0, r7
  5793c8:	e3a0106d 	mov	r1, #109	; 0x6d
  5793cc:	ebfd4feb 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  5793d0:	e3500000 	cmp	r0, #0	; 0x0
  5793d4:	1affff8f 	bne	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  5793d8:	e5943884 	ldr	r3, [r4, #2180]
  5793dc:	e3530000 	cmp	r3, #0	; 0x0
  5793e0:	0a000007 	beq	579404 <_ZN9Character11lowerWeaponEb+0x218>
  5793e4:	e30038b8 	movw	r3, #2232	; 0x8b8
  5793e8:	e3a00c01 	mov	r0, #256	; 0x100
  5793ec:	e3a01000 	mov	r1, #0	; 0x0
  5793f0:	e18480d3 	ldrd	r8, [r4, r3]
  5793f4:	e0082000 	and	r2, r8, r0
  5793f8:	e0093001 	and	r3, r9, r1
  5793fc:	e3520c01 	cmp	r2, #256	; 0x100
  579400:	0a00001e 	beq	579480 <_ZN9Character11lowerWeaponEb+0x294>
  579404:	e1a00004 	mov	r0, r4
  579408:	ebffc11d 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  57940c:	e250c000 	subs	ip, r0, #0	; 0x0
  579410:	0a000030 	beq	5794d8 <_ZN9Character11lowerWeaponEb+0x2ec>
  579414:	e59fc12c 	ldr	ip, [pc, #300]	; 579548 <_ZN9Character11lowerWeaponEb+0x35c>
  579418:	e1a00004 	mov	r0, r4
  57941c:	e3a010a1 	mov	r1, #161	; 0xa1
  579420:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  579424:	e3a0307d 	mov	r3, #125	; 0x7d
  579428:	e3a0e000 	mov	lr, #0	; 0x0
  57942c:	e795c00c 	ldr	ip, [r5, ip]
  579430:	e88d5000 	stm	sp, {ip, lr}
  579434:	ebfff791 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  579438:	eaffff7b 	b	57922c <_ZN9Character11lowerWeaponEb+0x40>
  57943c:	eb0e5ca5 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  579440:	e59f1104 	ldr	r1, [pc, #260]	; 57954c <_ZN9Character11lowerWeaponEb+0x360>
  579444:	e30021df 	movw	r2, #479	; 0x1df
  579448:	e3a03001 	mov	r3, #1	; 0x1
  57944c:	e08f1001 	add	r1, pc, r1
  579450:	e1a06000 	mov	r6, r0
  579454:	e3a00f56 	mov	r0, #344	; 0x158
  579458:	ebf84b93 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57945c:	e1a01006 	mov	r1, r6
  579460:	e1a07000 	mov	r7, r0
  579464:	ebff1c69 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  579468:	e5857000 	str	r7, [r5]
  57946c:	eaffff91 	b	5792b8 <_ZN9Character11lowerWeaponEb+0xcc>
  579470:	e1a00004 	mov	r0, r4
  579474:	e3a0107d 	mov	r1, #125	; 0x7d
  579478:	ebfff8e8 	bl	577820 <_ZN9Character18removeSubAnimationEi>
  57947c:	eaffff6a 	b	57922c <_ZN9Character11lowerWeaponEb+0x40>
  579480:	e3530000 	cmp	r3, #0	; 0x0
  579484:	1affffde 	bne	579404 <_ZN9Character11lowerWeaponEb+0x218>
  579488:	e1a00004 	mov	r0, r4
  57948c:	eb00638e 	bl	5922cc <_ZNK9Character10isInTurretEv>
  579490:	e250e000 	subs	lr, r0, #0	; 0x0
  579494:	1affffda 	bne	579404 <_ZN9Character11lowerWeaponEb+0x218>
  579498:	e594c708 	ldr	ip, [r4, #1800]
  57949c:	e1a00004 	mov	r0, r4
  5794a0:	e35c0000 	cmp	ip, #0	; 0x0
  5794a4:	158de004 	strne	lr, [sp, #4]
  5794a8:	058dc004 	streq	ip, [sp, #4]
  5794ac:	03a010b1 	moveq	r1, #177	; 0xb1
  5794b0:	e59fc090 	ldr	ip, [pc, #144]	; 579548 <_ZN9Character11lowerWeaponEb+0x35c>
  5794b4:	03a025fe 	moveq	r2, #1065353216	; 0x3f800000
  5794b8:	03a0307d 	moveq	r3, #125	; 0x7d
  5794bc:	13a010c7 	movne	r1, #199	; 0xc7
  5794c0:	13a025fe 	movne	r2, #1065353216	; 0x3f800000
  5794c4:	13a0307d 	movne	r3, #125	; 0x7d
  5794c8:	e795c00c 	ldr	ip, [r5, ip]
  5794cc:	e58dc000 	str	ip, [sp]
  5794d0:	ebfff76a 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5794d4:	eaffff54 	b	57922c <_ZN9Character11lowerWeaponEb+0x40>
  5794d8:	e58dc004 	str	ip, [sp, #4]
  5794dc:	e3a0104f 	mov	r1, #79	; 0x4f
  5794e0:	e59fc060 	ldr	ip, [pc, #96]	; 579548 <_ZN9Character11lowerWeaponEb+0x35c>
  5794e4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5794e8:	e3a0307d 	mov	r3, #125	; 0x7d
  5794ec:	e1a00004 	mov	r0, r4
  5794f0:	e795700c 	ldr	r7, [r5, ip]
  5794f4:	e58d7000 	str	r7, [sp]
  5794f8:	ebfff760 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5794fc:	e3a0004f 	mov	r0, #79	; 0x4f
  579500:	eb01b1e4 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  579504:	e250c000 	subs	ip, r0, #0	; 0x0
  579508:	1affff47 	bne	57922c <_ZN9Character11lowerWeaponEb+0x40>
  57950c:	e1a00004 	mov	r0, r4
  579510:	e3a01059 	mov	r1, #89	; 0x59
  579514:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  579518:	e3a0307d 	mov	r3, #125	; 0x7d
  57951c:	e88d1080 	stm	sp, {r7, ip}
  579520:	ebfff756 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  579524:	eaffff40 	b	57922c <_ZN9Character11lowerWeaponEb+0x40>
  579528:	e3530000 	cmp	r3, #0	; 0x0
  57952c:	0affff39 	beq	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  579530:	eaffff75 	b	57930c <_ZN9Character11lowerWeaponEb+0x120>
  579534:	e3530000 	cmp	r3, #0	; 0x0
  579538:	0affff36 	beq	579218 <_ZN9Character11lowerWeaponEb+0x2c>
  57953c:	eaffff98 	b	5793a4 <_ZN9Character11lowerWeaponEb+0x1b8>
  579540:	0090c29c 	.word	0x0090c29c
  579544:	00001ad4 	.word	0x00001ad4
  579548:	00002340 	.word	0x00002340
  57954c:	007b0aec 	.word	0x007b0aec

/* _ZN9FPSCamera6updateEf
 * FPSCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3279
 * Address: 0x00507388  Size: 0x410
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3279
 * Status: analysis listing
 */

00507388 <_ZN9FPSCamera6updateEf>:
  507388:	e59f33f8 	ldr	r3, [pc, #1016]	; 507788 <_ZN9FPSCamera6updateEf+0x400>
  50738c:	e59f23f8 	ldr	r2, [pc, #1016]	; 50778c <_ZN9FPSCamera6updateEf+0x404>
  507390:	e08f3003 	add	r3, pc, r3
  507394:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  507398:	e7932002 	ldr	r2, [r3, r2]
  50739c:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  5073a0:	e1a04000 	mov	r4, r0
  5073a4:	e5d22000 	ldrb	r2, [r2]
  5073a8:	e3520000 	cmp	r2, #0	; 0x0
  5073ac:	0a00000e 	beq	5073ec <_ZN9FPSCamera6updateEf+0x64>
  5073b0:	e59f13d8 	ldr	r1, [pc, #984]	; 507790 <_ZN9FPSCamera6updateEf+0x408>
  5073b4:	e7932001 	ldr	r2, [r3, r1]
  5073b8:	e5920000 	ldr	r0, [r2]
  5073bc:	e3500000 	cmp	r0, #0	; 0x0
  5073c0:	0a0000be 	beq	5076c0 <_ZN9FPSCamera6updateEf+0x338>
  5073c4:	ee060a90 	fmsr	s13, r0
  5073c8:	eef87ae6 	fsitos	s15, s13
  5073cc:	e7932001 	ldr	r2, [r3, r1]
  5073d0:	e3a01000 	mov	r1, #0	; 0x0
  5073d4:	edc47a19 	fsts	s15, [r4, #100]
  5073d8:	edd27a01 	flds	s15, [r2, #4]
  5073dc:	eef87ae7 	fsitos	s15, s15
  5073e0:	edc47a1a 	fsts	s15, [r4, #104]
  5073e4:	e5821004 	str	r1, [r2, #4]
  5073e8:	e5821000 	str	r1, [r2]
  5073ec:	e59f23a0 	ldr	r2, [pc, #928]	; 507794 <_ZN9FPSCamera6updateEf+0x40c>
  5073f0:	e7933002 	ldr	r3, [r3, r2]
  5073f4:	e5933000 	ldr	r3, [r3]
  5073f8:	e3530000 	cmp	r3, #0	; 0x0
  5073fc:	0a000005 	beq	507418 <_ZN9FPSCamera6updateEf+0x90>
  507400:	e1a00003 	mov	r0, r3
  507404:	e5933000 	ldr	r3, [r3]
  507408:	e1a0e00f 	mov	lr, pc
  50740c:	e593f184 	ldr	pc, [r3, #388]
  507410:	e3500000 	cmp	r0, #0	; 0x0
  507414:	1a000086 	bne	507634 <_ZN9FPSCamera6updateEf+0x2ac>
  507418:	e5d45020 	ldrb	r5, [r4, #32]
  50741c:	e3550000 	cmp	r5, #0	; 0x0
  507420:	0a000076 	beq	507600 <_ZN9FPSCamera6updateEf+0x278>
  507424:	e1a00004 	mov	r0, r4
  507428:	eb0000dc 	bl	5077a0 <_ZN9FPSCamera17updateTouchInputsEv>
  50742c:	e1a00004 	mov	r0, r4
  507430:	eb00019e 	bl	507ab0 <_ZN9FPSCamera12updateScrollEv>
  507434:	e5943004 	ldr	r3, [r4, #4]
  507438:	e3530000 	cmp	r3, #0	; 0x0
  50743c:	0a000056 	beq	50759c <_ZN9FPSCamera6updateEf+0x214>
  507440:	e1a00003 	mov	r0, r3
  507444:	e5933000 	ldr	r3, [r3]
  507448:	e1a0e00f 	mov	lr, pc
  50744c:	e593f164 	ldr	pc, [r3, #356]
  507450:	ebfd0ac8 	bl	449f78 <_ZNK6Weapon13hasSpecialHUDEv>
  507454:	e3500000 	cmp	r0, #0	; 0x0
  507458:	0a00004f 	beq	50759c <_ZN9FPSCamera6updateEf+0x214>
  50745c:	e5943004 	ldr	r3, [r4, #4]
  507460:	e28d007c 	add	r0, sp, #124	; 0x7c
  507464:	e28d7058 	add	r7, sp, #88	; 0x58
  507468:	e28d504c 	add	r5, sp, #76	; 0x4c
  50746c:	e1a01003 	mov	r1, r3
  507470:	e1a0600d 	mov	r6, sp
  507474:	e5933000 	ldr	r3, [r3]
  507478:	e1a0e00f 	mov	lr, pc
  50747c:	e593f06c 	ldr	pc, [r3, #108]
  507480:	e5943004 	ldr	r3, [r4, #4]
  507484:	e1a00003 	mov	r0, r3
  507488:	e5933000 	ldr	r3, [r3]
  50748c:	e1a0e00f 	mov	lr, pc
  507490:	e593f164 	ldr	pc, [r3, #356]
  507494:	e5901168 	ldr	r1, [r0, #360]
  507498:	e3510000 	cmp	r1, #0	; 0x0
  50749c:	05901024 	ldreq	r1, [r0, #36]
  5074a0:	e28d0070 	add	r0, sp, #112	; 0x70
  5074a4:	eb06450d 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5074a8:	e5941004 	ldr	r1, [r4, #4]
  5074ac:	e28d0064 	add	r0, sp, #100	; 0x64
  5074b0:	eddd7a1e 	flds	s15, [sp, #120]
  5074b4:	edcd7a21 	fsts	s15, [sp, #132]
  5074b8:	ebfe70ff 	bl	4a38bc <_ZNK11LevelObject5GetUpEv>
  5074bc:	e5943004 	ldr	r3, [r4, #4]
  5074c0:	e1a00007 	mov	r0, r7
  5074c4:	e1a01003 	mov	r1, r3
  5074c8:	e5933000 	ldr	r3, [r3]
  5074cc:	e1a0e00f 	mov	lr, pc
  5074d0:	e593f074 	ldr	pc, [r3, #116]
  5074d4:	e5943004 	ldr	r3, [r4, #4]
  5074d8:	e1a00005 	mov	r0, r5
  5074dc:	e1a01003 	mov	r1, r3
  5074e0:	e5933000 	ldr	r3, [r3]
  5074e4:	e1a0e00f 	mov	lr, pc
  5074e8:	e593f078 	ldr	pc, [r3, #120]
  5074ec:	ed947a12 	flds	s14, [r4, #72]
  5074f0:	eddf7aa0 	flds	s15, [pc, #640]
  5074f4:	edcd7a02 	fsts	s15, [sp, #8]
  5074f8:	edcd7a00 	fsts	s15, [sp]
  5074fc:	edcd7a01 	fsts	s15, [sp, #4]
  507500:	eddf7a9d 	flds	s15, [pc, #628]
  507504:	ee676a27 	fmuls	s13, s14, s15
  507508:	e1a02007 	mov	r2, r7
  50750c:	e1a0000d 	mov	r0, sp
  507510:	eef77a00 	fconsts	s15, #112
  507514:	ee161a90 	fmrs	r1, s13
  507518:	edcd7a03 	fsts	s15, [sp, #12]
  50751c:	ebfe6fd4 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  507520:	eddd6a01 	flds	s13, [sp, #4]
  507524:	ee667aa6 	fmuls	s15, s13, s13
  507528:	ed9d6a00 	flds	s12, [sp]
  50752c:	ed9d7a02 	flds	s14, [sp, #8]
  507530:	eddd5a03 	flds	s11, [sp, #12]
  507534:	ee467a06 	fmacs	s15, s12, s12
  507538:	ee477a07 	fmacs	s15, s14, s14
  50753c:	ee457aa5 	fmacs	s15, s11, s11
  507540:	eef57a40 	fcmpzs	s15
  507544:	eef1fa10 	fmstat
  507548:	1a000060 	bne	5076d0 <_ZN9FPSCamera6updateEf+0x348>
  50754c:	e1a0100d 	mov	r1, sp
  507550:	e28d0040 	add	r0, sp, #64	; 0x40
  507554:	e1a02005 	mov	r2, r5
  507558:	ebfa075a 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  50755c:	eddf6a87 	flds	s13, [pc, #540]
  507560:	eddd5a10 	flds	s11, [sp, #64]
  507564:	ed9d6a1f 	flds	s12, [sp, #124]
  507568:	ee056aa6 	fmacs	s12, s11, s13
  50756c:	eddd7a20 	flds	s15, [sp, #128]
  507570:	ed9d7a21 	flds	s14, [sp, #132]
  507574:	eddd5a12 	flds	s11, [sp, #72]
  507578:	e1a00004 	mov	r0, r4
  50757c:	e28d1034 	add	r1, sp, #52	; 0x34
  507580:	ee057aa6 	fmacs	s14, s11, s13
  507584:	ed8d6a0d 	fsts	s12, [sp, #52]
  507588:	ed9d6a11 	flds	s12, [sp, #68]
  50758c:	ee467a26 	fmacs	s15, s12, s13
  507590:	ed8d7a0f 	fsts	s14, [sp, #60]
  507594:	edcd7a0e 	fsts	s15, [sp, #56]
  507598:	ebffe6ca 	bl	5010c8 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  50759c:	e28d0028 	add	r0, sp, #40	; 0x28
  5075a0:	e1a01004 	mov	r1, r4
  5075a4:	e5943000 	ldr	r3, [r4]
  5075a8:	e1a0e00f 	mov	lr, pc
  5075ac:	e593f00c 	ldr	pc, [r3, #12]
  5075b0:	e28d001c 	add	r0, sp, #28	; 0x1c
  5075b4:	e1a01004 	mov	r1, r4
  5075b8:	eb00022b 	bl	507e6c <_ZNK9FPSCamera6wobbleEv>
  5075bc:	ed9d7a0a 	flds	s14, [sp, #40]
  5075c0:	eddd7a07 	flds	s15, [sp, #28]
  5075c4:	ee777a27 	fadds	s15, s14, s15
  5075c8:	eddd6a0b 	flds	s13, [sp, #44]
  5075cc:	ed9d7a08 	flds	s14, [sp, #32]
  5075d0:	e1a00004 	mov	r0, r4
  5075d4:	e28d1010 	add	r1, sp, #16	; 0x10
  5075d8:	ee367a87 	fadds	s14, s13, s14
  5075dc:	edcd7a04 	fsts	s15, [sp, #16]
  5075e0:	eddd6a0c 	flds	s13, [sp, #48]
  5075e4:	eddd7a09 	flds	s15, [sp, #36]
  5075e8:	ee767aa7 	fadds	s15, s13, s15
  5075ec:	ed8d7a05 	fsts	s14, [sp, #20]
  5075f0:	edcd7a06 	fsts	s15, [sp, #24]
  5075f4:	ebffe6b3 	bl	5010c8 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  5075f8:	e28dd08c 	add	sp, sp, #140	; 0x8c
  5075fc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  507600:	ebffe7e7 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  507604:	eddf7a5e 	flds	s15, [pc, #376]
  507608:	ed907a17 	flds	s14, [r0, #92]
  50760c:	eeb47ae7 	fcmpes	s14, s15
  507610:	eef1fa10 	fmstat
  507614:	bafffff7 	blt	5075f8 <_ZN9FPSCamera6updateEf+0x270>
  507618:	e5943004 	ldr	r3, [r4, #4]
  50761c:	e1a01005 	mov	r1, r5
  507620:	e1a00003 	mov	r0, r3
  507624:	e5933000 	ldr	r3, [r3]
  507628:	e1a0e00f 	mov	lr, pc
  50762c:	e593f0dc 	ldr	pc, [r3, #220]
  507630:	eafffff0 	b	5075f8 <_ZN9FPSCamera6updateEf+0x270>
  507634:	eb0101d3 	bl	547d88 <_Z24AndroidIsPowerAConnectedv>
  507638:	e3500000 	cmp	r0, #0	; 0x0
  50763c:	0affff75 	beq	507418 <_ZN9FPSCamera6updateEf+0x90>
  507640:	ebf9b73d 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  507644:	edd07a04 	flds	s15, [r0, #16]
  507648:	eef57a40 	fcmpzs	s15
  50764c:	eef1fa10 	fmstat
  507650:	0a00003e 	beq	507750 <_ZN9FPSCamera6updateEf+0x3c8>
  507654:	ebf9b738 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  507658:	ed9f7b42 	vldr	d7, [pc, #264]	; 507768 <_ZN9FPSCamera6updateEf+0x3e0>
  50765c:	ed906a04 	flds	s12, [r0, #16]
  507660:	eeb76ac6 	fcvtds	d6, s12
  507664:	eeb46bc7 	fcmped	d6, d7
  507668:	eef1fa10 	fmstat
  50766c:	cefb7a04 	fconstsgt	s15, #180
  507670:	cdc47a19 	fstsgt	s15, [r4, #100]
  507674:	da00002c 	ble	50772c <_ZN9FPSCamera6updateEf+0x3a4>
  507678:	ebf9b72f 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  50767c:	ed9f7b39 	vldr	d7, [pc, #228]	; 507768 <_ZN9FPSCamera6updateEf+0x3e0>
  507680:	ed906a05 	flds	s12, [r0, #20]
  507684:	eeb76ac6 	fcvtds	d6, s12
  507688:	eeb46bc7 	fcmped	d6, d7
  50768c:	eef1fa10 	fmstat
  507690:	cefa7a0e 	fconstsgt	s15, #174
  507694:	cdc47a1a 	fstsgt	s15, [r4, #104]
  507698:	caffff5e 	bgt	507418 <_ZN9FPSCamera6updateEf+0x90>
  50769c:	ebf9b726 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5076a0:	ed9f7b32 	vldr	d7, [pc, #200]	; 507770 <_ZN9FPSCamera6updateEf+0x3e8>
  5076a4:	ed906a05 	flds	s12, [r0, #20]
  5076a8:	eeb76ac6 	fcvtds	d6, s12
  5076ac:	eeb46bc7 	fcmped	d6, d7
  5076b0:	eef1fa10 	fmstat
  5076b4:	4ef27a0e 	fconstsmi	s15, #46
  5076b8:	4dc47a1a 	fstsmi	s15, [r4, #104]
  5076bc:	eaffff55 	b	507418 <_ZN9FPSCamera6updateEf+0x90>
  5076c0:	e5922004 	ldr	r2, [r2, #4]
  5076c4:	e3520000 	cmp	r2, #0	; 0x0
  5076c8:	0affff47 	beq	5073ec <_ZN9FPSCamera6updateEf+0x64>
  5076cc:	eaffff3c 	b	5073c4 <_ZN9FPSCamera6updateEf+0x3c>
  5076d0:	eeb15ae7 	fsqrts	s10, s15
  5076d4:	eeb45a45 	fcmps	s10, s10
  5076d8:	eef1fa10 	fmstat
  5076dc:	1a00000a 	bne	50770c <_ZN9FPSCamera6updateEf+0x384>
  5076e0:	eef77a00 	fconsts	s15, #112
  5076e4:	eec77a85 	fdivs	s15, s15, s10
  5076e8:	ee655aa7 	fmuls	s11, s11, s15
  5076ec:	ee266a27 	fmuls	s12, s12, s15
  5076f0:	edcd5a03 	fsts	s11, [sp, #12]
  5076f4:	ee666aa7 	fmuls	s13, s13, s15
  5076f8:	ed8d6a00 	fsts	s12, [sp]
  5076fc:	ee677a27 	fmuls	s15, s14, s15
  507700:	edcd6a01 	fsts	s13, [sp, #4]
  507704:	edcd7a02 	fsts	s15, [sp, #8]
  507708:	eaffff8f 	b	50754c <_ZN9FPSCamera6updateEf+0x1c4>
  50770c:	ee170a90 	fmrs	r0, s15
  507710:	ebf9a444 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  507714:	ed9d6a00 	flds	s12, [sp]
  507718:	eddd6a01 	flds	s13, [sp, #4]
  50771c:	ed9d7a02 	flds	s14, [sp, #8]
  507720:	eddd5a03 	flds	s11, [sp, #12]
  507724:	ee050a10 	fmsr	s10, r0
  507728:	eaffffec 	b	5076e0 <_ZN9FPSCamera6updateEf+0x358>
  50772c:	ebf9b702 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  507730:	ed9f7b0e 	vldr	d7, [pc, #56]	; 507770 <_ZN9FPSCamera6updateEf+0x3e8>
  507734:	ed906a04 	flds	s12, [r0, #16]
  507738:	eeb76ac6 	fcvtds	d6, s12
  50773c:	eeb46bc7 	fcmped	d6, d7
  507740:	eef1fa10 	fmstat
  507744:	4ef37a04 	fconstsmi	s15, #52
  507748:	4dc47a19 	fstsmi	s15, [r4, #100]
  50774c:	eaffffc9 	b	507678 <_ZN9FPSCamera6updateEf+0x2f0>
  507750:	ebf9b6f9 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  507754:	edd07a05 	flds	s15, [r0, #20]
  507758:	eef57a40 	fcmpzs	s15
  50775c:	eef1fa10 	fmstat
  507760:	0affff2c 	beq	507418 <_ZN9FPSCamera6updateEf+0x90>
  507764:	eaffffba 	b	507654 <_ZN9FPSCamera6updateEf+0x2cc>
  507768:	9999999a 	.word	0x9999999a
  50776c:	3fb99999 	.word	0x3fb99999
  507770:	9999999a 	.word	0x9999999a
  507774:	bfb99999 	.word	0xbfb99999
  507778:	00000000 	.word	0x00000000
  50777c:	bc8efa35 	.word	0xbc8efa35
  507780:	43960000 	.word	0x43960000
  507784:	3dcccccd 	.word	0x3dcccccd
  507788:	0097e114 	.word	0x0097e114
  50778c:	000009c0 	.word	0x000009c0
  507790:	000021c8 	.word	0x000021c8
  507794:	00003748 	.word	0x00003748

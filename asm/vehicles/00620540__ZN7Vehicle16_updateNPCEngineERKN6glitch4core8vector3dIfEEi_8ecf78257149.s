/* _ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi
 * Vehicle::_updateNPCEngine(glitch::core::vector3d<float> const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 360
 * Address: 0x00620540  Size: 0x628
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 360
 * Status: analysis listing
 */

00620540 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi>:
  620540:	e59f3510 	ldr	r3, [pc, #1296]	; 620a58 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x518>
  620544:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  620548:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  62054c:	e79f5003 	ldr	r5, [pc, r3]
  620550:	e24dd0a0 	sub	sp, sp, #160	; 0xa0
  620554:	e1a04000 	mov	r4, r0
  620558:	e595a000 	ldr	sl, [r5]
  62055c:	e1a06001 	mov	r6, r1
  620560:	e1a07002 	mov	r7, r2
  620564:	e35a0000 	cmp	sl, #0	; 0x0
  620568:	0a00010b 	beq	62099c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x45c>
  62056c:	e59433b0 	ldr	r3, [r4, #944]
  620570:	e513300c 	ldr	r3, [r3, #-12]
  620574:	e3530000 	cmp	r3, #0	; 0x0
  620578:	0a000003 	beq	62058c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x4c>
  62057c:	e59433b4 	ldr	r3, [r4, #948]
  620580:	e513300c 	ldr	r3, [r3, #-12]
  620584:	e3530000 	cmp	r3, #0	; 0x0
  620588:	1a000014 	bne	6205e0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0xa0>
  62058c:	e2846fee 	add	r6, r4, #952	; 0x3b8
  620590:	e3a03000 	mov	r3, #0	; 0x0
  620594:	e2845e3e 	add	r5, r4, #992	; 0x3e0
  620598:	e584345c 	str	r3, [r4, #1116]
  62059c:	e1a0000a 	mov	r0, sl
  6205a0:	e1a01006 	mov	r1, r6
  6205a4:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  6205a8:	ebfc83c5 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  6205ac:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  6205b0:	e1a0000a 	mov	r0, sl
  6205b4:	e1a01005 	mov	r1, r5
  6205b8:	ebfc83c1 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  6205bc:	e1a0000a 	mov	r0, sl
  6205c0:	e1a01006 	mov	r1, r6
  6205c4:	ebfc8321 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  6205c8:	e1a0000a 	mov	r0, sl
  6205cc:	e1a01005 	mov	r1, r5
  6205d0:	ebfc831e 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  6205d4:	e28dd0a0 	add	sp, sp, #160	; 0xa0
  6205d8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  6205dc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  6205e0:	e59f3474 	ldr	r3, [pc, #1140]	; 620a5c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x51c>
  6205e4:	e79f5003 	ldr	r5, [pc, r3]
  6205e8:	e5953000 	ldr	r3, [r5]
  6205ec:	e1a00003 	mov	r0, r3
  6205f0:	e5933000 	ldr	r3, [r3]
  6205f4:	e1a0e00f 	mov	lr, pc
  6205f8:	e593f140 	ldr	pc, [r3, #320]
  6205fc:	e3500000 	cmp	r0, #0	; 0x0
  620600:	0a000007 	beq	620624 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0xe4>
  620604:	e5953000 	ldr	r3, [r5]
  620608:	e1a00003 	mov	r0, r3
  62060c:	e5933000 	ldr	r3, [r3]
  620610:	e1a0e00f 	mov	lr, pc
  620614:	e593f140 	ldr	pc, [r3, #320]
  620618:	e5d031aa 	ldrb	r3, [r0, #426]
  62061c:	e3530000 	cmp	r3, #0	; 0x0
  620620:	0affffd9 	beq	62058c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x4c>
  620624:	e59437d0 	ldr	r3, [r4, #2000]
  620628:	e3530000 	cmp	r3, #0	; 0x0
  62062c:	da000149 	ble	620b58 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x618>
  620630:	e59437dc 	ldr	r3, [r4, #2012]
  620634:	e5933000 	ldr	r3, [r3]
  620638:	e3530000 	cmp	r3, #0	; 0x0
  62063c:	0a000145 	beq	620b58 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x618>
  620640:	e1a0000a 	mov	r0, sl
  620644:	ebfc87ab 	bl	5424f8 <_ZNK12SoundManager12getSfxVolumeEv>
  620648:	e594345c 	ldr	r3, [r4, #1116]
  62064c:	e0673003 	rsb	r3, r7, r3
  620650:	e584345c 	str	r3, [r4, #1116]
  620654:	e3530000 	cmp	r3, #0	; 0x0
  620658:	ee090a10 	fmsr	s18, r0
  62065c:	da00000a 	ble	62068c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x14c>
  620660:	ee063a90 	fmsr	s13, r3
  620664:	eeb86ae6 	fsitos	s12, s13
  620668:	eddf7aee 	flds	s15, [pc, #952]
  62066c:	ee865a27 	fdivs	s10, s12, s15
  620670:	ed9f7bea 	vldr	d7, [pc, #936]	; 620a20 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x4e0>
  620674:	eeb75ac5 	fcvtds	d5, s10
  620678:	eeb45bc7 	fcmped	d5, d7
  62067c:	eef1fa10 	fmstat
  620680:	d3a03000 	movle	r3, #0	; 0x0
  620684:	c3a03001 	movgt	r3, #1	; 0x1
  620688:	ea000003 	b	62069c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x15c>
  62068c:	e3a03001 	mov	r3, #1	; 0x1
  620690:	e3a02d7d 	mov	r2, #8000	; 0x1f40
  620694:	ed9f6ae3 	flds	s12, [pc, #908]
  620698:	e584245c 	str	r2, [r4, #1116]
  62069c:	edd47a26 	flds	s15, [r4, #152]
  6206a0:	ed9f7ae1 	flds	s14, [pc, #900]
  6206a4:	ee278a87 	fmuls	s16, s15, s14
  6206a8:	eeb58ac0 	fcmpezs	s16
  6206ac:	eef1fa10 	fmstat
  6206b0:	d3a09000 	movle	r9, #0	; 0x0
  6206b4:	c3a09001 	movgt	r9, #1	; 0x1
  6206b8:	ca000057 	bgt	62081c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x2dc>
  6206bc:	e3530000 	cmp	r3, #0	; 0x0
  6206c0:	eef79a00 	fconsts	s19, #112
  6206c4:	eddf8ad9 	flds	s17, [pc, #868]
  6206c8:	0a000062 	beq	620858 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x318>
  6206cc:	eddf7ad8 	flds	s15, [pc, #864]
  6206d0:	ee366a67 	fsubs	s12, s12, s15
  6206d4:	ed9f7ad7 	flds	s14, [pc, #860]
  6206d8:	eddf7ad7 	flds	s15, [pc, #860]
  6206dc:	ee867a07 	fdivs	s14, s12, s14
  6206e0:	eef76a00 	fconsts	s13, #112
  6206e4:	ee766ac7 	fsubs	s13, s13, s14
  6206e8:	ed9f7ad4 	flds	s14, [pc, #848]
  6206ec:	ee467a87 	fmacs	s15, s13, s14
  6206f0:	e59424e8 	ldr	r2, [r4, #1256]
  6206f4:	eeb77a00 	fconsts	s14, #112
  6206f8:	e59f3360 	ldr	r3, [pc, #864]	; 620a60 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x520>
  6206fc:	e2848fee 	add	r8, r4, #952	; 0x3b8
  620700:	e1a0000a 	mov	r0, sl
  620704:	e1a01008 	mov	r1, r8
  620708:	e1a0c282 	lsl	ip, r2, #5
  62070c:	e08f3003 	add	r3, pc, r3
  620710:	e04c2102 	sub	r2, ip, r2, lsl #2
  620714:	e7933002 	ldr	r3, [r3, r2]
  620718:	e3530001 	cmp	r3, #1	; 0x1
  62071c:	9ef07a47 	fcpysls	s15, s14
  620720:	ee489aa7 	fmacs	s19, s17, s15
  620724:	ebfc872d 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  620728:	e3500000 	cmp	r0, #0	; 0x0
  62072c:	12845e3e 	addne	r5, r4, #992	; 0x3e0
  620730:	0a000090 	beq	620978 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x438>
  620734:	e5943458 	ldr	r3, [r4, #1112]
  620738:	e0677003 	rsb	r7, r7, r3
  62073c:	e1c77fc7 	bic	r7, r7, r7, asr #31
  620740:	e3570e7d 	cmp	r7, #2000	; 0x7d0
  620744:	a3a07e7d 	movge	r7, #2000	; 0x7d0
  620748:	e5847458 	str	r7, [r4, #1112]
  62074c:	ee077a90 	fmsr	s15, r7
  620750:	eeb87ae7 	fsitos	s14, s15
  620754:	eddf7aba 	flds	s15, [pc, #744]
  620758:	e59437d0 	ldr	r3, [r4, #2000]
  62075c:	e3530000 	cmp	r3, #0	; 0x0
  620760:	eec77a27 	fdivs	s15, s14, s15
  620764:	eef78a00 	fconsts	s17, #112
  620768:	ee788ae7 	fsubs	s17, s17, s15
  62076c:	da000043 	ble	620880 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x340>
  620770:	e59437dc 	ldr	r3, [r4, #2012]
  620774:	e5933000 	ldr	r3, [r3]
  620778:	e3530000 	cmp	r3, #0	; 0x0
  62077c:	0a00003f 	beq	620880 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x340>
  620780:	eef77a00 	fconsts	s15, #112
  620784:	eeb48ae7 	fcmpes	s16, s15
  620788:	eef1fa10 	fmstat
  62078c:	aa000047 	bge	6208b0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x370>
  620790:	e3590000 	cmp	r9, #0	; 0x0
  620794:	0a000060 	beq	62091c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3dc>
  620798:	e1a0000a 	mov	r0, sl
  62079c:	e1a01005 	mov	r1, r5
  6207a0:	ebfc870e 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  6207a4:	e3500000 	cmp	r0, #0	; 0x0
  6207a8:	0a0000ae 	beq	620a68 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x528>
  6207ac:	e1a0000a 	mov	r0, sl
  6207b0:	e1a01005 	mov	r1, r5
  6207b4:	e1a02006 	mov	r2, r6
  6207b8:	ebfc8810 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  6207bc:	e1a0000a 	mov	r0, sl
  6207c0:	e1a01008 	mov	r1, r8
  6207c4:	ebfc8705 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  6207c8:	e3500000 	cmp	r0, #0	; 0x0
  6207cc:	0a00007f 	beq	6209d0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x490>
  6207d0:	e1a01008 	mov	r1, r8
  6207d4:	e1a02006 	mov	r2, r6
  6207d8:	e1a0000a 	mov	r0, sl
  6207dc:	ebfc8807 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  6207e0:	ee687a28 	fmuls	s15, s16, s17
  6207e4:	e1a0000a 	mov	r0, sl
  6207e8:	e1a01005 	mov	r1, r5
  6207ec:	ee277a89 	fmuls	s14, s15, s18
  6207f0:	ee172a10 	fmrs	r2, s14
  6207f4:	ebfc8708 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  6207f8:	e1a0000a 	mov	r0, sl
  6207fc:	e1a01005 	mov	r1, r5
  620800:	e2842f51 	add	r2, r4, #324	; 0x144
  620804:	ebfc87e7 	bl	5427a8 <_ZN12SoundManager11setVelocityERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  620808:	e1a0000a 	mov	r0, sl
  62080c:	e1a01005 	mov	r1, r5
  620810:	ee192a90 	fmrs	r2, s19
  620814:	ebfc87dd 	bl	542790 <_ZN12SoundManager8setPitchERN3vox13EmitterHandleEf>
  620818:	eaffff6d 	b	6205d4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x94>
  62081c:	edd46a3d 	flds	s13, [r4, #244]
  620820:	ed9f7a88 	flds	s14, [pc, #544]
  620824:	ee267a87 	fmuls	s14, s13, s14
  620828:	eddf6a87 	flds	s13, [pc, #540]
  62082c:	eef47a47 	fcmps	s15, s14
  620830:	eef1fa10 	fmstat
  620834:	cef07a47 	fcpysgt	s15, s14
  620838:	e3530000 	cmp	r3, #0	; 0x0
  62083c:	ee675aa6 	fmuls	s11, s15, s13
  620840:	eec59a87 	fdivs	s19, s11, s14
  620844:	eef66a00 	fconsts	s13, #96
  620848:	ee677aa6 	fmuls	s15, s15, s13
  62084c:	ee799aa6 	fadds	s19, s19, s13
  620850:	eec78a87 	fdivs	s17, s15, s14
  620854:	1affff9c 	bne	6206cc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x18c>
  620858:	eddf7a75 	flds	s15, [pc, #468]
  62085c:	ee376ac6 	fsubs	s12, s15, s12
  620860:	eddf7a7a 	flds	s15, [pc, #488]
  620864:	ee867a27 	fdivs	s14, s12, s15
  620868:	eddf7a79 	flds	s15, [pc, #484]
  62086c:	ee676a27 	fmuls	s13, s14, s15
  620870:	ee160a90 	fmrs	r0, s13
  620874:	ebf54273 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  620878:	ee070a90 	fmsr	s15, r0
  62087c:	eaffff9b 	b	6206f0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1b0>
  620880:	e5d437e0 	ldrb	r3, [r4, #2016]
  620884:	e3530000 	cmp	r3, #0	; 0x0
  620888:	0affffbc 	beq	620780 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x240>
  62088c:	eef17a04 	fconsts	s15, #20
  620890:	e3a03000 	mov	r3, #0	; 0x0
  620894:	e5843458 	str	r3, [r4, #1112]
  620898:	ee299a27 	fmuls	s18, s18, s15
  62089c:	eef77a00 	fconsts	s15, #112
  6208a0:	eeb48ae7 	fcmpes	s16, s15
  6208a4:	eef78a00 	fconsts	s17, #112
  6208a8:	eef1fa10 	fmstat
  6208ac:	baffffb7 	blt	620790 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x250>
  6208b0:	e1a01008 	mov	r1, r8
  6208b4:	e3a02000 	mov	r2, #0	; 0x0
  6208b8:	e1a0000a 	mov	r0, sl
  6208bc:	ebfc8300 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  6208c0:	e1a0000a 	mov	r0, sl
  6208c4:	e1a01005 	mov	r1, r5
  6208c8:	ebfc86c4 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  6208cc:	e3500000 	cmp	r0, #0	; 0x0
  6208d0:	0a00008c 	beq	620b08 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x5c8>
  6208d4:	e1a02006 	mov	r2, r6
  6208d8:	e1a0000a 	mov	r0, sl
  6208dc:	e1a01005 	mov	r1, r5
  6208e0:	ebfc87c6 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  6208e4:	ee192a90 	fmrs	r2, s19
  6208e8:	e1a0000a 	mov	r0, sl
  6208ec:	e1a01005 	mov	r1, r5
  6208f0:	ebfc87a6 	bl	542790 <_ZN12SoundManager8setPitchERN3vox13EmitterHandleEf>
  6208f4:	ee686a89 	fmuls	s13, s17, s18
  6208f8:	e1a0000a 	mov	r0, sl
  6208fc:	e1a01005 	mov	r1, r5
  620900:	ee162a90 	fmrs	r2, s13
  620904:	ebfc86c4 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  620908:	e1a0000a 	mov	r0, sl
  62090c:	e1a01005 	mov	r1, r5
  620910:	e2842f51 	add	r2, r4, #324	; 0x144
  620914:	ebfc87a3 	bl	5427a8 <_ZN12SoundManager11setVelocityERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  620918:	eaffff2d 	b	6205d4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x94>
  62091c:	e1a01005 	mov	r1, r5
  620920:	e3a02000 	mov	r2, #0	; 0x0
  620924:	e1a0000a 	mov	r0, sl
  620928:	ebfc82e5 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  62092c:	e1a0000a 	mov	r0, sl
  620930:	e1a01008 	mov	r1, r8
  620934:	ebfc86a9 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  620938:	e3500000 	cmp	r0, #0	; 0x0
  62093c:	0a00005d 	beq	620ab8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x578>
  620940:	e1a02006 	mov	r2, r6
  620944:	e1a0000a 	mov	r0, sl
  620948:	e1a01008 	mov	r1, r8
  62094c:	ebfc87ab 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  620950:	ee687a89 	fmuls	s15, s17, s18
  620954:	e1a0000a 	mov	r0, sl
  620958:	e1a01008 	mov	r1, r8
  62095c:	ee172a90 	fmrs	r2, s15
  620960:	ebfc86ad 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  620964:	e1a0000a 	mov	r0, sl
  620968:	e1a01008 	mov	r1, r8
  62096c:	e2842f51 	add	r2, r4, #324	; 0x144
  620970:	ebfc878c 	bl	5427a8 <_ZN12SoundManager11setVelocityERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  620974:	eaffff16 	b	6205d4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x94>
  620978:	e2845e3e 	add	r5, r4, #992	; 0x3e0
  62097c:	e1a0000a 	mov	r0, sl
  620980:	e1a01005 	mov	r1, r5
  620984:	ebfc8695 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  620988:	e3500000 	cmp	r0, #0	; 0x0
  62098c:	1affff68 	bne	620734 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1f4>
  620990:	e3a07e7d 	mov	r7, #2000	; 0x7d0
  620994:	e5847458 	str	r7, [r4, #1112]
  620998:	eaffff6b 	b	62074c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x20c>
  62099c:	eb0bbf4d 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  6209a0:	e59f10bc 	ldr	r1, [pc, #188]	; 620a64 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x524>
  6209a4:	e30021df 	movw	r2, #479	; 0x1df
  6209a8:	e3a03001 	mov	r3, #1	; 0x1
  6209ac:	e08f1001 	add	r1, pc, r1
  6209b0:	e1a08000 	mov	r8, r0
  6209b4:	e3a00f56 	mov	r0, #344	; 0x158
  6209b8:	ebf5ae3b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6209bc:	e1a01008 	mov	r1, r8
  6209c0:	e1a0a000 	mov	sl, r0
  6209c4:	ebfc7f11 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  6209c8:	e585a000 	str	sl, [r5]
  6209cc:	eafffee6 	b	62056c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x2c>
  6209d0:	e1a0000a 	mov	r0, sl
  6209d4:	e1a01008 	mov	r1, r8
  6209d8:	ebfc8bcd 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  6209dc:	e3500000 	cmp	r0, #0	; 0x0
  6209e0:	1affff7a 	bne	6207d0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x290>
  6209e4:	e1a00004 	mov	r0, r4
  6209e8:	ebfffec0 	bl	6204f0 <_ZNK7Vehicle21canPlayNPCEngineSoundEv>
  6209ec:	e3500000 	cmp	r0, #0	; 0x0
  6209f0:	0affff7a 	beq	6207e0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x2a0>
  6209f4:	e28d7028 	add	r7, sp, #40	; 0x28
  6209f8:	e1a01008 	mov	r1, r8
  6209fc:	e1a00007 	mov	r0, r7
  620a00:	eb0bdfbb 	bl	9188f4 <_ZN3vox13EmitterHandleC1ERKS0_>
  620a04:	e1a0000a 	mov	r0, sl
  620a08:	e1a01007 	mov	r1, r7
  620a0c:	e1a02006 	mov	r2, r6
  620a10:	eb003a40 	bl	62f318 <_ZN10VehicleTabD0Ev+0xf48>
  620a14:	e1a00007 	mov	r0, r7
  620a18:	eb0bdf76 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  620a1c:	eaffff6f 	b	6207e0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x2a0>
  620a20:	9999999a 	.word	0x9999999a
  620a24:	3fc99999 	.word	0x3fc99999
  620a28:	45fa0000 	.word	0x45fa0000
  620a2c:	3e99999a 	.word	0x3e99999a
  620a30:	00000000 	.word	0x00000000
  620a34:	44c80000 	.word	0x44c80000
  620a38:	45c80000 	.word	0x45c80000
  620a3c:	3f286eac 	.word	0x3f286eac
  620a40:	3eaf22a8 	.word	0x3eaf22a8
  620a44:	44fa0000 	.word	0x44fa0000
  620a48:	3eb33333 	.word	0x3eb33333
  620a4c:	3f99999a 	.word	0x3f99999a
  620a50:	455ac000 	.word	0x455ac000
  620a54:	3fc90fdb 	.word	0x3fc90fdb
  620a58:	00866a2c 	.word	0x00866a2c
  620a5c:	00868608 	.word	0x00868608
  620a60:	00a107ec 	.word	0x00a107ec
  620a64:	0070958c 	.word	0x0070958c
  620a68:	e1a0000a 	mov	r0, sl
  620a6c:	e1a01005 	mov	r1, r5
  620a70:	ebfc8ba7 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  620a74:	e3500000 	cmp	r0, #0	; 0x0
  620a78:	1affff4b 	bne	6207ac <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x26c>
  620a7c:	e1a00004 	mov	r0, r4
  620a80:	ebfffe9a 	bl	6204f0 <_ZNK7Vehicle21canPlayNPCEngineSoundEv>
  620a84:	e3500000 	cmp	r0, #0	; 0x0
  620a88:	0affff4b 	beq	6207bc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x27c>
  620a8c:	e28d7050 	add	r7, sp, #80	; 0x50
  620a90:	e1a01005 	mov	r1, r5
  620a94:	e1a00007 	mov	r0, r7
  620a98:	eb0bdf95 	bl	9188f4 <_ZN3vox13EmitterHandleC1ERKS0_>
  620a9c:	e1a0000a 	mov	r0, sl
  620aa0:	e1a01007 	mov	r1, r7
  620aa4:	e1a02006 	mov	r2, r6
  620aa8:	eb003a1a 	bl	62f318 <_ZN10VehicleTabD0Ev+0xf48>
  620aac:	e1a00007 	mov	r0, r7
  620ab0:	eb0bdf50 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  620ab4:	eaffff40 	b	6207bc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x27c>
  620ab8:	e1a0000a 	mov	r0, sl
  620abc:	e1a01008 	mov	r1, r8
  620ac0:	ebfc8b93 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  620ac4:	e3500000 	cmp	r0, #0	; 0x0
  620ac8:	1affff9c 	bne	620940 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x400>
  620acc:	e1a00004 	mov	r0, r4
  620ad0:	ebfffe86 	bl	6204f0 <_ZNK7Vehicle21canPlayNPCEngineSoundEv>
  620ad4:	e3500000 	cmp	r0, #0	; 0x0
  620ad8:	0affff9c 	beq	620950 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x410>
  620adc:	e1a01008 	mov	r1, r8
  620ae0:	e1a0000d 	mov	r0, sp
  620ae4:	eb0bdf82 	bl	9188f4 <_ZN3vox13EmitterHandleC1ERKS0_>
  620ae8:	e1a0000a 	mov	r0, sl
  620aec:	e1a0100d 	mov	r1, sp
  620af0:	e1a02006 	mov	r2, r6
  620af4:	eb003a07 	bl	62f318 <_ZN10VehicleTabD0Ev+0xf48>
  620af8:	e1a0000d 	mov	r0, sp
  620afc:	e1a0500d 	mov	r5, sp
  620b00:	eb0bdf3c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  620b04:	eaffff91 	b	620950 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x410>
  620b08:	e1a0000a 	mov	r0, sl
  620b0c:	e1a01005 	mov	r1, r5
  620b10:	ebfc8b7f 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  620b14:	e3500000 	cmp	r0, #0	; 0x0
  620b18:	1affff6d 	bne	6208d4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x394>
  620b1c:	e1a00004 	mov	r0, r4
  620b20:	ebfffe72 	bl	6204f0 <_ZNK7Vehicle21canPlayNPCEngineSoundEv>
  620b24:	e3500000 	cmp	r0, #0	; 0x0
  620b28:	0affff6d 	beq	6208e4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3a4>
  620b2c:	e28d7078 	add	r7, sp, #120	; 0x78
  620b30:	e1a01005 	mov	r1, r5
  620b34:	e1a00007 	mov	r0, r7
  620b38:	eb0bdf6d 	bl	9188f4 <_ZN3vox13EmitterHandleC1ERKS0_>
  620b3c:	e1a0000a 	mov	r0, sl
  620b40:	e1a01007 	mov	r1, r7
  620b44:	e1a02006 	mov	r2, r6
  620b48:	eb0039f2 	bl	62f318 <_ZN10VehicleTabD0Ev+0xf48>
  620b4c:	e1a00007 	mov	r0, r7
  620b50:	eb0bdf28 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  620b54:	eaffff62 	b	6208e4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3a4>
  620b58:	e5d437e0 	ldrb	r3, [r4, #2016]
  620b5c:	e3530000 	cmp	r3, #0	; 0x0
  620b60:	1afffeb6 	bne	620640 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x100>
  620b64:	eafffe88 	b	62058c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x4c>

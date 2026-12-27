/* _ZN12FlyingCamera6updateEf
 * FlyingCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18382
 * Address: 0x00505518  Size: 0x6b0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18382
 * Status: analysis listing
 */

00505518 <_ZN12FlyingCamera6updateEf>:
  505518:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  50551c:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  505520:	e24ddf43 	sub	sp, sp, #268	; 0x10c
  505524:	e3a06000 	mov	r6, #0	; 0x0
  505528:	e28d7004 	add	r7, sp, #4	; 0x4
  50552c:	e1a04000 	mov	r4, r0
  505530:	e3a02040 	mov	r2, #64	; 0x40
  505534:	e1a08001 	mov	r8, r1
  505538:	e1a00007 	mov	r0, r7
  50553c:	e1a01006 	mov	r1, r6
  505540:	e59f5398 	ldr	r5, [pc, #920]	; 5058e0 <_ZN12FlyingCamera6updateEf+0x3c8>
  505544:	ebf9ad89 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  505548:	eef77a00 	fconsts	s15, #112
  50554c:	e59f2390 	ldr	r2, [pc, #912]	; 5058e4 <_ZN12FlyingCamera6updateEf+0x3cc>
  505550:	e08f5005 	add	r5, pc, r5
  505554:	e5943040 	ldr	r3, [r4, #64]
  505558:	e1a01007 	mov	r1, r7
  50555c:	e5cd6044 	strb	r6, [sp, #68]
  505560:	e7952002 	ldr	r2, [r5, r2]
  505564:	ed927a00 	flds	s14, [r2]
  505568:	e59f2378 	ldr	r2, [pc, #888]	; 5058e8 <_ZN12FlyingCamera6updateEf+0x3d0>
  50556c:	e7952002 	ldr	r2, [r5, r2]
  505570:	edd26a00 	flds	s13, [r2]
  505574:	edcd6a0f 	fsts	s13, [sp, #60]
  505578:	eeb17a47 	fnegs	s14, s14
  50557c:	edcd7a10 	fsts	s15, [sp, #64]
  505580:	edcd7a01 	fsts	s15, [sp, #4]
  505584:	edcd7a06 	fsts	s15, [sp, #24]
  505588:	edcd7a0b 	fsts	s15, [sp, #44]
  50558c:	ed8d7a0e 	fsts	s14, [sp, #56]
  505590:	e5930000 	ldr	r0, [r3]
  505594:	eb064a2a 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  505598:	e5943004 	ldr	r3, [r4, #4]
  50559c:	e3a01001 	mov	r1, #1	; 0x1
  5055a0:	e5930024 	ldr	r0, [r3, #36]
  5055a4:	eb064dd5 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  5055a8:	ebfa1552 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5055ac:	e59030bc 	ldr	r3, [r0, #188]
  5055b0:	e5d3306a 	ldrb	r3, [r3, #106]
  5055b4:	e1530006 	cmp	r3, r6
  5055b8:	0a0000d3 	beq	50590c <_ZN12FlyingCamera6updateEf+0x3f4>
  5055bc:	e5d4306c 	ldrb	r3, [r4, #108]
  5055c0:	e1530006 	cmp	r3, r6
  5055c4:	1a0000d0 	bne	50590c <_ZN12FlyingCamera6updateEf+0x3f4>
  5055c8:	e5943000 	ldr	r3, [r4]
  5055cc:	e1a00004 	mov	r0, r4
  5055d0:	e1a0e00f 	mov	lr, pc
  5055d4:	e593f008 	ldr	pc, [r3, #8]
  5055d8:	e5941040 	ldr	r1, [r4, #64]
  5055dc:	e1a06000 	mov	r6, r0
  5055e0:	e28d00fc 	add	r0, sp, #252	; 0xfc
  5055e4:	ebfa2bf2 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  5055e8:	edd65a02 	flds	s11, [r6, #8]
  5055ec:	edd66a00 	flds	s13, [r6]
  5055f0:	ed9d7a40 	flds	s14, [sp, #256]
  5055f4:	eddd7a3f 	flds	s15, [sp, #252]
  5055f8:	ed966a01 	flds	s12, [r6, #4]
  5055fc:	ee767ae7 	fsubs	s15, s13, s15
  505600:	e284005c 	add	r0, r4, #92	; 0x5c
  505604:	ee366a47 	fsubs	s12, s12, s14
  505608:	ed9d7a41 	flds	s14, [sp, #260]
  50560c:	edc47a17 	fsts	s15, [r4, #92]
  505610:	ee357ac7 	fsubs	s14, s11, s14
  505614:	ed846a18 	fsts	s12, [r4, #96]
  505618:	ed847a19 	fsts	s14, [r4, #100]
  50561c:	ebfbbc6d 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  505620:	e3a03001 	mov	r3, #1	; 0x1
  505624:	e28d00f0 	add	r0, sp, #240	; 0xf0
  505628:	e5c4306c 	strb	r3, [r4, #108]
  50562c:	e5c4306d 	strb	r3, [r4, #109]
  505630:	e5941040 	ldr	r1, [r4, #64]
  505634:	ebfa2bde 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  505638:	e5d4306c 	ldrb	r3, [r4, #108]
  50563c:	eddd7a3e 	flds	s15, [sp, #248]
  505640:	edc47a16 	fsts	s15, [r4, #88]
  505644:	e3530000 	cmp	r3, #0	; 0x0
  505648:	0a0000b7 	beq	50592c <_ZN12FlyingCamera6updateEf+0x414>
  50564c:	e28d00e4 	add	r0, sp, #228	; 0xe4
  505650:	e5941040 	ldr	r1, [r4, #64]
  505654:	e5946004 	ldr	r6, [r4, #4]
  505658:	ebfa2bd5 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50565c:	eddd7a3b 	flds	s15, [sp, #236]
  505660:	e28d006c 	add	r0, sp, #108	; 0x6c
  505664:	edc47a16 	fsts	s15, [r4, #88]
  505668:	edd47a18 	flds	s15, [r4, #96]
  50566c:	edcd7a1c 	fsts	s15, [sp, #112]
  505670:	edd47a17 	flds	s15, [r4, #92]
  505674:	edcd7a1b 	fsts	s15, [sp, #108]
  505678:	eddf7aa0 	flds	s15, [pc, #640]
  50567c:	edcd7a1d 	fsts	s15, [sp, #116]
  505680:	ebfbbc54 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  505684:	ed947a18 	flds	s14, [r4, #96]
  505688:	eddd7a1c 	flds	s15, [sp, #112]
  50568c:	ee677a27 	fmuls	s15, s14, s15
  505690:	ed946a17 	flds	s12, [r4, #92]
  505694:	ed9d7a1b 	flds	s14, [sp, #108]
  505698:	edd46a19 	flds	s13, [r4, #100]
  50569c:	ee467a07 	fmacs	s15, s12, s14
  5056a0:	ed9d7a1d 	flds	s14, [sp, #116]
  5056a4:	ee467a87 	fmacs	s15, s13, s14
  5056a8:	eeb77a00 	fconsts	s14, #112
  5056ac:	eef47ac7 	fcmpes	s15, s14
  5056b0:	eef1fa10 	fmstat
  5056b4:	cef07a47 	fcpysgt	s15, s14
  5056b8:	ca000003 	bgt	5056cc <_ZN12FlyingCamera6updateEf+0x1b4>
  5056bc:	eebf7a00 	fconsts	s14, #240
  5056c0:	eef47a47 	fcmps	s15, s14
  5056c4:	eef1fa10 	fmstat
  5056c8:	4ef07a47 	fcpysmi	s15, s14
  5056cc:	eeb75ae7 	fcvtds	d5, s15
  5056d0:	ec510b15 	vmov	r0, r1, d5
  5056d4:	ebf9ae1e 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  5056d8:	edd47a19 	flds	s15, [r4, #100]
  5056dc:	eef57ac0 	fcmpezs	s15
  5056e0:	ed9f7b7a 	vldr	d7, [pc, #488]	; 5058d0 <_ZN12FlyingCamera6updateEf+0x3b8>
  5056e4:	e59f3200 	ldr	r3, [pc, #512]	; 5058ec <_ZN12FlyingCamera6updateEf+0x3d4>
  5056e8:	eef1fa10 	fmstat
  5056ec:	e7953003 	ldr	r3, [r5, r3]
  5056f0:	ec410b16 	vmov	d6, r0, r1
  5056f4:	ee268b07 	fmuld	d8, d6, d7
  5056f8:	edd47a0c 	flds	s15, [r4, #48]
  5056fc:	eeb78bc8 	fcvtsd	s16, d8
  505700:	4eb18a48 	fnegsmi	s16, s16
  505704:	ee388a67 	fsubs	s16, s16, s15
  505708:	edd37a00 	flds	s15, [r3]
  50570c:	eeb48ae7 	fcmpes	s16, s15
  505710:	eef1fa10 	fmstat
  505714:	ceb08a67 	fcpysgt	s16, s15
  505718:	ca000005 	bgt	505734 <_ZN12FlyingCamera6updateEf+0x21c>
  50571c:	e59f31cc 	ldr	r3, [pc, #460]	; 5058f0 <_ZN12FlyingCamera6updateEf+0x3d8>
  505720:	e7953003 	ldr	r3, [r5, r3]
  505724:	edd37a00 	flds	s15, [r3]
  505728:	eeb48a67 	fcmps	s16, s15
  50572c:	eef1fa10 	fmstat
  505730:	4eb08a67 	fcpysmi	s16, s15
  505734:	ed9f7a71 	flds	s14, [pc, #452]
  505738:	ed9d6a1b 	flds	s12, [sp, #108]
  50573c:	eddd7a1c 	flds	s15, [sp, #112]
  505740:	ee467a07 	fmacs	s15, s12, s14
  505744:	ed9d6a1d 	flds	s12, [sp, #116]
  505748:	ee467a07 	fmacs	s15, s12, s14
  50574c:	eef76a00 	fconsts	s13, #112
  505750:	eef47ae6 	fcmpes	s15, s13
  505754:	eef1fa10 	fmstat
  505758:	cef07a66 	fcpysgt	s15, s13
  50575c:	da0000f7 	ble	505b40 <_ZN12FlyingCamera6updateEf+0x628>
  505760:	eeb75ae7 	fcvtds	d5, s15
  505764:	ed9fbb5b 	vldr	d11, [pc, #364]	; 5058d8 <_ZN12FlyingCamera6updateEf+0x3c0>
  505768:	ec510b15 	vmov	r0, r1, d5
  50576c:	ebf9adf8 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  505770:	ed9f7a62 	flds	s14, [pc, #392]
  505774:	eddd6a1c 	flds	s13, [sp, #112]
  505778:	eddd7a1b 	flds	s15, [sp, #108]
  50577c:	ee567a87 	fmscs	s15, s13, s14
  505780:	ed9f6b52 	vldr	d6, [pc, #328]	; 5058d0 <_ZN12FlyingCamera6updateEf+0x3b8>
  505784:	ee777a87 	fadds	s15, s15, s14
  505788:	ec410b15 	vmov	d5, r0, r1
  50578c:	eef47ac7 	fcmpes	s15, s14
  505790:	eeb77ac8 	fcvtds	d7, s16
  505794:	eef1fa10 	fmstat
  505798:	ed9f8a58 	flds	s16, [pc, #352]
  50579c:	ee256b06 	fmuld	d6, d5, d6
  5057a0:	ee279b0b 	fmuld	d9, d7, d11
  5057a4:	eef78bc6 	fcvtsd	s17, d6
  5057a8:	ec510b19 	vmov	r0, r1, d9
  5057ac:	4ef18a68 	fnegsmi	s17, s17
  5057b0:	ebf9ac25 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  5057b4:	ec410b16 	vmov	d6, r0, r1
  5057b8:	ec510b19 	vmov	r0, r1, d9
  5057bc:	eeb7abc6 	fcvtsd	s20, d6
  5057c0:	ebf9abcd 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  5057c4:	ed947a0b 	flds	s14, [r4, #44]
  5057c8:	ee788ac7 	fsubs	s17, s17, s14
  5057cc:	eeb77ae8 	fcvtds	d7, s17
  5057d0:	ee279b0b 	fmuld	d9, d7, d11
  5057d4:	ec410b17 	vmov	d7, r0, r1
  5057d8:	eef78bc7 	fcvtsd	s17, d7
  5057dc:	ec510b19 	vmov	r0, r1, d9
  5057e0:	eef07a68 	fcpys	s15, s17
  5057e4:	ee4a7a08 	fmacs	s15, s20, s16
  5057e8:	ee777a88 	fadds	s15, s15, s16
  5057ec:	edcd7a23 	fsts	s15, [sp, #140]
  5057f0:	ebf9ac15 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  5057f4:	ee08aac8 	fnmacs	s20, s17, s16
  5057f8:	ee7a8a08 	fadds	s17, s20, s16
  5057fc:	ec410b15 	vmov	d5, r0, r1
  505800:	ec510b19 	vmov	r0, r1, d9
  505804:	eeb7abc5 	fcvtsd	s20, d5
  505808:	ebf9abbb 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  50580c:	ee287a8a 	fmuls	s14, s17, s20
  505810:	ec410b15 	vmov	d5, r0, r1
  505814:	eef76bc5 	fcvtsd	s13, d5
  505818:	e28d0084 	add	r0, sp, #132	; 0x84
  50581c:	ee687aa6 	fmuls	s15, s17, s13
  505820:	ee067a88 	fmacs	s14, s13, s16
  505824:	ee5a7a08 	fmscs	s15, s20, s16
  505828:	ee377a08 	fadds	s14, s14, s16
  50582c:	ee777a88 	fadds	s15, s15, s16
  505830:	ed8d7a22 	fsts	s14, [sp, #136]
  505834:	edcd7a21 	fsts	s15, [sp, #132]
  505838:	ebfbbbe6 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  50583c:	e59f30b8 	ldr	r3, [pc, #184]	; 5058fc <_ZN12FlyingCamera6updateEf+0x3e4>
  505840:	ed9d6a23 	flds	s12, [sp, #140]
  505844:	ed848a0c 	fsts	s16, [r4, #48]
  505848:	ed848a0b 	fsts	s16, [r4, #44]
  50584c:	ed846a19 	fsts	s12, [r4, #100]
  505850:	e28d00d8 	add	r0, sp, #216	; 0xd8
  505854:	eddd6a21 	flds	s13, [sp, #132]
  505858:	edc46a17 	fsts	s13, [r4, #92]
  50585c:	ed9d7a22 	flds	s14, [sp, #136]
  505860:	e7953003 	ldr	r3, [r5, r3]
  505864:	ed847a18 	fsts	s14, [r4, #96]
  505868:	edd37a00 	flds	s15, [r3]
  50586c:	ee278a86 	fmuls	s16, s15, s12
  505870:	e59f3080 	ldr	r3, [pc, #128]	; 5058f8 <_ZN12FlyingCamera6updateEf+0x3e0>
  505874:	e7953003 	ldr	r3, [r5, r3]
  505878:	ee279a87 	fmuls	s18, s15, s14
  50587c:	ed838a00 	fsts	s16, [r3]
  505880:	e5941040 	ldr	r1, [r4, #64]
  505884:	ee678aa6 	fmuls	s17, s15, s13
  505888:	ebfa2b49 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50588c:	ed9d7a36 	flds	s14, [sp, #216]
  505890:	eddd7a38 	flds	s15, [sp, #224]
  505894:	e1a00006 	mov	r0, r6
  505898:	e284105c 	add	r1, r4, #92	; 0x5c
  50589c:	e1a02008 	mov	r2, r8
  5058a0:	e3a03000 	mov	r3, #0	; 0x0
  5058a4:	ee788a87 	fadds	s17, s17, s14
  5058a8:	ed9d7a37 	flds	s14, [sp, #220]
  5058ac:	ee388a27 	fadds	s16, s16, s15
  5058b0:	edc48a02 	fsts	s17, [r4, #8]
  5058b4:	ee399a07 	fadds	s18, s18, s14
  5058b8:	ed848a04 	fsts	s16, [r4, #16]
  5058bc:	ed849a03 	fsts	s18, [r4, #12]
  5058c0:	eb0455e2 	bl	61b050 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb>
  5058c4:	e28ddf43 	add	sp, sp, #268	; 0x10c
  5058c8:	ecbd8b08 	vldmia	sp!, {d8-d11}
  5058cc:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5058d0:	00000000 	.word	0x00000000
  5058d4:	404ca5dc 	.word	0x404ca5dc
  5058d8:	a2529d39 	.word	0xa2529d39
  5058dc:	3f91df46 	.word	0x3f91df46
  5058e0:	0097ff54 	.word	0x0097ff54
  5058e4:	0000359c 	.word	0x0000359c
  5058e8:	000019bc 	.word	0x000019bc
  5058ec:	00002660 	.word	0x00002660
  5058f0:	00000fc0 	.word	0x00000fc0
  5058f4:	000042f4 	.word	0x000042f4
  5058f8:	00002b4c 	.word	0x00002b4c
  5058fc:	00000bb0 	.word	0x00000bb0
  505900:	00000000 	.word	0x00000000
  505904:	3e4ccccd 	.word	0x3e4ccccd
  505908:	447a0000 	.word	0x447a0000
  50590c:	ebfa1479 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  505910:	e59030bc 	ldr	r3, [r0, #188]
  505914:	e5d3606a 	ldrb	r6, [r3, #106]
  505918:	e3560000 	cmp	r6, #0	; 0x0
  50591c:	0a00008c 	beq	505b54 <_ZN12FlyingCamera6updateEf+0x63c>
  505920:	e5d4306c 	ldrb	r3, [r4, #108]
  505924:	e3530000 	cmp	r3, #0	; 0x0
  505928:	1affff47 	bne	50564c <_ZN12FlyingCamera6updateEf+0x134>
  50592c:	e5d4306d 	ldrb	r3, [r4, #109]
  505930:	e3530000 	cmp	r3, #0	; 0x0
  505934:	1affff44 	bne	50564c <_ZN12FlyingCamera6updateEf+0x134>
  505938:	e51f304c 	ldr	r3, [pc, #-76]	; 5058f4 <_ZN12FlyingCamera6updateEf+0x3dc>
  50593c:	e7953003 	ldr	r3, [r5, r3]
  505940:	e5d33000 	ldrb	r3, [r3]
  505944:	e3530000 	cmp	r3, #0	; 0x0
  505948:	1affff3f 	bne	50564c <_ZN12FlyingCamera6updateEf+0x134>
  50594c:	e5943004 	ldr	r3, [r4, #4]
  505950:	e3530000 	cmp	r3, #0	; 0x0
  505954:	0affffda 	beq	5058c4 <_ZN12FlyingCamera6updateEf+0x3ac>
  505958:	e5932024 	ldr	r2, [r3, #36]
  50595c:	e3520000 	cmp	r2, #0	; 0x0
  505960:	0affffd7 	beq	5058c4 <_ZN12FlyingCamera6updateEf+0x3ac>
  505964:	e59336a0 	ldr	r3, [r3, #1696]
  505968:	ee093a10 	fmsr	s18, r3
  50596c:	eeb89ac9 	fsitos	s18, s18
  505970:	e51f3080 	ldr	r3, [pc, #-128]	; 5058f8 <_ZN12FlyingCamera6updateEf+0x3e0>
  505974:	e51f2080 	ldr	r2, [pc, #-128]	; 5058fc <_ZN12FlyingCamera6updateEf+0x3e4>
  505978:	e28d00cc 	add	r0, sp, #204	; 0xcc
  50597c:	e7953003 	ldr	r3, [r5, r3]
  505980:	e7952002 	ldr	r2, [r5, r2]
  505984:	ed928a00 	flds	s16, [r2]
  505988:	ed839a00 	fsts	s18, [r3]
  50598c:	e5941040 	ldr	r1, [r4, #64]
  505990:	ebfa2b07 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  505994:	ee697a09 	fmuls	s15, s18, s18
  505998:	ed9d7a35 	flds	s14, [sp, #212]
  50599c:	ed847a16 	fsts	s14, [r4, #88]
  5059a0:	ee587a08 	fmscs	s15, s16, s16
  5059a4:	eeb77ae7 	fcvtds	d7, s15
  5059a8:	eeb18bc7 	fsqrtd	d8, d7
  5059ac:	eeb48b48 	fcmpd	d8, d8
  5059b0:	eef1fa10 	fmstat
  5059b4:	0a000002 	beq	5059c4 <_ZN12FlyingCamera6updateEf+0x4ac>
  5059b8:	ec510b17 	vmov	r0, r1, d7
  5059bc:	ebf9abc9 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  5059c0:	ec410b18 	vmov	d8, r0, r1
  5059c4:	e5943004 	ldr	r3, [r4, #4]
  5059c8:	e28d70c0 	add	r7, sp, #192	; 0xc0
  5059cc:	e28da0b4 	add	sl, sp, #180	; 0xb4
  5059d0:	e1a00007 	mov	r0, r7
  5059d4:	e1a01003 	mov	r1, r3
  5059d8:	e28d50a8 	add	r5, sp, #168	; 0xa8
  5059dc:	e5933000 	ldr	r3, [r3]
  5059e0:	e28d6078 	add	r6, sp, #120	; 0x78
  5059e4:	e1a0e00f 	mov	lr, pc
  5059e8:	e593f078 	ldr	pc, [r3, #120]
  5059ec:	e1a01007 	mov	r1, r7
  5059f0:	e1a0000a 	mov	r0, sl
  5059f4:	e28d7084 	add	r7, sp, #132	; 0x84
  5059f8:	eb0038d7 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  5059fc:	eef75bc8 	fcvtsd	s11, d8
  505a00:	e1a0100a 	mov	r1, sl
  505a04:	e1a00005 	mov	r0, r5
  505a08:	ee152a90 	fmrs	r2, s11
  505a0c:	ebfbbb8a 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  505a10:	e28d209c 	add	r2, sp, #156	; 0x9c
  505a14:	e1a01005 	mov	r1, r5
  505a18:	e28d0090 	add	r0, sp, #144	; 0x90
  505a1c:	ed5f7a49 	flds	s15, [pc, #-292]
  505a20:	ed8d9a29 	fsts	s18, [sp, #164]
  505a24:	edcd7a28 	fsts	s15, [sp, #160]
  505a28:	edcd7a27 	fsts	s15, [sp, #156]
  505a2c:	ebfbbb59 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  505a30:	eddd7a24 	flds	s15, [sp, #144]
  505a34:	edc47a13 	fsts	s15, [r4, #76]
  505a38:	e1a00006 	mov	r0, r6
  505a3c:	eddd7a25 	flds	s15, [sp, #148]
  505a40:	edc47a14 	fsts	s15, [r4, #80]
  505a44:	eddd7a26 	flds	s15, [sp, #152]
  505a48:	e5941040 	ldr	r1, [r4, #64]
  505a4c:	edc47a15 	fsts	s15, [r4, #84]
  505a50:	e2845008 	add	r5, r4, #8	; 0x8
  505a54:	ebfa2ad6 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  505a58:	e1a01006 	mov	r1, r6
  505a5c:	e1a00007 	mov	r0, r7
  505a60:	e28d606c 	add	r6, sp, #108	; 0x6c
  505a64:	e284204c 	add	r2, r4, #76	; 0x4c
  505a68:	ebfbbb4a 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  505a6c:	e1a01007 	mov	r1, r7
  505a70:	e1a00006 	mov	r0, r6
  505a74:	e1a02005 	mov	r2, r5
  505a78:	ebfbbb7c 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  505a7c:	ee068a10 	fmsr	s12, r8
  505a80:	ed5f7a61 	flds	s15, [pc, #-388]
  505a84:	eec67a27 	fdivs	s15, s12, s15
  505a88:	ed9d7a1d 	flds	s14, [sp, #116]
  505a8c:	e28d7060 	add	r7, sp, #96	; 0x60
  505a90:	e1a02006 	mov	r2, r6
  505a94:	e1a01005 	mov	r1, r5
  505a98:	e1a00007 	mov	r0, r7
  505a9c:	e28d6054 	add	r6, sp, #84	; 0x54
  505aa0:	e284505c 	add	r5, r4, #92	; 0x5c
  505aa4:	ee676a27 	fmuls	s13, s14, s15
  505aa8:	ed9d7a1b 	flds	s14, [sp, #108]
  505aac:	edcd6a1d 	fsts	s13, [sp, #116]
  505ab0:	ee277a27 	fmuls	s14, s14, s15
  505ab4:	eddd6a1c 	flds	s13, [sp, #112]
  505ab8:	ee667aa7 	fmuls	s15, s13, s15
  505abc:	ed8d7a1b 	fsts	s14, [sp, #108]
  505ac0:	edcd7a1c 	fsts	s15, [sp, #112]
  505ac4:	ebfbbb33 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  505ac8:	e1a01007 	mov	r1, r7
  505acc:	e1a00004 	mov	r0, r4
  505ad0:	ebffed75 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  505ad4:	e5943000 	ldr	r3, [r4]
  505ad8:	e1a00004 	mov	r0, r4
  505adc:	e5947004 	ldr	r7, [r4, #4]
  505ae0:	e1a0e00f 	mov	lr, pc
  505ae4:	e593f008 	ldr	pc, [r3, #8]
  505ae8:	e5941040 	ldr	r1, [r4, #64]
  505aec:	e1a0a000 	mov	sl, r0
  505af0:	e1a00006 	mov	r0, r6
  505af4:	ebfa2aae 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  505af8:	e1a0100a 	mov	r1, sl
  505afc:	e1a02006 	mov	r2, r6
  505b00:	e28d0048 	add	r0, sp, #72	; 0x48
  505b04:	ebfbbb59 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  505b08:	eddd7a12 	flds	s15, [sp, #72]
  505b0c:	edc47a17 	fsts	s15, [r4, #92]
  505b10:	e1a00005 	mov	r0, r5
  505b14:	eddd7a13 	flds	s15, [sp, #76]
  505b18:	edc47a18 	fsts	s15, [r4, #96]
  505b1c:	eddd7a14 	flds	s15, [sp, #80]
  505b20:	edc47a19 	fsts	s15, [r4, #100]
  505b24:	ebfbbb2b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  505b28:	e1a00007 	mov	r0, r7
  505b2c:	e1a01005 	mov	r1, r5
  505b30:	e1a02008 	mov	r2, r8
  505b34:	e3a03000 	mov	r3, #0	; 0x0
  505b38:	eb045544 	bl	61b050 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb>
  505b3c:	eaffff60 	b	5058c4 <_ZN12FlyingCamera6updateEf+0x3ac>
  505b40:	eebf7a00 	fconsts	s14, #240
  505b44:	eef47a47 	fcmps	s15, s14
  505b48:	eef1fa10 	fmstat
  505b4c:	4ef07a47 	fcpysmi	s15, s14
  505b50:	eaffff02 	b	505760 <_ZN12FlyingCamera6updateEf+0x248>
  505b54:	e5943004 	ldr	r3, [r4, #4]
  505b58:	e1a00003 	mov	r0, r3
  505b5c:	e5933000 	ldr	r3, [r3]
  505b60:	e1a0e00f 	mov	lr, pc
  505b64:	e593f0a0 	ldr	pc, [r3, #160]
  505b68:	ee050a10 	fmsr	s10, r0
  505b6c:	eeb55a40 	fcmpzs	s10
  505b70:	eef1fa10 	fmstat
  505b74:	0affff69 	beq	505920 <_ZN12FlyingCamera6updateEf+0x408>
  505b78:	e5d4306c 	ldrb	r3, [r4, #108]
  505b7c:	e3530000 	cmp	r3, #0	; 0x0
  505b80:	1a00000b 	bne	505bb4 <_ZN12FlyingCamera6updateEf+0x69c>
  505b84:	e5942070 	ldr	r2, [r4, #112]
  505b88:	e3520e7d 	cmp	r2, #2000	; 0x7d0
  505b8c:	a5c4306d 	strbge	r3, [r4, #109]
  505b90:	aaffff65 	bge	50592c <_ZN12FlyingCamera6updateEf+0x414>
  505b94:	ed5f7aa5 	flds	s15, [pc, #-660]
  505b98:	ee058a90 	fmsr	s11, r8
  505b9c:	ee657aa7 	fmuls	s15, s11, s15
  505ba0:	eefd7ae7 	ftosizs	s15, s15
  505ba4:	ee171a90 	fmrs	r1, s15
  505ba8:	e0822001 	add	r2, r2, r1
  505bac:	e5842070 	str	r2, [r4, #112]
  505bb0:	eaffff5b 	b	505924 <_ZN12FlyingCamera6updateEf+0x40c>
  505bb4:	e1a02006 	mov	r2, r6
  505bb8:	e5846070 	str	r6, [r4, #112]
  505bbc:	e1a03006 	mov	r3, r6
  505bc0:	e5c4606c 	strb	r6, [r4, #108]
  505bc4:	eafffff2 	b	505b94 <_ZN12FlyingCamera6updateEf+0x67c>

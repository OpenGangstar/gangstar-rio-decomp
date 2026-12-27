/* _ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE
 * GPS::_attachToPath(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34441
 * Address: 0x0042f62c  Size: 0x5f8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 34441
 * Status: analysis listing
 */

0042f62c <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE>:
  42f62c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  42f630:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  42f634:	e590304c 	ldr	r3, [r0, #76]
  42f638:	e5906050 	ldr	r6, [r0, #80]
  42f63c:	e24dd020 	sub	sp, sp, #32	; 0x20
  42f640:	e1a04000 	mov	r4, r0
  42f644:	e1530006 	cmp	r3, r6
  42f648:	0a000103 	beq	42fa5c <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x430>
  42f64c:	e0636006 	rsb	r6, r3, r6
  42f650:	edd37a00 	flds	s15, [r3]
  42f654:	edcd7a05 	fsts	s15, [sp, #20]
  42f658:	edd37a01 	flds	s15, [r3, #4]
  42f65c:	e1a02146 	asr	r2, r6, #2
  42f660:	edcd7a06 	fsts	s15, [sp, #24]
  42f664:	edd37a02 	flds	s15, [r3, #8]
  42f668:	edcd7a07 	fsts	s15, [sp, #28]
  42f66c:	e0826102 	add	r6, r2, r2, lsl #2
  42f670:	e0866206 	add	r6, r6, r6, lsl #4
  42f674:	e0866406 	add	r6, r6, r6, lsl #8
  42f678:	e0866806 	add	r6, r6, r6, lsl #16
  42f67c:	e0826086 	add	r6, r2, r6, lsl #1
  42f680:	e2467001 	sub	r7, r6, #1	; 0x1
  42f684:	e3570000 	cmp	r7, #0	; 0x0
  42f688:	d3e05000 	mvnle	r5, #0	; 0x0
  42f68c:	da000068 	ble	42f834 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x208>
  42f690:	e3a02000 	mov	r2, #0	; 0x0
  42f694:	eef7aa00 	fconsts	s21, #112
  42f698:	e1a0e002 	mov	lr, r2
  42f69c:	e3e05000 	mvn	r5, #0	; 0x0
  42f6a0:	ed919a02 	flds	s18, [r1, #8]
  42f6a4:	eddf0aef 	flds	s1, [pc, #956]
  42f6a8:	ed9f0aef 	flds	s0, [pc, #956]
  42f6ac:	edd18a00 	flds	s17, [r1]
  42f6b0:	ed918a01 	flds	s16, [r1, #4]
  42f6b4:	ed9f1aed 	flds	s2, [pc, #948]
  42f6b8:	ed9faaed 	flds	s20, [pc, #948]
  42f6bc:	eddf9aed 	flds	s19, [pc, #948]
  42f6c0:	ea00002a 	b	42f770 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x144>
  42f6c4:	e083c002 	add	ip, r3, r2
  42f6c8:	ed9c7a01 	flds	s14, [ip, #4]
  42f6cc:	ee377a64 	fsubs	s14, s14, s9
  42f6d0:	eddc7a00 	flds	s15, [ip]
  42f6d4:	eddc1a02 	flds	s3, [ip, #8]
  42f6d8:	e1a02001 	mov	r2, r1
  42f6dc:	ee277a07 	fmuls	s14, s14, s14
  42f6e0:	ee777ac4 	fsubs	s15, s15, s8
  42f6e4:	ee077aa7 	fmacs	s14, s15, s15
  42f6e8:	ee787a64 	fsubs	s15, s16, s9
  42f6ec:	ee677aa7 	fmuls	s15, s15, s15
  42f6f0:	ee711ac5 	fsubs	s3, s3, s10
  42f6f4:	ee382ac4 	fsubs	s4, s17, s8
  42f6f8:	ee017aa1 	fmacs	s14, s3, s3
  42f6fc:	ee427a02 	fmacs	s15, s4, s4
  42f700:	ee392a45 	fsubs	s4, s18, s10
  42f704:	eeb17ac7 	fsqrts	s14, s14
  42f708:	ee427a02 	fmacs	s15, s4, s4
  42f70c:	eef17ae7 	fsqrts	s15, s15
  42f710:	ee877a01 	fdivs	s14, s14, s2
  42f714:	ee725ae5 	fsubs	s11, s5, s11
  42f718:	eec72a81 	fdivs	s5, s15, s2
  42f71c:	ee657aa5 	fmuls	s15, s11, s11
  42f720:	ee336a46 	fsubs	s12, s6, s12
  42f724:	ee377a20 	fadds	s14, s14, s1
  42f728:	ee467a06 	fmacs	s15, s12, s12
  42f72c:	ee277a29 	fmuls	s14, s14, s19
  42f730:	ee736ae6 	fsubs	s13, s7, s13
  42f734:	ee027a8a 	fmacs	s14, s5, s20
  42f738:	ee467aa6 	fmacs	s15, s13, s13
  42f73c:	eeb47ac0 	fcmpes	s14, s0
  42f740:	eef1fa10 	fmstat
  42f744:	41a0500e 	movmi	r5, lr
  42f748:	4d8d4a05 	fstsmi	s8, [sp, #20]
  42f74c:	4dcd4a06 	fstsmi	s9, [sp, #24]
  42f750:	4eb00a47 	fcpysmi	s0, s14
  42f754:	4d8d5a07 	fstsmi	s10, [sp, #28]
  42f758:	e1500007 	cmp	r0, r7
  42f75c:	e1a0e000 	mov	lr, r0
  42f760:	eef17ae7 	fsqrts	s15, s15
  42f764:	aa000032 	bge	42f834 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x208>
  42f768:	eec77a81 	fdivs	s15, s15, s2
  42f76c:	ee700aa7 	fadds	s1, s1, s15
  42f770:	e282100c 	add	r1, r2, #12	; 0xc
  42f774:	e083c002 	add	ip, r3, r2
  42f778:	e0830001 	add	r0, r3, r1
  42f77c:	eddc2a01 	flds	s5, [ip, #4]
  42f780:	edd05a01 	flds	s11, [r0, #4]
  42f784:	ee751ae2 	fsubs	s3, s11, s5
  42f788:	ed906a00 	flds	s12, [r0]
  42f78c:	ed9c3a00 	flds	s6, [ip]
  42f790:	edd06a02 	flds	s13, [r0, #8]
  42f794:	eddc3a02 	flds	s7, [ip, #8]
  42f798:	e28e0001 	add	r0, lr, #1	; 0x1
  42f79c:	ee617aa1 	fmuls	s15, s3, s3
  42f7a0:	ee362a43 	fsubs	s4, s12, s6
  42f7a4:	ee427a02 	fmacs	s15, s4, s4
  42f7a8:	ee367ae3 	fsubs	s14, s13, s7
  42f7ac:	ee477a07 	fmacs	s15, s14, s14
  42f7b0:	eef17ae7 	fsqrts	s15, s15
  42f7b4:	eef57a40 	fcmpzs	s15
  42f7b8:	eeb04a46 	fcpys	s8, s12
  42f7bc:	eef1fa10 	fmstat
  42f7c0:	eef04a65 	fcpys	s9, s11
  42f7c4:	eeb05a66 	fcpys	s10, s13
  42f7c8:	0affffbd 	beq	42f6c4 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x98>
  42f7cc:	ee8abaa7 	fdivs	s22, s21, s15
  42f7d0:	ee611a8b 	fmuls	s3, s3, s22
  42f7d4:	ee38ca62 	fsubs	s24, s16, s5
  42f7d8:	ee62ba0b 	fmuls	s23, s4, s22
  42f7dc:	ee2c2a21 	fmuls	s4, s24, s3
  42f7e0:	ee38cac3 	fsubs	s24, s17, s6
  42f7e4:	ee0c2a2b 	fmacs	s4, s24, s23
  42f7e8:	ee277a0b 	fmuls	s14, s14, s22
  42f7ec:	ee39ba63 	fsubs	s22, s18, s7
  42f7f0:	ee0b2a07 	fmacs	s4, s22, s14
  42f7f4:	eeb52ac0 	fcmpezs	s4
  42f7f8:	eef1fa10 	fmstat
  42f7fc:	4eb04a43 	fcpysmi	s8, s6
  42f800:	4ef04a62 	fcpysmi	s9, s5
  42f804:	4eb05a63 	fcpysmi	s10, s7
  42f808:	4affffad 	bmi	42f6c4 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x98>
  42f80c:	eeb42ae7 	fcmpes	s4, s15
  42f810:	eef1fa10 	fmstat
  42f814:	caffffaa 	bgt	42f6c4 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x98>
  42f818:	eeb05a63 	fcpys	s10, s7
  42f81c:	eeb04a43 	fcpys	s8, s6
  42f820:	eef04a62 	fcpys	s9, s5
  42f824:	ee025a07 	fmacs	s10, s4, s14
  42f828:	ee024a2b 	fmacs	s8, s4, s23
  42f82c:	ee424a21 	fmacs	s9, s4, s3
  42f830:	eaffffa3 	b	42f6c4 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x98>
  42f834:	e3a0c000 	mov	ip, #0	; 0x0
  42f838:	e28d7014 	add	r7, sp, #20	; 0x14
  42f83c:	e28d8008 	add	r8, sp, #8	; 0x8
  42f840:	e1a0300c 	mov	r3, ip
  42f844:	e1a00004 	mov	r0, r4
  42f848:	e1a01007 	mov	r1, r7
  42f84c:	e1a02008 	mov	r2, r8
  42f850:	e58dc008 	str	ip, [sp, #8]
  42f854:	e58dc00c 	str	ip, [sp, #12]
  42f858:	eddf7a87 	flds	s15, [pc, #540]
  42f85c:	e58dc010 	str	ip, [sp, #16]
  42f860:	edcd7a07 	fsts	s15, [sp, #28]
  42f864:	ebfff0ff 	bl	42bc68 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb>
  42f868:	e59da008 	ldr	sl, [sp, #8]
  42f86c:	e59dc00c 	ldr	ip, [sp, #12]
  42f870:	e15a000c 	cmp	sl, ip
  42f874:	0a000025 	beq	42f910 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x2e4>
  42f878:	e594304c 	ldr	r3, [r4, #76]
  42f87c:	ed9a7a00 	flds	s14, [sl]
  42f880:	edd37a00 	flds	s15, [r3]
  42f884:	eeb47a67 	fcmps	s14, s15
  42f888:	eef1fa10 	fmstat
  42f88c:	1a000027 	bne	42f930 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x304>
  42f890:	ed9a7a01 	flds	s14, [sl, #4]
  42f894:	edd37a01 	flds	s15, [r3, #4]
  42f898:	eeb47a67 	fcmps	s14, s15
  42f89c:	eef1fa10 	fmstat
  42f8a0:	1a000022 	bne	42f930 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x304>
  42f8a4:	ed9a7a02 	flds	s14, [sl, #8]
  42f8a8:	edd37a02 	flds	s15, [r3, #8]
  42f8ac:	eeb47a67 	fcmps	s14, s15
  42f8b0:	eef1fa10 	fmstat
  42f8b4:	1a00001d 	bne	42f930 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x304>
  42f8b8:	e59d7010 	ldr	r7, [sp, #16]
  42f8bc:	e284504c 	add	r5, r4, #76	; 0x4c
  42f8c0:	e5946050 	ldr	r6, [r4, #80]
  42f8c4:	e1a00004 	mov	r0, r4
  42f8c8:	e594e054 	ldr	lr, [r4, #84]
  42f8cc:	e2841008 	add	r1, r4, #8	; 0x8
  42f8d0:	e584a04c 	str	sl, [r4, #76]
  42f8d4:	e1a02005 	mov	r2, r5
  42f8d8:	e584c050 	str	ip, [r4, #80]
  42f8dc:	e5847054 	str	r7, [r4, #84]
  42f8e0:	e58d3008 	str	r3, [sp, #8]
  42f8e4:	e58d600c 	str	r6, [sp, #12]
  42f8e8:	e58de010 	str	lr, [sp, #16]
  42f8ec:	ebfff1fe 	bl	42c0ec <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE>
  42f8f0:	e1a00004 	mov	r0, r4
  42f8f4:	e1a01005 	mov	r1, r5
  42f8f8:	e2802058 	add	r2, r0, #88	; 0x58
  42f8fc:	e2803064 	add	r3, r0, #100	; 0x64
  42f900:	e2844070 	add	r4, r4, #112	; 0x70
  42f904:	e58d4000 	str	r4, [sp]
  42f908:	ebfff57c 	bl	42cf00 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE>
  42f90c:	e59da008 	ldr	sl, [sp, #8]
  42f910:	e35a0000 	cmp	sl, #0	; 0x0
  42f914:	0a000002 	beq	42f924 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x2f8>
  42f918:	e1a0000a 	mov	r0, sl
  42f91c:	e3a01000 	mov	r1, #0	; 0x0
  42f920:	ebfd7296 	bl	38c380 <_Z10CustomFreePvi>
  42f924:	e28dd020 	add	sp, sp, #32	; 0x20
  42f928:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  42f92c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  42f930:	e5943000 	ldr	r3, [r4]
  42f934:	e5932058 	ldr	r2, [r3, #88]
  42f938:	e3023710 	movw	r3, #10000	; 0x2710
  42f93c:	e1520003 	cmp	r2, r3
  42f940:	cafffff2 	bgt	42f910 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x2e4>
  42f944:	e3550000 	cmp	r5, #0	; 0x0
  42f948:	da000041 	ble	42fa54 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x428>
  42f94c:	e2463002 	sub	r3, r6, #2	; 0x2
  42f950:	e1530005 	cmp	r3, r5
  42f954:	da00003e 	ble	42fa54 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x428>
  42f958:	e0651006 	rsb	r1, r5, r6
  42f95c:	e5943050 	ldr	r3, [r4, #80]
  42f960:	e284a04c 	add	sl, r4, #76	; 0x4c
  42f964:	e0811081 	add	r1, r1, r1, lsl #1
  42f968:	e1a02003 	mov	r2, r3
  42f96c:	e1a0000a 	mov	r0, sl
  42f970:	e0431101 	sub	r1, r3, r1, lsl #2
  42f974:	eb008c5d 	bl	452af0 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EESA_>
  42f978:	e1a01007 	mov	r1, r7
  42f97c:	e1a02008 	mov	r2, r8
  42f980:	e1a00004 	mov	r0, r4
  42f984:	ebfff1d8 	bl	42c0ec <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE>
  42f988:	e59d7008 	ldr	r7, [sp, #8]
  42f98c:	e59d500c 	ldr	r5, [sp, #12]
  42f990:	e5946050 	ldr	r6, [r4, #80]
  42f994:	e1570005 	cmp	r7, r5
  42f998:	0a000026 	beq	42fa38 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x40c>
  42f99c:	e5942054 	ldr	r2, [r4, #84]
  42f9a0:	e0673005 	rsb	r3, r7, r5
  42f9a4:	e0662002 	rsb	r2, r6, r2
  42f9a8:	e1a03143 	asr	r3, r3, #2
  42f9ac:	e1a02142 	asr	r2, r2, #2
  42f9b0:	e0830103 	add	r0, r3, r3, lsl #2
  42f9b4:	e0821102 	add	r1, r2, r2, lsl #2
  42f9b8:	e0800200 	add	r0, r0, r0, lsl #4
  42f9bc:	e0811201 	add	r1, r1, r1, lsl #4
  42f9c0:	e0800400 	add	r0, r0, r0, lsl #8
  42f9c4:	e0811401 	add	r1, r1, r1, lsl #8
  42f9c8:	e0800800 	add	r0, r0, r0, lsl #16
  42f9cc:	e081c801 	add	ip, r1, r1, lsl #16
  42f9d0:	e0831080 	add	r1, r3, r0, lsl #1
  42f9d4:	e082208c 	add	r2, r2, ip, lsl #1
  42f9d8:	e1510002 	cmp	r1, r2
  42f9dc:	8a000028 	bhi	42fa84 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x458>
  42f9e0:	e1a00007 	mov	r0, r7
  42f9e4:	e1a02006 	mov	r2, r6
  42f9e8:	e3520000 	cmp	r2, #0	; 0x0
  42f9ec:	0a000005 	beq	42fa08 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x3dc>
  42f9f0:	edd07a00 	flds	s15, [r0]
  42f9f4:	edc27a00 	fsts	s15, [r2]
  42f9f8:	edd07a01 	flds	s15, [r0, #4]
  42f9fc:	edc27a01 	fsts	s15, [r2, #4]
  42fa00:	edd07a02 	flds	s15, [r0, #8]
  42fa04:	edc27a02 	fsts	s15, [r2, #8]
  42fa08:	e280000c 	add	r0, r0, #12	; 0xc
  42fa0c:	e282200c 	add	r2, r2, #12	; 0xc
  42fa10:	e1550000 	cmp	r5, r0
  42fa14:	1afffff3 	bne	42f9e8 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x3bc>
  42fa18:	e0811081 	add	r1, r1, r1, lsl #1
  42fa1c:	e5943050 	ldr	r3, [r4, #80]
  42fa20:	e1a00007 	mov	r0, r7
  42fa24:	e1a02006 	mov	r2, r6
  42fa28:	e0833101 	add	r3, r3, r1, lsl #2
  42fa2c:	e1a01007 	mov	r1, r7
  42fa30:	e5843050 	str	r3, [r4, #80]
  42fa34:	eb009062 	bl	453bc4 <_ZSt4copyIN9__gnu_cxx17__normal_iteratorIPN6glitch4core8vector3dIfEESt6vectorIS5_13GameAllocatorIS5_EEEESB_ET0_T_SD_SC_>
  42fa38:	e1a00004 	mov	r0, r4
  42fa3c:	e2841008 	add	r1, r4, #8	; 0x8
  42fa40:	e1a0200a 	mov	r2, sl
  42fa44:	ebfff1a8 	bl	42c0ec <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE>
  42fa48:	e1a00004 	mov	r0, r4
  42fa4c:	e1a0100a 	mov	r1, sl
  42fa50:	eaffffa8 	b	42f8f8 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x2cc>
  42fa54:	e284a04c 	add	sl, r4, #76	; 0x4c
  42fa58:	eaffffc6 	b	42f978 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x34c>
  42fa5c:	e2801008 	add	r1, r0, #8	; 0x8
  42fa60:	ebfffedc 	bl	42f5d8 <_ZN3GPS15_computeNewPathERKN6glitch4core8vector3dIfEE>
  42fa64:	eaffffae 	b	42f924 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x2f8>
  42fa68:	00000000 	.word	0x00000000
  42fa6c:	7f7fffff 	.word	0x7f7fffff
  42fa70:	447a0000 	.word	0x447a0000
  42fa74:	3f333333 	.word	0x3f333333
  42fa78:	3e99999a 	.word	0x3e99999a
  42fa7c:	497423f0 	.word	0x497423f0
  42fa80:	00906b6c 	.word	0x00906b6c
  42fa84:	e51f200c 	ldr	r2, [pc, #-12]	; 42fa80 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x454>
  42fa88:	e1a0000a 	mov	r0, sl
  42fa8c:	e08f2002 	add	r2, pc, r2
  42fa90:	ebff7212 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42fa94:	e2509000 	subs	r9, r0, #0	; 0x0
  42fa98:	01a08009 	moveq	r8, r9
  42fa9c:	1a00005a 	bne	42fc0c <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x5e0>
  42faa0:	e594104c 	ldr	r1, [r4, #76]
  42faa4:	e1560001 	cmp	r6, r1
  42faa8:	01a00008 	moveq	r0, r8
  42faac:	0a000019 	beq	42fb18 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x4ec>
  42fab0:	e1a02001 	mov	r2, r1
  42fab4:	e1a03008 	mov	r3, r8
  42fab8:	e3530000 	cmp	r3, #0	; 0x0
  42fabc:	0a000005 	beq	42fad8 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x4ac>
  42fac0:	edd27a00 	flds	s15, [r2]
  42fac4:	edc37a00 	fsts	s15, [r3]
  42fac8:	edd27a01 	flds	s15, [r2, #4]
  42facc:	edc37a01 	fsts	s15, [r3, #4]
  42fad0:	edd27a02 	flds	s15, [r2, #8]
  42fad4:	edc37a02 	fsts	s15, [r3, #8]
  42fad8:	e282200c 	add	r2, r2, #12	; 0xc
  42fadc:	e283300c 	add	r3, r3, #12	; 0xc
  42fae0:	e1560002 	cmp	r6, r2
  42fae4:	1afffff3 	bne	42fab8 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x48c>
  42fae8:	e281200c 	add	r2, r1, #12	; 0xc
  42faec:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42faf0:	e0622006 	rsb	r2, r2, r6
  42faf4:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  42faf8:	e1a02122 	lsr	r2, r2, #2
  42fafc:	e0030293 	mul	r3, r3, r2
  42fb00:	e3c30103 	bic	r0, r3, #-1073741824	; 0xc0000000
  42fb04:	e2800001 	add	r0, r0, #1	; 0x1
  42fb08:	e0800080 	add	r0, r0, r0, lsl #1
  42fb0c:	e1a00100 	lsl	r0, r0, #2
  42fb10:	e0816000 	add	r6, r1, r0
  42fb14:	e0880000 	add	r0, r8, r0
  42fb18:	e1a02007 	mov	r2, r7
  42fb1c:	e1a03000 	mov	r3, r0
  42fb20:	e3530000 	cmp	r3, #0	; 0x0
  42fb24:	0a000005 	beq	42fb40 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x514>
  42fb28:	edd27a00 	flds	s15, [r2]
  42fb2c:	edc37a00 	fsts	s15, [r3]
  42fb30:	edd27a01 	flds	s15, [r2, #4]
  42fb34:	edc37a01 	fsts	s15, [r3, #4]
  42fb38:	edd27a02 	flds	s15, [r2, #8]
  42fb3c:	edc37a02 	fsts	s15, [r3, #8]
  42fb40:	e282200c 	add	r2, r2, #12	; 0xc
  42fb44:	e283300c 	add	r3, r3, #12	; 0xc
  42fb48:	e1550002 	cmp	r5, r2
  42fb4c:	1afffff3 	bne	42fb20 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x4f4>
  42fb50:	e287200c 	add	r2, r7, #12	; 0xc
  42fb54:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42fb58:	e0622005 	rsb	r2, r2, r5
  42fb5c:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  42fb60:	e5941050 	ldr	r1, [r4, #80]
  42fb64:	e1a02122 	lsr	r2, r2, #2
  42fb68:	e1510006 	cmp	r1, r6
  42fb6c:	e0030293 	mul	r3, r3, r2
  42fb70:	e3c35103 	bic	r5, r3, #-1073741824	; 0xc0000000
  42fb74:	e2855001 	add	r5, r5, #1	; 0x1
  42fb78:	e0855085 	add	r5, r5, r5, lsl #1
  42fb7c:	e0805105 	add	r5, r0, r5, lsl #2
  42fb80:	0a000017 	beq	42fbe4 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x5b8>
  42fb84:	e1a02006 	mov	r2, r6
  42fb88:	e1a03005 	mov	r3, r5
  42fb8c:	e3530000 	cmp	r3, #0	; 0x0
  42fb90:	0a000005 	beq	42fbac <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x580>
  42fb94:	edd27a00 	flds	s15, [r2]
  42fb98:	edc37a00 	fsts	s15, [r3]
  42fb9c:	edd27a01 	flds	s15, [r2, #4]
  42fba0:	edc37a01 	fsts	s15, [r3, #4]
  42fba4:	edd27a02 	flds	s15, [r2, #8]
  42fba8:	edc37a02 	fsts	s15, [r3, #8]
  42fbac:	e282200c 	add	r2, r2, #12	; 0xc
  42fbb0:	e283300c 	add	r3, r3, #12	; 0xc
  42fbb4:	e1510002 	cmp	r1, r2
  42fbb8:	1afffff3 	bne	42fb8c <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x560>
  42fbbc:	e286200c 	add	r2, r6, #12	; 0xc
  42fbc0:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42fbc4:	e0622001 	rsb	r2, r2, r1
  42fbc8:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  42fbcc:	e1a02122 	lsr	r2, r2, #2
  42fbd0:	e0030293 	mul	r3, r3, r2
  42fbd4:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42fbd8:	e2833001 	add	r3, r3, #1	; 0x1
  42fbdc:	e0833083 	add	r3, r3, r3, lsl #1
  42fbe0:	e0855103 	add	r5, r5, r3, lsl #2
  42fbe4:	e594004c 	ldr	r0, [r4, #76]
  42fbe8:	e3500000 	cmp	r0, #0	; 0x0
  42fbec:	0a000001 	beq	42fbf8 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x5cc>
  42fbf0:	e3a01000 	mov	r1, #0	; 0x0
  42fbf4:	ebfd71e1 	bl	38c380 <_Z10CustomFreePvi>
  42fbf8:	e0889009 	add	r9, r8, r9
  42fbfc:	e5845050 	str	r5, [r4, #80]
  42fc00:	e5849054 	str	r9, [r4, #84]
  42fc04:	e584804c 	str	r8, [r4, #76]
  42fc08:	eaffff8a 	b	42fa38 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x40c>
  42fc0c:	e0899089 	add	r9, r9, r9, lsl #1
  42fc10:	e1a09109 	lsl	r9, r9, #2
  42fc14:	e1a00009 	mov	r0, r9
  42fc18:	ebfd71d2 	bl	38c368 <_Z11CustomAllocj>
  42fc1c:	e1a08000 	mov	r8, r0
  42fc20:	eaffff9e 	b	42faa0 <_ZN3GPS13_attachToPathERKN6glitch4core8vector3dIfEE+0x474>

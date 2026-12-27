/* _ZN10GPSManager7drawGPSEv
 * GPSManager::drawGPS()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35874
 * Address: 0x004315c8  Size: 0x380
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35874
 * Status: analysis listing
 */

004315c8 <_ZN10GPSManager7drawGPSEv>:
  4315c8:	e59f3354 	ldr	r3, [pc, #852]	; 431924 <_ZN10GPSManager7drawGPSEv+0x35c>
  4315cc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4315d0:	ed2d8b02 	vstmdb	sp!, {d8}
  4315d4:	e79f3003 	ldr	r3, [pc, r3]
  4315d8:	e24dd060 	sub	sp, sp, #96	; 0x60
  4315dc:	e1a04000 	mov	r4, r0
  4315e0:	e5933000 	ldr	r3, [r3]
  4315e4:	e1a00003 	mov	r0, r3
  4315e8:	e5933000 	ldr	r3, [r3]
  4315ec:	e1a0e00f 	mov	lr, pc
  4315f0:	e593f140 	ldr	pc, [r3, #320]
  4315f4:	e3500000 	cmp	r0, #0	; 0x0
  4315f8:	0a00000d 	beq	431634 <_ZN10GPSManager7drawGPSEv+0x6c>
  4315fc:	e5903050 	ldr	r3, [r0, #80]
  431600:	e59f1320 	ldr	r1, [pc, #800]	; 431928 <_ZN10GPSManager7drawGPSEv+0x360>
  431604:	e79f1001 	ldr	r1, [pc, r1]
  431608:	e1a02303 	lsl	r2, r3, #6
  43160c:	e5911010 	ldr	r1, [r1, #16]
  431610:	e0422183 	sub	r2, r2, r3, lsl #3
  431614:	e0812002 	add	r2, r1, r2
  431618:	e5922010 	ldr	r2, [r2, #16]
  43161c:	e3520004 	cmp	r2, #4	; 0x4
  431620:	0a000006 	beq	431640 <_ZN10GPSManager7drawGPSEv+0x78>
  431624:	e3520005 	cmp	r2, #5	; 0x5
  431628:	0a000004 	beq	431640 <_ZN10GPSManager7drawGPSEv+0x78>
  43162c:	e3530005 	cmp	r3, #5	; 0x5
  431630:	0a000002 	beq	431640 <_ZN10GPSManager7drawGPSEv+0x78>
  431634:	e28dd060 	add	sp, sp, #96	; 0x60
  431638:	ecbd8b02 	vldmia	sp!, {d8}
  43163c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  431640:	e5940000 	ldr	r0, [r4]
  431644:	ebfffbfb 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  431648:	e3500000 	cmp	r0, #0	; 0x0
  43164c:	0a000095 	beq	4318a8 <_ZN10GPSManager7drawGPSEv+0x2e0>
  431650:	e59f32d4 	ldr	r3, [pc, #724]	; 43192c <_ZN10GPSManager7drawGPSEv+0x364>
  431654:	e28d6004 	add	r6, sp, #4	; 0x4
  431658:	e3a02041 	mov	r2, #65	; 0x41
  43165c:	e1a00006 	mov	r0, r6
  431660:	e79f1003 	ldr	r1, [pc, r3]
  431664:	e3a05000 	mov	r5, #0	; 0x0
  431668:	e5cd5044 	strb	r5, [sp, #68]
  43166c:	ebfcfe50 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  431670:	e5947028 	ldr	r7, [r4, #40]
  431674:	e1a00007 	mov	r0, r7
  431678:	ebfcfe05 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  43167c:	ee080a10 	fmsr	s16, r0
  431680:	e1a00007 	mov	r0, r7
  431684:	ebfcfeef 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  431688:	ed944a05 	flds	s8, [r4, #20]
  43168c:	eef04a44 	fcpys	s9, s8
  431690:	ed945a04 	flds	s10, [r4, #16]
  431694:	edd46a08 	flds	s13, [r4, #32]
  431698:	ed947a09 	flds	s14, [r4, #36]
  43169c:	ed946a06 	flds	s12, [r4, #24]
  4316a0:	edd45a07 	flds	s11, [r4, #28]
  4316a4:	e5cd5044 	strb	r5, [sp, #68]
  4316a8:	e2847040 	add	r7, r4, #64	; 0x40
  4316ac:	ee070a90 	fmsr	s15, r0
  4316b0:	ee474ac5 	fnmacs	s9, s15, s10
  4316b4:	ee055a48 	fnmacs	s10, s10, s16
  4316b8:	ee444a48 	fnmacs	s9, s8, s16
  4316bc:	ee075a84 	fmacs	s10, s15, s8
  4316c0:	ee445a87 	fmacs	s11, s9, s14
  4316c4:	ee056a26 	fmacs	s12, s10, s13
  4316c8:	edcd5a0e 	fsts	s11, [sp, #56]
  4316cc:	ed8d6a0d 	fsts	s12, [sp, #52]
  4316d0:	ee665a88 	fmuls	s11, s13, s16
  4316d4:	ee276a27 	fmuls	s12, s14, s15
  4316d8:	edcd5a01 	fsts	s11, [sp, #4]
  4316dc:	ee676ae6 	fnmuls	s13, s15, s13
  4316e0:	ed8d6a02 	fsts	s12, [sp, #8]
  4316e4:	ee677a08 	fmuls	s15, s14, s16
  4316e8:	edcd6a05 	fsts	s13, [sp, #20]
  4316ec:	edcd7a06 	fsts	s15, [sp, #24]
  4316f0:	ebfd7fb4 	bl	3915c8 <_Z14GetVideoDriverv>
  4316f4:	e1a05000 	mov	r5, r0
  4316f8:	e5940040 	ldr	r0, [r4, #64]
  4316fc:	e3500000 	cmp	r0, #0	; 0x0
  431700:	03a020ff 	moveq	r2, #255	; 0xff
  431704:	0a000001 	beq	431710 <_ZN10GPSManager7drawGPSEv+0x148>
  431708:	eb0c68c9 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  43170c:	e1a02000 	mov	r2, r0
  431710:	e1a00005 	mov	r0, r5
  431714:	e1a01007 	mov	r1, r7
  431718:	e3a03000 	mov	r3, #0	; 0x0
  43171c:	eb0d1a33 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  431720:	e1a02006 	mov	r2, r6
  431724:	e5953000 	ldr	r3, [r5]
  431728:	e1a00005 	mov	r0, r5
  43172c:	e3a01000 	mov	r1, #0	; 0x0
  431730:	e1a0e00f 	mov	lr, pc
  431734:	e593f04c 	ldr	pc, [r3, #76]
  431738:	e5d4202c 	ldrb	r2, [r4, #44]
  43173c:	e3a03000 	mov	r3, #0	; 0x0
  431740:	e58d3054 	str	r3, [sp, #84]
  431744:	e1520003 	cmp	r2, r3
  431748:	e58d3048 	str	r3, [sp, #72]
  43174c:	e58d304c 	str	r3, [sp, #76]
  431750:	e58d3050 	str	r3, [sp, #80]
  431754:	0a000041 	beq	431860 <_ZN10GPSManager7drawGPSEv+0x298>
  431758:	e5940040 	ldr	r0, [r4, #64]
  43175c:	e1500003 	cmp	r0, r3
  431760:	e58d005c 	str	r0, [sp, #92]
  431764:	0a000001 	beq	431770 <_ZN10GPSManager7drawGPSEv+0x1a8>
  431768:	e3a01001 	mov	r1, #1	; 0x1
  43176c:	ebfd5533 	bl	386c40 <__aeabi_uwrite8+0x610>
  431770:	e28d505c 	add	r5, sp, #92	; 0x5c
  431774:	e1a00005 	mov	r0, r5
  431778:	eb008424 	bl	452810 <_ZNK5boost13intrusive_ptrIKN6glitch5video9CMaterialEEptEv>
  43177c:	eb0c68ac 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  431780:	e1a00005 	mov	r0, r5
  431784:	eb008421 	bl	452810 <_ZNK5boost13intrusive_ptrIKN6glitch5video9CMaterialEEptEv>
  431788:	e5903004 	ldr	r3, [r0, #4]
  43178c:	e1a05000 	mov	r5, r0
  431790:	e3530000 	cmp	r3, #0	; 0x0
  431794:	0a000058 	beq	4318fc <_ZN10GPSManager7drawGPSEv+0x334>
  431798:	e5933004 	ldr	r3, [r3, #4]
  43179c:	e1a00003 	mov	r0, r3
  4317a0:	e5933000 	ldr	r3, [r3]
  4317a4:	e1a0e00f 	mov	lr, pc
  4317a8:	e593f174 	ldr	pc, [r3, #372]
  4317ac:	e59d305c 	ldr	r3, [sp, #92]
  4317b0:	e3530000 	cmp	r3, #0	; 0x0
  4317b4:	e5902000 	ldr	r2, [r0]
  4317b8:	e58d2048 	str	r2, [sp, #72]
  4317bc:	e5902004 	ldr	r2, [r0, #4]
  4317c0:	e58d204c 	str	r2, [sp, #76]
  4317c4:	e5902008 	ldr	r2, [r0, #8]
  4317c8:	e58d2050 	str	r2, [sp, #80]
  4317cc:	e590200c 	ldr	r2, [r0, #12]
  4317d0:	e58d2054 	str	r2, [sp, #84]
  4317d4:	0a000001 	beq	4317e0 <_ZN10GPSManager7drawGPSEv+0x218>
  4317d8:	e1a00003 	mov	r0, r3
  4317dc:	ebffb550 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  4317e0:	e1a00007 	mov	r0, r7
  4317e4:	e2841030 	add	r1, r4, #48	; 0x30
  4317e8:	ebffb5a3 	bl	41ee7c <_ZN6glitch5video10setScissorERKN5boost13intrusive_ptrINS0_9CMaterialEEERKNS_4core4rectIiEE>
  4317ec:	e5940040 	ldr	r0, [r4, #64]
  4317f0:	e3500000 	cmp	r0, #0	; 0x0
  4317f4:	e58d0058 	str	r0, [sp, #88]
  4317f8:	0a000001 	beq	431804 <_ZN10GPSManager7drawGPSEv+0x23c>
  4317fc:	e3a01001 	mov	r1, #1	; 0x1
  431800:	ebfd550e 	bl	386c40 <__aeabi_uwrite8+0x610>
  431804:	e28d5058 	add	r5, sp, #88	; 0x58
  431808:	e1a00005 	mov	r0, r5
  43180c:	eb0083ff 	bl	452810 <_ZNK5boost13intrusive_ptrIKN6glitch5video9CMaterialEEptEv>
  431810:	eb0c6887 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  431814:	e1a00005 	mov	r0, r5
  431818:	eb0083fc 	bl	452810 <_ZNK5boost13intrusive_ptrIKN6glitch5video9CMaterialEEptEv>
  43181c:	e5903004 	ldr	r3, [r0, #4]
  431820:	e1a05000 	mov	r5, r0
  431824:	e3530000 	cmp	r3, #0	; 0x0
  431828:	0a000029 	beq	4318d4 <_ZN10GPSManager7drawGPSEv+0x30c>
  43182c:	e5933004 	ldr	r3, [r3, #4]
  431830:	e1a00003 	mov	r0, r3
  431834:	e5933000 	ldr	r3, [r3]
  431838:	e1a0e00f 	mov	lr, pc
  43183c:	e593f16c 	ldr	pc, [r3, #364]
  431840:	e1a08000 	mov	r8, r0
  431844:	e59d0058 	ldr	r0, [sp, #88]
  431848:	e3500000 	cmp	r0, #0	; 0x0
  43184c:	0a000000 	beq	431854 <_ZN10GPSManager7drawGPSEv+0x28c>
  431850:	ebffb533 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  431854:	e1a00007 	mov	r0, r7
  431858:	e3a01001 	mov	r1, #1	; 0x1
  43185c:	ebffb546 	bl	41ed7c <_ZN6glitch5video16setScissorEnableERKN5boost13intrusive_ptrINS0_9CMaterialEEEb>
  431860:	e5940004 	ldr	r0, [r4, #4]
  431864:	ebfffb73 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  431868:	e3500000 	cmp	r0, #0	; 0x0
  43186c:	1a000012 	bne	4318bc <_ZN10GPSManager7drawGPSEv+0x2f4>
  431870:	e5940000 	ldr	r0, [r4]
  431874:	ebfffb6f 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  431878:	e3500000 	cmp	r0, #0	; 0x0
  43187c:	1a000011 	bne	4318c8 <_ZN10GPSManager7drawGPSEv+0x300>
  431880:	e5d4302c 	ldrb	r3, [r4, #44]
  431884:	e3530000 	cmp	r3, #0	; 0x0
  431888:	0affff69 	beq	431634 <_ZN10GPSManager7drawGPSEv+0x6c>
  43188c:	e1a01008 	mov	r1, r8
  431890:	e1a00007 	mov	r0, r7
  431894:	ebffb538 	bl	41ed7c <_ZN6glitch5video16setScissorEnableERKN5boost13intrusive_ptrINS0_9CMaterialEEEb>
  431898:	e1a00007 	mov	r0, r7
  43189c:	e28d1048 	add	r1, sp, #72	; 0x48
  4318a0:	ebffb575 	bl	41ee7c <_ZN6glitch5video10setScissorERKN5boost13intrusive_ptrINS0_9CMaterialEEERKNS_4core4rectIiEE>
  4318a4:	eaffff62 	b	431634 <_ZN10GPSManager7drawGPSEv+0x6c>
  4318a8:	e5940004 	ldr	r0, [r4, #4]
  4318ac:	ebfffb61 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  4318b0:	e3500000 	cmp	r0, #0	; 0x0
  4318b4:	0affff5e 	beq	431634 <_ZN10GPSManager7drawGPSEv+0x6c>
  4318b8:	eaffff64 	b	431650 <_ZN10GPSManager7drawGPSEv+0x88>
  4318bc:	e5940004 	ldr	r0, [r4, #4]
  4318c0:	ebfffa0e 	bl	430100 <_ZN3GPS7drawGPSEv>
  4318c4:	eaffffe9 	b	431870 <_ZN10GPSManager7drawGPSEv+0x2a8>
  4318c8:	e5940000 	ldr	r0, [r4]
  4318cc:	ebfffa0b 	bl	430100 <_ZN3GPS7drawGPSEv>
  4318d0:	eaffffea 	b	431880 <_ZN10GPSManager7drawGPSEv+0x2b8>
  4318d4:	e59f0054 	ldr	r0, [pc, #84]	; 431930 <_ZN10GPSManager7drawGPSEv+0x368>
  4318d8:	e3a010a6 	mov	r1, #166	; 0xa6
  4318dc:	e59f2050 	ldr	r2, [pc, #80]	; 431934 <_ZN10GPSManager7drawGPSEv+0x36c>
  4318e0:	e59f3050 	ldr	r3, [pc, #80]	; 431938 <_ZN10GPSManager7drawGPSEv+0x370>
  4318e4:	e08f0000 	add	r0, pc, r0
  4318e8:	e08f2002 	add	r2, pc, r2
  4318ec:	e08f3003 	add	r3, pc, r3
  4318f0:	ebfcfea2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4318f4:	e5953004 	ldr	r3, [r5, #4]
  4318f8:	eaffffcb 	b	43182c <_ZN10GPSManager7drawGPSEv+0x264>
  4318fc:	e59f0038 	ldr	r0, [pc, #56]	; 43193c <_ZN10GPSManager7drawGPSEv+0x374>
  431900:	e3a010a6 	mov	r1, #166	; 0xa6
  431904:	e59f2034 	ldr	r2, [pc, #52]	; 431940 <_ZN10GPSManager7drawGPSEv+0x378>
  431908:	e59f3034 	ldr	r3, [pc, #52]	; 431944 <_ZN10GPSManager7drawGPSEv+0x37c>
  43190c:	e08f0000 	add	r0, pc, r0
  431910:	e08f2002 	add	r2, pc, r2
  431914:	e08f3003 	add	r3, pc, r3
  431918:	ebfcfe98 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  43191c:	e5953004 	ldr	r3, [r5, #4]
  431920:	eaffff9c 	b	431798 <_ZN10GPSManager7drawGPSEv+0x1d0>
  431924:	00a57618 	.word	0x00a57618
  431928:	00a574a0 	.word	0x00a574a0
  43192c:	00a5662c 	.word	0x00a5662c
  431930:	008f84b0 	.word	0x008f84b0
  431934:	00905754 	.word	0x00905754
  431938:	008f84e4 	.word	0x008f84e4
  43193c:	008f8488 	.word	0x008f8488
  431940:	0090572c 	.word	0x0090572c
  431944:	008f84bc 	.word	0x008f84bc

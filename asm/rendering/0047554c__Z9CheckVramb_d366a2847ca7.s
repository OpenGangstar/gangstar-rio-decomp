/* _Z9CheckVramb
 * CheckVram(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21305
 * Address: 0x0047554c  Size: 0x940
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CheckVram
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21305
 * Status: analysis listing
 */

0047554c <_Z9CheckVramb>:
  47554c:	e59f1884 	ldr	r1, [pc, #2180]	; 475dd8 <_Z9CheckVramb+0x88c>
  475550:	e59f2884 	ldr	r2, [pc, #2180]	; 475ddc <_Z9CheckVramb+0x890>
  475554:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  475558:	ed2d8b02 	vstmdb	sp!, {d8}
  47555c:	e08f1001 	add	r1, pc, r1
  475560:	e24ddf6d 	sub	sp, sp, #436	; 0x1b4
  475564:	e59fc874 	ldr	ip, [pc, #2164]	; 475de0 <_Z9CheckVramb+0x894>
  475568:	e28d30ac 	add	r3, sp, #172	; 0xac
  47556c:	e59f5870 	ldr	r5, [pc, #2160]	; 475de4 <_Z9CheckVramb+0x898>
  475570:	e58d3024 	str	r3, [sp, #36]
  475574:	e7913002 	ldr	r3, [r1, r2]
  475578:	e58d102c 	str	r1, [sp, #44]
  47557c:	e58d2044 	str	r2, [sp, #68]
  475580:	e5933000 	ldr	r3, [r3]
  475584:	e58dc040 	str	ip, [sp, #64]
  475588:	e58d0048 	str	r0, [sp, #72]
  47558c:	e58d31ac 	str	r3, [sp, #428]
  475590:	e58d5038 	str	r5, [sp, #56]
  475594:	ebfc7003 	bl	3915a8 <_Z9GetDevicev>
  475598:	e59f2848 	ldr	r2, [pc, #2120]	; 475de8 <_Z9CheckVramb+0x89c>
  47559c:	e3a03000 	mov	r3, #0	; 0x0
  4755a0:	e1a09003 	mov	r9, r3
  4755a4:	e08f2002 	add	r2, pc, r2
  4755a8:	e58d2030 	str	r2, [sp, #48]
  4755ac:	e59f2838 	ldr	r2, [pc, #2104]	; 475dec <_Z9CheckVramb+0x8a0>
  4755b0:	e08f2002 	add	r2, pc, r2
  4755b4:	e58d2034 	str	r2, [sp, #52]
  4755b8:	e5902008 	ldr	r2, [r0, #8]
  4755bc:	e59220c8 	ldr	r2, [r2, #200]
  4755c0:	e58d30a0 	str	r3, [sp, #160]
  4755c4:	e58d30a4 	str	r3, [sp, #164]
  4755c8:	e2821004 	add	r1, r2, #4	; 0x4
  4755cc:	e58d201c 	str	r2, [sp, #28]
  4755d0:	e28220d0 	add	r2, r2, #208	; 0xd0
  4755d4:	e58d30a8 	str	r3, [sp, #168]
  4755d8:	e1a0c001 	mov	ip, r1
  4755dc:	e59d301c 	ldr	r3, [sp, #28]
  4755e0:	e58d1028 	str	r1, [sp, #40]
  4755e4:	e58d2020 	str	r2, [sp, #32]
  4755e8:	e593b00c 	ldr	fp, [r3, #12]
  4755ec:	e15b000c 	cmp	fp, ip
  4755f0:	0a00009f 	beq	475874 <_Z9CheckVramb+0x328>
  4755f4:	e59d0020 	ldr	r0, [sp, #32]
  4755f8:	e1db42b0 	ldrh	r4, [fp, #32]
  4755fc:	eb121710 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  475600:	e59d501c 	ldr	r5, [sp, #28]
  475604:	e5953018 	ldr	r3, [r5, #24]
  475608:	e595201c 	ldr	r2, [r5, #28]
  47560c:	e0632002 	rsb	r2, r3, r2
  475610:	e15401c2 	cmp	r4, r2, asr #3
  475614:	30834184 	addcc	r4, r3, r4, lsl #3
  475618:	259d102c 	ldrcs	r1, [sp, #44]
  47561c:	259dc038 	ldrcs	ip, [sp, #56]
  475620:	2791400c 	ldrcs	r4, [r1, ip]
  475624:	e5944000 	ldr	r4, [r4]
  475628:	e3540000 	cmp	r4, #0	; 0x0
  47562c:	0a000206 	beq	475e4c <_Z9CheckVramb+0x900>
  475630:	e2845004 	add	r5, r4, #4	; 0x4
  475634:	e3a01001 	mov	r1, #1	; 0x1
  475638:	e1a00005 	mov	r0, r5
  47563c:	ebfc457f 	bl	386c40 <__aeabi_uwrite8+0x610>
  475640:	e59d0020 	ldr	r0, [sp, #32]
  475644:	eb121706 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  475648:	e1a00005 	mov	r0, r5
  47564c:	e3a01001 	mov	r1, #1	; 0x1
  475650:	ebfc4588 	bl	386c78 <__aeabi_uwrite8+0x648>
  475654:	e3500000 	cmp	r0, #0	; 0x0
  475658:	1a0001ce 	bne	475d98 <_Z9CheckVramb+0x84c>
  47565c:	e5943000 	ldr	r3, [r4]
  475660:	e1a00004 	mov	r0, r4
  475664:	e1a0e00f 	mov	lr, pc
  475668:	e593f004 	ldr	pc, [r3, #4]
  47566c:	e5943008 	ldr	r3, [r4, #8]
  475670:	e3530000 	cmp	r3, #0	; 0x0
  475674:	e58d3018 	str	r3, [sp, #24]
  475678:	0a000077 	beq	47585c <_Z9CheckVramb+0x310>
  47567c:	e1a02003 	mov	r2, r3
  475680:	e594304c 	ldr	r3, [r4, #76]
  475684:	e59d1030 	ldr	r1, [sp, #48]
  475688:	e3530000 	cmp	r3, #0	; 0x0
  47568c:	e59d0024 	ldr	r0, [sp, #36]
  475690:	11a04003 	movne	r4, r3
  475694:	e5946030 	ldr	r6, [r4, #48]
  475698:	e5948018 	ldr	r8, [r4, #24]
  47569c:	e594a01c 	ldr	sl, [r4, #28]
  4756a0:	e7e562d6 	ubfx	r6, r6, #5, #6
  4756a4:	e5d4703b 	ldrb	r7, [r4, #59]
  4756a8:	ebfbeed7 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4756ac:	e59d0024 	ldr	r0, [sp, #36]
  4756b0:	e59d1034 	ldr	r1, [sp, #52]
  4756b4:	ebfbed5a 	bl	370c24 <_ZN3glf11GlobalsBaseD1Ev-0x924>
  4756b8:	e2504000 	subs	r4, r0, #0	; 0x0
  4756bc:	0a0001d3 	beq	475e10 <_Z9CheckVramb+0x8c4>
  4756c0:	e1a03004 	mov	r3, r4
  4756c4:	e3a01034 	mov	r1, #52	; 0x34
  4756c8:	e3a02001 	mov	r2, #1	; 0x1
  4756cc:	e28d0054 	add	r0, sp, #84	; 0x54
  4756d0:	ebfbeccf 	bl	370a14 <_ZN3glf11GlobalsBaseD1Ev-0xb34>
  4756d4:	e3a02002 	mov	r2, #2	; 0x2
  4756d8:	e3a01000 	mov	r1, #0	; 0x0
  4756dc:	e1a00004 	mov	r0, r4
  4756e0:	ebfbed8e 	bl	370d20 <_ZN3glf11GlobalsBaseD1Ev-0x828>
  4756e4:	e1a00004 	mov	r0, r4
  4756e8:	ebfbeb97 	bl	37054c <_ZN3glf11GlobalsBaseD1Ev-0xffc>
  4756ec:	e1a00004 	mov	r0, r4
  4756f0:	ebfbeed7 	bl	371254 <_ZN3glf11GlobalsBaseD1Ev-0x2f4>
  4756f4:	e59d2064 	ldr	r2, [sp, #100]
  4756f8:	e6ef3072 	uxtb	r3, r2
  4756fc:	e2433001 	sub	r3, r3, #1	; 0x1
  475700:	e3530035 	cmp	r3, #53	; 0x35
  475704:	908ff103 	addls	pc, pc, r3, lsl #2
  475708:	ea000198 	b	475d70 <_Z9CheckVramb+0x824>
  47570c:	ea000195 	b	475d68 <_Z9CheckVramb+0x81c>
  475710:	ea000196 	b	475d70 <_Z9CheckVramb+0x824>
  475714:	ea000195 	b	475d70 <_Z9CheckVramb+0x824>
  475718:	ea000194 	b	475d70 <_Z9CheckVramb+0x824>
  47571c:	ea000193 	b	475d70 <_Z9CheckVramb+0x824>
  475720:	ea000192 	b	475d70 <_Z9CheckVramb+0x824>
  475724:	ea000191 	b	475d70 <_Z9CheckVramb+0x824>
  475728:	ea000190 	b	475d70 <_Z9CheckVramb+0x824>
  47572c:	ea00018f 	b	475d70 <_Z9CheckVramb+0x824>
  475730:	ea00018e 	b	475d70 <_Z9CheckVramb+0x824>
  475734:	ea00018d 	b	475d70 <_Z9CheckVramb+0x824>
  475738:	ea00018c 	b	475d70 <_Z9CheckVramb+0x824>
  47573c:	ea00018b 	b	475d70 <_Z9CheckVramb+0x824>
  475740:	ea00018a 	b	475d70 <_Z9CheckVramb+0x824>
  475744:	ea000189 	b	475d70 <_Z9CheckVramb+0x824>
  475748:	ea000184 	b	475d60 <_Z9CheckVramb+0x814>
  47574c:	ea00018f 	b	475d90 <_Z9CheckVramb+0x844>
  475750:	ea00018c 	b	475d88 <_Z9CheckVramb+0x83c>
  475754:	ea000189 	b	475d80 <_Z9CheckVramb+0x834>
  475758:	ea000184 	b	475d70 <_Z9CheckVramb+0x824>
  47575c:	ea000185 	b	475d78 <_Z9CheckVramb+0x82c>
  475760:	ea00017c 	b	475d58 <_Z9CheckVramb+0x80c>
  475764:	ea000179 	b	475d50 <_Z9CheckVramb+0x804>
  475768:	ea000174 	b	475d40 <_Z9CheckVramb+0x7f4>
  47576c:	ea00016f 	b	475d30 <_Z9CheckVramb+0x7e4>
  475770:	ea00017e 	b	475d70 <_Z9CheckVramb+0x824>
  475774:	ea00017d 	b	475d70 <_Z9CheckVramb+0x824>
  475778:	ea00017c 	b	475d70 <_Z9CheckVramb+0x824>
  47577c:	ea00017b 	b	475d70 <_Z9CheckVramb+0x824>
  475780:	ea00017a 	b	475d70 <_Z9CheckVramb+0x824>
  475784:	ea000179 	b	475d70 <_Z9CheckVramb+0x824>
  475788:	ea000164 	b	475d20 <_Z9CheckVramb+0x7d4>
  47578c:	ea000161 	b	475d18 <_Z9CheckVramb+0x7cc>
  475790:	ea000160 	b	475d18 <_Z9CheckVramb+0x7cc>
  475794:	ea000109 	b	475bc0 <_Z9CheckVramb+0x674>
  475798:	ea000108 	b	475bc0 <_Z9CheckVramb+0x674>
  47579c:	ea000173 	b	475d70 <_Z9CheckVramb+0x824>
  4757a0:	ea000172 	b	475d70 <_Z9CheckVramb+0x824>
  4757a4:	ea000171 	b	475d70 <_Z9CheckVramb+0x824>
  4757a8:	ea000170 	b	475d70 <_Z9CheckVramb+0x824>
  4757ac:	ea00016f 	b	475d70 <_Z9CheckVramb+0x824>
  4757b0:	ea00016e 	b	475d70 <_Z9CheckVramb+0x824>
  4757b4:	ea00016d 	b	475d70 <_Z9CheckVramb+0x824>
  4757b8:	ea00016c 	b	475d70 <_Z9CheckVramb+0x824>
  4757bc:	ea00016b 	b	475d70 <_Z9CheckVramb+0x824>
  4757c0:	ea00016a 	b	475d70 <_Z9CheckVramb+0x824>
  4757c4:	ea000169 	b	475d70 <_Z9CheckVramb+0x824>
  4757c8:	ea000168 	b	475d70 <_Z9CheckVramb+0x824>
  4757cc:	ea000167 	b	475d70 <_Z9CheckVramb+0x824>
  4757d0:	ea000166 	b	475d70 <_Z9CheckVramb+0x824>
  4757d4:	ea000165 	b	475d70 <_Z9CheckVramb+0x824>
  4757d8:	ea000164 	b	475d70 <_Z9CheckVramb+0x824>
  4757dc:	ea000163 	b	475d70 <_Z9CheckVramb+0x824>
  4757e0:	eaffffff 	b	4757e4 <_Z9CheckVramb+0x298>
  4757e4:	e3a0601d 	mov	r6, #29	; 0x1d
  4757e8:	e3570000 	cmp	r7, #0	; 0x0
  4757ec:	0a0000f6 	beq	475bcc <_Z9CheckVramb+0x680>
  4757f0:	e3a04000 	mov	r4, #0	; 0x0
  4757f4:	e1a05004 	mov	r5, r4
  4757f8:	e6ef3074 	uxtb	r3, r4
  4757fc:	e1a00006 	mov	r0, r6
  475800:	e1a01008 	mov	r1, r8
  475804:	e1a0200a 	mov	r2, sl
  475808:	e58d9000 	str	r9, [sp]
  47580c:	eb072d40 	bl	640d14 <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  475810:	e2844001 	add	r4, r4, #1	; 0x1
  475814:	e1570004 	cmp	r7, r4
  475818:	e0855000 	add	r5, r5, r0
  47581c:	cafffff5 	bgt	4757f8 <_Z9CheckVramb+0x2ac>
  475820:	e59d40a4 	ldr	r4, [sp, #164]
  475824:	e59d30a8 	ldr	r3, [sp, #168]
  475828:	e1540003 	cmp	r4, r3
  47582c:	0a0000f2 	beq	475bfc <_Z9CheckVramb+0x6b0>
  475830:	e3540000 	cmp	r4, #0	; 0x0
  475834:	0a000006 	beq	475854 <_Z9CheckVramb+0x308>
  475838:	e59dc018 	ldr	ip, [sp, #24]
  47583c:	e5845014 	str	r5, [r4, #20]
  475840:	e5847010 	str	r7, [r4, #16]
  475844:	e584c000 	str	ip, [r4]
  475848:	e584600c 	str	r6, [r4, #12]
  47584c:	e9840500 	stmib	r4, {r8, sl}
  475850:	e59d40a4 	ldr	r4, [sp, #164]
  475854:	e2844018 	add	r4, r4, #24	; 0x18
  475858:	e58d40a4 	str	r4, [sp, #164]
  47585c:	e1a0000b 	mov	r0, fp
  475860:	eb1f2697 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  475864:	e59dc028 	ldr	ip, [sp, #40]
  475868:	e1a0b000 	mov	fp, r0
  47586c:	e15b000c 	cmp	fp, ip
  475870:	1affff5f 	bne	4755f4 <_Z9CheckVramb+0xa8>
  475874:	e59d90a4 	ldr	r9, [sp, #164]
  475878:	e59d40a0 	ldr	r4, [sp, #160]
  47587c:	e1540009 	cmp	r4, r9
  475880:	01a00009 	moveq	r0, r9
  475884:	0a000043 	beq	475998 <_Z9CheckVramb+0x44c>
  475888:	e0645009 	rsb	r5, r4, r9
  47588c:	e1a00004 	mov	r0, r4
  475890:	e1a01009 	mov	r1, r9
  475894:	e1a031c5 	asr	r3, r5, #3
  475898:	e0832103 	add	r2, r3, r3, lsl #2
  47589c:	e0822202 	add	r2, r2, r2, lsl #4
  4758a0:	e0822402 	add	r2, r2, r2, lsl #8
  4758a4:	e0822802 	add	r2, r2, r2, lsl #16
  4758a8:	e0833082 	add	r3, r3, r2, lsl #1
  4758ac:	e16f2f13 	clz	r2, r3
  4758b0:	e262201f 	rsb	r2, r2, #31	; 0x1f
  4758b4:	e1a02082 	lsl	r2, r2, #1
  4758b8:	eb00ac7c 	bl	4a0ab0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3010>
  4758bc:	e3550f66 	cmp	r5, #408	; 0x198
  4758c0:	ba000164 	blt	475e58 <_Z9CheckVramb+0x90c>
  4758c4:	e2848d06 	add	r8, r4, #384	; 0x180
  4758c8:	e1a00004 	mov	r0, r4
  4758cc:	e1a01008 	mov	r1, r8
  4758d0:	eb00ae1a 	bl	4a1140 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x36a0>
  4758d4:	e1590008 	cmp	r9, r8
  4758d8:	0a00002c 	beq	475990 <_Z9CheckVramb+0x444>
  4758dc:	e28da088 	add	sl, sp, #136	; 0x88
  4758e0:	e58d9018 	str	r9, [sp, #24]
  4758e4:	e28db054 	add	fp, sp, #84	; 0x54
  4758e8:	e1a0900a 	mov	r9, sl
  4758ec:	e1a0c008 	mov	ip, r8
  4758f0:	e1a0500b 	mov	r5, fp
  4758f4:	e1a04008 	mov	r4, r8
  4758f8:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  4758fc:	e8aa000f 	stmia	sl!, {r0, r1, r2, r3}
  475900:	e89c0003 	ldm	ip, {r0, r1}
  475904:	e1a0300a 	mov	r3, sl
  475908:	e1a0c009 	mov	ip, r9
  47590c:	e1a0a009 	mov	sl, r9
  475910:	e8830003 	stm	r3, {r0, r1}
  475914:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  475918:	e8a5000f 	stmia	r5!, {r0, r1, r2, r3}
  47591c:	e89c0003 	ldm	ip, {r0, r1}
  475920:	e8850003 	stm	r5, {r0, r1}
  475924:	e59d7068 	ldr	r7, [sp, #104]
  475928:	e5183004 	ldr	r3, [r8, #-4]
  47592c:	e1530007 	cmp	r3, r7
  475930:	da00000d 	ble	47596c <_Z9CheckVramb+0x420>
  475934:	e248c018 	sub	ip, r8, #24	; 0x18
  475938:	ea000000 	b	475940 <_Z9CheckVramb+0x3f4>
  47593c:	e1a04006 	mov	r4, r6
  475940:	e1a0500c 	mov	r5, ip
  475944:	e1a0600c 	mov	r6, ip
  475948:	e24cc018 	sub	ip, ip, #24	; 0x18
  47594c:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  475950:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  475954:	e8950003 	ldm	r5, {r0, r1}
  475958:	e8840003 	stm	r4, {r0, r1}
  47595c:	e59c3014 	ldr	r3, [ip, #20]
  475960:	e1530007 	cmp	r3, r7
  475964:	cafffff4 	bgt	47593c <_Z9CheckVramb+0x3f0>
  475968:	e1a04006 	mov	r4, r6
  47596c:	e1a0c00b 	mov	ip, fp
  475970:	e59d5018 	ldr	r5, [sp, #24]
  475974:	e2888018 	add	r8, r8, #24	; 0x18
  475978:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  47597c:	e1550008 	cmp	r5, r8
  475980:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  475984:	e89c0003 	ldm	ip, {r0, r1}
  475988:	e8840003 	stm	r4, {r0, r1}
  47598c:	1affffd6 	bne	4758ec <_Z9CheckVramb+0x3a0>
  475990:	e59d90a4 	ldr	r9, [sp, #164]
  475994:	e59d00a0 	ldr	r0, [sp, #160]
  475998:	e0609009 	rsb	r9, r0, r9
  47599c:	e1a031c9 	asr	r3, r9, #3
  4759a0:	e0832103 	add	r2, r3, r3, lsl #2
  4759a4:	e0822202 	add	r2, r2, r2, lsl #4
  4759a8:	e0822402 	add	r2, r2, r2, lsl #8
  4759ac:	e0822802 	add	r2, r2, r2, lsl #16
  4759b0:	e0932082 	adds	r2, r3, r2, lsl #1
  4759b4:	01a07002 	moveq	r7, r2
  4759b8:	0a000056 	beq	475b18 <_Z9CheckVramb+0x5cc>
  4759bc:	e59fb42c 	ldr	fp, [pc, #1068]	; 475df0 <_Z9CheckVramb+0x8a4>
  4759c0:	e3a06000 	mov	r6, #0	; 0x0
  4759c4:	e59f3428 	ldr	r3, [pc, #1064]	; 475df4 <_Z9CheckVramb+0x8a8>
  4759c8:	e1a07006 	mov	r7, r6
  4759cc:	e59fa424 	ldr	sl, [pc, #1060]	; 475df8 <_Z9CheckVramb+0x8ac>
  4759d0:	e08fb00b 	add	fp, pc, fp
  4759d4:	e59fc420 	ldr	ip, [pc, #1056]	; 475dfc <_Z9CheckVramb+0x8b0>
  4759d8:	e08f3003 	add	r3, pc, r3
  4759dc:	e58db024 	str	fp, [sp, #36]
  4759e0:	e08fa00a 	add	sl, pc, sl
  4759e4:	e59db048 	ldr	fp, [sp, #72]
  4759e8:	e1a04006 	mov	r4, r6
  4759ec:	e58d3018 	str	r3, [sp, #24]
  4759f0:	e59f3408 	ldr	r3, [pc, #1032]	; 475e00 <_Z9CheckVramb+0x8b4>
  4759f4:	e58dc020 	str	ip, [sp, #32]
  4759f8:	e08f3003 	add	r3, pc, r3
  4759fc:	e58d301c 	str	r3, [sp, #28]
  475a00:	e35b0000 	cmp	fp, #0	; 0x0
  475a04:	00866086 	addeq	r6, r6, r6, lsl #1
  475a08:	01a06186 	lsleq	r6, r6, #3
  475a0c:	0a000034 	beq	475ae4 <_Z9CheckVramb+0x598>
  475a10:	e0866086 	add	r6, r6, r6, lsl #1
  475a14:	ed9f7aed 	flds	s14, [pc, #948]
  475a18:	e1a06186 	lsl	r6, r6, #3
  475a1c:	e0805006 	add	r5, r0, r6
  475a20:	ed958a05 	flds	s16, [r5, #20]
  475a24:	eeb88ac8 	fsitos	s16, s16
  475a28:	eeb48ac7 	fcmpes	s16, s14
  475a2c:	eef1fa10 	fmstat
  475a30:	d3a03000 	movle	r3, #0	; 0x0
  475a34:	da000006 	ble	475a54 <_Z9CheckVramb+0x508>
  475a38:	e3a03000 	mov	r3, #0	; 0x0
  475a3c:	eddf7ae4 	flds	s15, [pc, #912]
  475a40:	ee288a27 	fmuls	s16, s16, s15
  475a44:	e2833001 	add	r3, r3, #1	; 0x1
  475a48:	eeb48ac7 	fcmpes	s16, s14
  475a4c:	eef1fa10 	fmstat
  475a50:	cafffffa 	bgt	475a40 <_Z9CheckVramb+0x4f4>
  475a54:	e5951000 	ldr	r1, [r5]
  475a58:	e28d80ac 	add	r8, sp, #172	; 0xac
  475a5c:	e59d2024 	ldr	r2, [sp, #36]
  475a60:	eeb78ac8 	fcvtds	d8, s16
  475a64:	e1a00001 	mov	r0, r1
  475a68:	e58d1014 	str	r1, [sp, #20]
  475a6c:	e7929103 	ldr	r9, [r2, r3, lsl #2]
  475a70:	ebfbeabb 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  475a74:	e59d1014 	ldr	r1, [sp, #20]
  475a78:	e3a03020 	mov	r3, #32	; 0x20
  475a7c:	e2602040 	rsb	r2, r0, #64	; 0x40
  475a80:	e59d0018 	ldr	r0, [sp, #24]
  475a84:	ebfbeabf 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  475a88:	e595c010 	ldr	ip, [r5, #16]
  475a8c:	e5952004 	ldr	r2, [r5, #4]
  475a90:	e1a00008 	mov	r0, r8
  475a94:	e5953008 	ldr	r3, [r5, #8]
  475a98:	e58dc000 	str	ip, [sp]
  475a9c:	e595c00c 	ldr	ip, [r5, #12]
  475aa0:	e59d101c 	ldr	r1, [sp, #28]
  475aa4:	e79ac10c 	ldr	ip, [sl, ip, lsl #2]
  475aa8:	e58dc004 	str	ip, [sp, #4]
  475aac:	ebfbedd6 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  475ab0:	e1a00008 	mov	r0, r8
  475ab4:	ebfbeaaa 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  475ab8:	e59d5020 	ldr	r5, [sp, #32]
  475abc:	e1a01008 	mov	r1, r8
  475ac0:	e3a03020 	mov	r3, #32	; 0x20
  475ac4:	e58d9008 	str	r9, [sp, #8]
  475ac8:	ed8d8b00 	vstr	d8, [sp]
  475acc:	e2602040 	rsb	r2, r0, #64	; 0x40
  475ad0:	e08f0005 	add	r0, pc, r5
  475ad4:	ebfbeaab 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  475ad8:	e59d00a0 	ldr	r0, [sp, #160]
  475adc:	e59d90a4 	ldr	r9, [sp, #164]
  475ae0:	e0609009 	rsb	r9, r0, r9
  475ae4:	e1a031c9 	asr	r3, r9, #3
  475ae8:	e0806006 	add	r6, r0, r6
  475aec:	e2844001 	add	r4, r4, #1	; 0x1
  475af0:	e0832103 	add	r2, r3, r3, lsl #2
  475af4:	e5961014 	ldr	r1, [r6, #20]
  475af8:	e1a06004 	mov	r6, r4
  475afc:	e0822202 	add	r2, r2, r2, lsl #4
  475b00:	e0877001 	add	r7, r7, r1
  475b04:	e0822402 	add	r2, r2, r2, lsl #8
  475b08:	e0822802 	add	r2, r2, r2, lsl #16
  475b0c:	e0832082 	add	r2, r3, r2, lsl #1
  475b10:	e1540002 	cmp	r4, r2
  475b14:	3affffb9 	bcc	475a00 <_Z9CheckVramb+0x4b4>
  475b18:	e59dc048 	ldr	ip, [sp, #72]
  475b1c:	e35c0000 	cmp	ip, #0	; 0x0
  475b20:	0a000018 	beq	475b88 <_Z9CheckVramb+0x63c>
  475b24:	ee067a10 	fmsr	s12, r7
  475b28:	eef87a46 	fuitos	s15, s12
  475b2c:	eddf6aa7 	flds	s13, [pc, #668]
  475b30:	eef47ae6 	fcmpes	s15, s13
  475b34:	eef1fa10 	fmstat
  475b38:	d3a0c000 	movle	ip, #0	; 0x0
  475b3c:	da000006 	ble	475b5c <_Z9CheckVramb+0x610>
  475b40:	e3a0c000 	mov	ip, #0	; 0x0
  475b44:	ed9f7aa2 	flds	s14, [pc, #648]
  475b48:	ee677a87 	fmuls	s15, s15, s14
  475b4c:	e28cc001 	add	ip, ip, #1	; 0x1
  475b50:	eef47ae6 	fcmpes	s15, s13
  475b54:	eef1fa10 	fmstat
  475b58:	cafffffa 	bgt	475b48 <_Z9CheckVramb+0x5fc>
  475b5c:	eeb76ae7 	fcvtds	d6, s15
  475b60:	e59fe29c 	ldr	lr, [pc, #668]	; 475e04 <_Z9CheckVramb+0x8b8>
  475b64:	e59f029c 	ldr	r0, [pc, #668]	; 475e08 <_Z9CheckVramb+0x8bc>
  475b68:	e1a01002 	mov	r1, r2
  475b6c:	e08fe00e 	add	lr, pc, lr
  475b70:	e08f0000 	add	r0, pc, r0
  475b74:	e79ec10c 	ldr	ip, [lr, ip, lsl #2]
  475b78:	ec532b16 	vmov	r2, r3, d6
  475b7c:	e58dc000 	str	ip, [sp]
  475b80:	ebfbea80 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  475b84:	e59d00a0 	ldr	r0, [sp, #160]
  475b88:	e3500000 	cmp	r0, #0	; 0x0
  475b8c:	0a000000 	beq	475b94 <_Z9CheckVramb+0x648>
  475b90:	ebfc5ab3 	bl	38c664 <_ZdlPv>
  475b94:	e59d202c 	ldr	r2, [sp, #44]
  475b98:	e1a00007 	mov	r0, r7
  475b9c:	e59d1044 	ldr	r1, [sp, #68]
  475ba0:	e7923001 	ldr	r3, [r2, r1]
  475ba4:	e59d21ac 	ldr	r2, [sp, #428]
  475ba8:	e5933000 	ldr	r3, [r3]
  475bac:	e1520003 	cmp	r2, r3
  475bb0:	1a0000b1 	bne	475e7c <_Z9CheckVramb+0x930>
  475bb4:	e28ddf6d 	add	sp, sp, #436	; 0x1b4
  475bb8:	ecbd8b02 	vldmia	sp!, {d8}
  475bbc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  475bc0:	e3570000 	cmp	r7, #0	; 0x0
  475bc4:	e3a06014 	mov	r6, #20	; 0x14
  475bc8:	1affff08 	bne	4757f0 <_Z9CheckVramb+0x2a4>
  475bcc:	e59d502c 	ldr	r5, [sp, #44]
  475bd0:	e0861106 	add	r1, r6, r6, lsl #2
  475bd4:	e59d3040 	ldr	r3, [sp, #64]
  475bd8:	e59d40a4 	ldr	r4, [sp, #164]
  475bdc:	e7952003 	ldr	r2, [r5, r3]
  475be0:	e0030a98 	mul	r3, r8, sl
  475be4:	e0822181 	add	r2, r2, r1, lsl #3
  475be8:	e5d25015 	ldrb	r5, [r2, #21]
  475bec:	e0050395 	mul	r5, r5, r3
  475bf0:	e59d30a8 	ldr	r3, [sp, #168]
  475bf4:	e1540003 	cmp	r4, r3
  475bf8:	1affff0c 	bne	475830 <_Z9CheckVramb+0x2e4>
  475bfc:	e28d10a0 	add	r1, sp, #160	; 0xa0
  475c00:	e58d103c 	str	r1, [sp, #60]
  475c04:	e1a00001 	mov	r0, r1
  475c08:	eb006a56 	bl	490568 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv+0x14>
  475c0c:	e30a3aaa 	movw	r3, #43690	; 0xaaaa
  475c10:	e3403aaa 	movt	r3, #2730	; 0xaaa
  475c14:	e1500003 	cmp	r0, r3
  475c18:	0a000098 	beq	475e80 <_Z9CheckVramb+0x934>
  475c1c:	e3500000 	cmp	r0, #0	; 0x0
  475c20:	03a0c001 	moveq	ip, #1	; 0x1
  475c24:	1a00008f 	bne	475e68 <_Z9CheckVramb+0x91c>
  475c28:	e30a3aaa 	movw	r3, #43690	; 0xaaaa
  475c2c:	e3403aaa 	movt	r3, #2730	; 0xaaa
  475c30:	e15c0003 	cmp	ip, r3
  475c34:	21a0c003 	movcs	ip, r3
  475c38:	e59d30a0 	ldr	r3, [sp, #160]
  475c3c:	e35c0000 	cmp	ip, #0	; 0x0
  475c40:	01a0100c 	moveq	r1, ip
  475c44:	058dc04c 	streq	ip, [sp, #76]
  475c48:	e0633004 	rsb	r3, r3, r4
  475c4c:	e1a021c3 	asr	r2, r3, #3
  475c50:	e0823102 	add	r3, r2, r2, lsl #2
  475c54:	e0833203 	add	r3, r3, r3, lsl #4
  475c58:	e0833403 	add	r3, r3, r3, lsl #8
  475c5c:	e0833803 	add	r3, r3, r3, lsl #16
  475c60:	e0823083 	add	r3, r2, r3, lsl #1
  475c64:	0a000008 	beq	475c8c <_Z9CheckVramb+0x740>
  475c68:	e3a00018 	mov	r0, #24	; 0x18
  475c6c:	e58d3014 	str	r3, [sp, #20]
  475c70:	e58dc010 	str	ip, [sp, #16]
  475c74:	e0000c90 	mul	r0, r0, ip
  475c78:	ebfc5a77 	bl	38c65c <_Znwj>
  475c7c:	e59dc010 	ldr	ip, [sp, #16]
  475c80:	e59d3014 	ldr	r3, [sp, #20]
  475c84:	e1a01000 	mov	r1, r0
  475c88:	e58d004c 	str	r0, [sp, #76]
  475c8c:	e0832083 	add	r2, r3, r3, lsl #1
  475c90:	e0913182 	adds	r3, r1, r2, lsl #3
  475c94:	0a000006 	beq	475cb4 <_Z9CheckVramb+0x768>
  475c98:	e5838004 	str	r8, [r3, #4]
  475c9c:	e5835014 	str	r5, [r3, #20]
  475ca0:	e5837010 	str	r7, [r3, #16]
  475ca4:	e583600c 	str	r6, [r3, #12]
  475ca8:	e583a008 	str	sl, [r3, #8]
  475cac:	e59d3018 	ldr	r3, [sp, #24]
  475cb0:	e7813182 	str	r3, [r1, r2, lsl #3]
  475cb4:	e1a01004 	mov	r1, r4
  475cb8:	e59d204c 	ldr	r2, [sp, #76]
  475cbc:	e59d303c 	ldr	r3, [sp, #60]
  475cc0:	e59d00a0 	ldr	r0, [sp, #160]
  475cc4:	e58dc010 	str	ip, [sp, #16]
  475cc8:	eb007880 	bl	493ed0 <_ZNSt6vectorIj13GameAllocatorIjEEC1ERKS2_+0x98>
  475ccc:	e59d303c 	ldr	r3, [sp, #60]
  475cd0:	e59d10a4 	ldr	r1, [sp, #164]
  475cd4:	e2802018 	add	r2, r0, #24	; 0x18
  475cd8:	e1a00004 	mov	r0, r4
  475cdc:	eb00787b 	bl	493ed0 <_ZNSt6vectorIj13GameAllocatorIjEEC1ERKS2_+0x98>
  475ce0:	e59dc010 	ldr	ip, [sp, #16]
  475ce4:	e1a04000 	mov	r4, r0
  475ce8:	e59d00a0 	ldr	r0, [sp, #160]
  475cec:	e3500000 	cmp	r0, #0	; 0x0
  475cf0:	0a000001 	beq	475cfc <_Z9CheckVramb+0x7b0>
  475cf4:	ebfc5a5a 	bl	38c664 <_ZdlPv>
  475cf8:	e59dc010 	ldr	ip, [sp, #16]
  475cfc:	e59d504c 	ldr	r5, [sp, #76]
  475d00:	e08cc08c 	add	ip, ip, ip, lsl #1
  475d04:	e58d40a4 	str	r4, [sp, #164]
  475d08:	e085c18c 	add	ip, r5, ip, lsl #3
  475d0c:	e58dc0a8 	str	ip, [sp, #168]
  475d10:	e58d50a0 	str	r5, [sp, #160]
  475d14:	eafffed0 	b	47585c <_Z9CheckVramb+0x310>
  475d18:	e3a06013 	mov	r6, #19	; 0x13
  475d1c:	eafffeb1 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d20:	e3120902 	tst	r2, #32768	; 0x8000
  475d24:	13a06012 	movne	r6, #18	; 0x12
  475d28:	03a06011 	moveq	r6, #17	; 0x11
  475d2c:	eafffead 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d30:	e3120902 	tst	r2, #32768	; 0x8000
  475d34:	13a06018 	movne	r6, #24	; 0x18
  475d38:	03a06017 	moveq	r6, #23	; 0x17
  475d3c:	eafffea9 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d40:	e3120902 	tst	r2, #32768	; 0x8000
  475d44:	13a06016 	movne	r6, #22	; 0x16
  475d48:	03a06015 	moveq	r6, #21	; 0x15
  475d4c:	eafffea5 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d50:	e3a06004 	mov	r6, #4	; 0x4
  475d54:	eafffea3 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d58:	e3a06000 	mov	r6, #0	; 0x0
  475d5c:	eafffea1 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d60:	e3a06007 	mov	r6, #7	; 0x7
  475d64:	eafffe9f 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d68:	e3a06008 	mov	r6, #8	; 0x8
  475d6c:	eafffe9d 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d70:	e3a06031 	mov	r6, #49	; 0x31
  475d74:	eafffe9b 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d78:	e3a0600a 	mov	r6, #10	; 0xa
  475d7c:	eafffe99 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d80:	e3a06005 	mov	r6, #5	; 0x5
  475d84:	eafffe97 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d88:	e3a0600e 	mov	r6, #14	; 0xe
  475d8c:	eafffe95 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d90:	e3a06009 	mov	r6, #9	; 0x9
  475d94:	eafffe93 	b	4757e8 <_Z9CheckVramb+0x29c>
  475d98:	e5941004 	ldr	r1, [r4, #4]
  475d9c:	e3510001 	cmp	r1, #1	; 0x1
  475da0:	1afffe31 	bne	47566c <_Z9CheckVramb+0x120>
  475da4:	e5940050 	ldr	r0, [r4, #80]
  475da8:	e3500000 	cmp	r0, #0	; 0x0
  475dac:	e58d0054 	str	r0, [sp, #84]
  475db0:	0a000001 	beq	475dbc <_Z9CheckVramb+0x870>
  475db4:	e2800004 	add	r0, r0, #4	; 0x4
  475db8:	ebfc43a0 	bl	386c40 <__aeabi_uwrite8+0x610>
  475dbc:	e1a00004 	mov	r0, r4
  475dc0:	eb0ba6de 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  475dc4:	e28d0054 	add	r0, sp, #84	; 0x54
  475dc8:	ebfdfaf7 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  475dcc:	eafffe26 	b	47566c <_Z9CheckVramb+0x120>
  475dd0:	44800000 	.word	0x44800000
  475dd4:	3a800000 	.word	0x3a800000
  475dd8:	00a0ff48 	.word	0x00a0ff48
  475ddc:	00004038 	.word	0x00004038
  475de0:	00001eec 	.word	0x00001eec
  475de4:	000010f0 	.word	0x000010f0
  475de8:	008c3068 	.word	0x008c3068
  475dec:	008b4400 	.word	0x008b4400
  475df0:	009b3d8c 	.word	0x009b3d8c
  475df4:	008c2c40 	.word	0x008c2c40
  475df8:	009b3c50 	.word	0x009b3c50
  475dfc:	008c2b64 	.word	0x008c2b64
  475e00:	008c2c2c 	.word	0x008c2c2c
  475e04:	009b3bf0 	.word	0x009b3bf0
  475e08:	008c2ad8 	.word	0x008c2ad8
  475e0c:	008b4018 	.word	0x008b4018
  475e10:	e59d0018 	ldr	r0, [sp, #24]
  475e14:	e3a01029 	mov	r1, #41	; 0x29
  475e18:	ebfbeb42 	bl	370b28 <_ZN3glf11GlobalsBaseD1Ev-0xa20>
  475e1c:	e3500000 	cmp	r0, #0	; 0x0
  475e20:	0afffe70 	beq	4757e8 <_Z9CheckVramb+0x29c>
  475e24:	e2802001 	add	r2, r0, #1	; 0x1
  475e28:	e59d1030 	ldr	r1, [sp, #48]
  475e2c:	e59d0024 	ldr	r0, [sp, #36]
  475e30:	ebfbecf5 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  475e34:	e59d0024 	ldr	r0, [sp, #36]
  475e38:	e59d1034 	ldr	r1, [sp, #52]
  475e3c:	ebfbeb78 	bl	370c24 <_ZN3glf11GlobalsBaseD1Ev-0x924>
  475e40:	e2504000 	subs	r4, r0, #0	; 0x0
  475e44:	0afffe67 	beq	4757e8 <_Z9CheckVramb+0x29c>
  475e48:	eafffe1c 	b	4756c0 <_Z9CheckVramb+0x174>
  475e4c:	e59d0020 	ldr	r0, [sp, #32]
  475e50:	eb121503 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  475e54:	eafffe80 	b	47585c <_Z9CheckVramb+0x310>
  475e58:	e1a01009 	mov	r1, r9
  475e5c:	e1a00004 	mov	r0, r4
  475e60:	eb00acb6 	bl	4a1140 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x36a0>
  475e64:	eafffec9 	b	475990 <_Z9CheckVramb+0x444>
  475e68:	e1a0c080 	lsl	ip, r0, #1
  475e6c:	e150000c 	cmp	r0, ip
  475e70:	81a0c003 	movhi	ip, r3
  475e74:	8affff6f 	bhi	475c38 <_Z9CheckVramb+0x6ec>
  475e78:	eaffff6a 	b	475c28 <_Z9CheckVramb+0x6dc>
  475e7c:	ebfbeaea 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  475e80:	e51f007c 	ldr	r0, [pc, #-124]	; 475e0c <_Z9CheckVramb+0x8c0>
  475e84:	e08f0000 	add	r0, pc, r0
  475e88:	eb1f0da8 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>

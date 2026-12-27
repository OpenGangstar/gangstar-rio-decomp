/* _ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi
 * LightZoneInfo::getLightValues(int, long long, glitch::video::SColor&, glitch::video::SColor&, glitch::video::SColor&, glitch::core::vector3d<float>&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23367
 * Address: 0x00510734  Size: 0x5ec
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23367
 * Status: analysis listing
 */

00510734 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi>:
  510734:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  510738:	ed2d8b02 	vstmdb	sp!, {d8}
  51073c:	e59f84b0 	ldr	r8, [pc, #1200]	; 510bf4 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x4c0>
  510740:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  510744:	e3510000 	cmp	r1, #0	; 0x0
  510748:	e08f8008 	add	r8, pc, r8
  51074c:	e1a07000 	mov	r7, r0
  510750:	e1cd21f0 	strd	r2, [sp, #16]
  510754:	e59dc074 	ldr	ip, [sp, #116]
  510758:	e59d3078 	ldr	r3, [sp, #120]
  51075c:	ba000004 	blt	510774 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x40>
  510760:	e5900010 	ldr	r0, [r0, #16]
  510764:	e597200c 	ldr	r2, [r7, #12]
  510768:	e0622000 	rsb	r2, r2, r0
  51076c:	e1510142 	cmp	r1, r2, asr #2
  510770:	3a000002 	bcc	510780 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x4c>
  510774:	e28dd03c 	add	sp, sp, #60	; 0x3c
  510778:	ecbd8b02 	vldmia	sp!, {d8}
  51077c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  510780:	e597a018 	ldr	sl, [r7, #24]
  510784:	e597201c 	ldr	r2, [r7, #28]
  510788:	e06a2002 	rsb	r2, sl, r2
  51078c:	e1a021c2 	asr	r2, r2, #3
  510790:	e0820182 	add	r0, r2, r2, lsl #3
  510794:	e0822080 	add	r2, r2, r0, lsl #1
  510798:	e0622482 	rsb	r2, r2, r2, lsl #9
  51079c:	e0822902 	add	r2, r2, r2, lsl #18
  5107a0:	e262b000 	rsb	fp, r2, #0	; 0x0
  5107a4:	e35b0000 	cmp	fp, #0	; 0x0
  5107a8:	0a000026 	beq	510848 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x114>
  5107ac:	e35b0001 	cmp	fp, #1	; 0x1
  5107b0:	0a000112 	beq	510c00 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x4cc>
  5107b4:	e3730001 	cmn	r3, #1	; 0x1
  5107b8:	0a00002f 	beq	51087c <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x148>
  5107bc:	e3a020d8 	mov	r2, #216	; 0xd8
  5107c0:	e1a06281 	lsl	r6, r1, #5
  5107c4:	e59d0068 	ldr	r0, [sp, #104]
  5107c8:	e0030392 	mul	r3, r2, r3
  5107cc:	e0461101 	sub	r1, r6, r1, lsl #2
  5107d0:	e08aa003 	add	sl, sl, r3
  5107d4:	e59a2010 	ldr	r2, [sl, #16]
  5107d8:	e0822001 	add	r2, r2, r1
  5107dc:	e5922004 	ldr	r2, [r2, #4]
  5107e0:	e5802000 	str	r2, [r0]
  5107e4:	e5972018 	ldr	r2, [r7, #24]
  5107e8:	e59d006c 	ldr	r0, [sp, #108]
  5107ec:	e0822003 	add	r2, r2, r3
  5107f0:	e5922010 	ldr	r2, [r2, #16]
  5107f4:	e0822001 	add	r2, r2, r1
  5107f8:	e5922008 	ldr	r2, [r2, #8]
  5107fc:	e5802000 	str	r2, [r0]
  510800:	e5972018 	ldr	r2, [r7, #24]
  510804:	e59d0070 	ldr	r0, [sp, #112]
  510808:	e0822003 	add	r2, r2, r3
  51080c:	e5922010 	ldr	r2, [r2, #16]
  510810:	e0822001 	add	r2, r2, r1
  510814:	e592200c 	ldr	r2, [r2, #12]
  510818:	e5802000 	str	r2, [r0]
  51081c:	e5972018 	ldr	r2, [r7, #24]
  510820:	e0823003 	add	r3, r2, r3
  510824:	e5933010 	ldr	r3, [r3, #16]
  510828:	e0831001 	add	r1, r3, r1
  51082c:	edd17a04 	flds	s15, [r1, #16]
  510830:	edcc7a00 	fsts	s15, [ip]
  510834:	edd17a05 	flds	s15, [r1, #20]
  510838:	edcc7a01 	fsts	s15, [ip, #4]
  51083c:	edd17a06 	flds	s15, [r1, #24]
  510840:	edcc7a02 	fsts	s15, [ip, #8]
  510844:	eaffffca 	b	510774 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x40>
  510848:	e59d0068 	ldr	r0, [sp, #104]
  51084c:	e3e03000 	mvn	r3, #0	; 0x0
  510850:	eddf7ae6 	flds	s15, [pc, #920]
  510854:	e5803000 	str	r3, [r0]
  510858:	e59d106c 	ldr	r1, [sp, #108]
  51085c:	e5813000 	str	r3, [r1]
  510860:	e59d2070 	ldr	r2, [sp, #112]
  510864:	e5823000 	str	r3, [r2]
  510868:	edcc7a02 	fsts	s15, [ip, #8]
  51086c:	edcc7a01 	fsts	s15, [ip, #4]
  510870:	eef77a00 	fconsts	s15, #112
  510874:	edcc7a00 	fsts	s15, [ip]
  510878:	eaffffbd 	b	510774 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x40>
  51087c:	e35b0000 	cmp	fp, #0	; 0x0
  510880:	da000016 	ble	5108e0 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x1ac>
  510884:	e59a300c 	ldr	r3, [sl, #12]
  510888:	e59d2014 	ldr	r2, [sp, #20]
  51088c:	e1530002 	cmp	r3, r2
  510890:	ca00009e 	bgt	510b10 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x3dc>
  510894:	0a000099 	beq	510b00 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x3cc>
  510898:	e24b9001 	sub	r9, fp, #1	; 0x1
  51089c:	e3a020d8 	mov	r2, #216	; 0xd8
  5108a0:	e3a03000 	mov	r3, #0	; 0x0
  5108a4:	e58d101c 	str	r1, [sp, #28]
  5108a8:	e1590003 	cmp	r9, r3
  5108ac:	e2830001 	add	r0, r3, #1	; 0x1
  5108b0:	01a04003 	moveq	r4, r3
  5108b4:	e150000b 	cmp	r0, fp
  5108b8:	e08a5002 	add	r5, sl, r2
  5108bc:	e28220d8 	add	r2, r2, #216	; 0xd8
  5108c0:	0a0000e3 	beq	510c54 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x520>
  5108c4:	e595600c 	ldr	r6, [r5, #12]
  5108c8:	e59d1014 	ldr	r1, [sp, #20]
  5108cc:	e5955008 	ldr	r5, [r5, #8]
  5108d0:	e1560001 	cmp	r6, r1
  5108d4:	da0000ab 	ble	510b88 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x454>
  5108d8:	e59d101c 	ldr	r1, [sp, #28]
  5108dc:	e1a04003 	mov	r4, r3
  5108e0:	e1a06281 	lsl	r6, r1, #5
  5108e4:	e24b3001 	sub	r3, fp, #1	; 0x1
  5108e8:	e3a000d8 	mov	r0, #216	; 0xd8
  5108ec:	e0466101 	sub	r6, r6, r1, lsl #2
  5108f0:	e1a01003 	mov	r1, r3
  5108f4:	e0050490 	mul	r5, r0, r4
  5108f8:	e08a9005 	add	r9, sl, r5
  5108fc:	e5992010 	ldr	r2, [r9, #16]
  510900:	e0823006 	add	r3, r2, r6
  510904:	e7d22006 	ldrb	r2, [r2, r6]
  510908:	e3520000 	cmp	r2, #0	; 0x0
  51090c:	1a000005 	bne	510928 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x1f4>
  510910:	e2444001 	sub	r4, r4, #1	; 0x1
  510914:	e24550d8 	sub	r5, r5, #216	; 0xd8
  510918:	e3740001 	cmn	r4, #1	; 0x1
  51091c:	1afffff5 	bne	5108f8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x1c4>
  510920:	e1a04001 	mov	r4, r1
  510924:	eafffff2 	b	5108f4 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x1c0>
  510928:	e5d72008 	ldrb	r2, [r7, #8]
  51092c:	e3520000 	cmp	r2, #0	; 0x0
  510930:	1a000078 	bne	510b18 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x3e4>
  510934:	e2840001 	add	r0, r4, #1	; 0x1
  510938:	e1a0100b 	mov	r1, fp
  51093c:	e58d3008 	str	r3, [sp, #8]
  510940:	e58dc004 	str	ip, [sp, #4]
  510944:	ebf9c330 	bl	38160c <__aeabi_idivmod>
  510948:	e59d3008 	ldr	r3, [sp, #8]
  51094c:	e59dc004 	ldr	ip, [sp, #4]
  510950:	e1510004 	cmp	r1, r4
  510954:	0a000093 	beq	510ba8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x474>
  510958:	e3a0e0d8 	mov	lr, #216	; 0xd8
  51095c:	e002019e 	mul	r2, lr, r1
  510960:	e58d201c 	str	r2, [sp, #28]
  510964:	e08a2002 	add	r2, sl, r2
  510968:	e5920010 	ldr	r0, [r2, #16]
  51096c:	e0800006 	add	r0, r0, r6
  510970:	e58d0020 	str	r0, [sp, #32]
  510974:	e5920010 	ldr	r0, [r2, #16]
  510978:	e7d00006 	ldrb	r0, [r0, r6]
  51097c:	e3500000 	cmp	r0, #0	; 0x0
  510980:	058db01c 	streq	fp, [sp, #28]
  510984:	058dc024 	streq	ip, [sp, #36]
  510988:	01a0b003 	moveq	fp, r3
  51098c:	0a000049 	beq	510ab8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x384>
  510990:	e1540001 	cmp	r4, r1
  510994:	aa0000b0 	bge	510c5c <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x528>
  510998:	e1c980d8 	ldrd	r8, [r9, #8]
  51099c:	e1cd01d0 	ldrd	r0, [sp, #16]
  5109a0:	e58d3008 	str	r3, [sp, #8]
  5109a4:	e0500008 	subs	r0, r0, r8
  5109a8:	e0c11009 	sbc	r1, r1, r9
  5109ac:	e58dc004 	str	ip, [sp, #4]
  5109b0:	e58d200c 	str	r2, [sp, #12]
  5109b4:	ebf9c7aa 	bl	382864 <__aeabi_l2f>
  5109b8:	e59d200c 	ldr	r2, [sp, #12]
  5109bc:	ee080a10 	fmsr	s16, r0
  5109c0:	e1c200d8 	ldrd	r0, [r2, #8]
  5109c4:	e0500008 	subs	r0, r0, r8
  5109c8:	e0c11009 	sbc	r1, r1, r9
  5109cc:	ebf9c7a4 	bl	382864 <__aeabi_l2f>
  5109d0:	e59d3008 	ldr	r3, [sp, #8]
  5109d4:	e59dc004 	ldr	ip, [sp, #4]
  5109d8:	ee070a90 	fmsr	s15, r0
  5109dc:	ee888a27 	fdivs	s16, s16, s15
  5109e0:	e2831004 	add	r1, r3, #4	; 0x4
  5109e4:	e59d3020 	ldr	r3, [sp, #32]
  5109e8:	e59d0068 	ldr	r0, [sp, #104]
  5109ec:	e2832004 	add	r2, r3, #4	; 0x4
  5109f0:	ee183a10 	fmrs	r3, s16
  5109f4:	e58dc004 	str	ip, [sp, #4]
  5109f8:	eb02faeb 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  5109fc:	e5972018 	ldr	r2, [r7, #24]
  510a00:	ee183a10 	fmrs	r3, s16
  510a04:	e59d101c 	ldr	r1, [sp, #28]
  510a08:	e59d006c 	ldr	r0, [sp, #108]
  510a0c:	e082e001 	add	lr, r2, r1
  510a10:	e0821005 	add	r1, r2, r5
  510a14:	e59e2010 	ldr	r2, [lr, #16]
  510a18:	e5911010 	ldr	r1, [r1, #16]
  510a1c:	e0822006 	add	r2, r2, r6
  510a20:	e0811006 	add	r1, r1, r6
  510a24:	e2822008 	add	r2, r2, #8	; 0x8
  510a28:	e2811008 	add	r1, r1, #8	; 0x8
  510a2c:	eb02fade 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  510a30:	e5972018 	ldr	r2, [r7, #24]
  510a34:	e59d101c 	ldr	r1, [sp, #28]
  510a38:	ee183a10 	fmrs	r3, s16
  510a3c:	e59d0070 	ldr	r0, [sp, #112]
  510a40:	e082e001 	add	lr, r2, r1
  510a44:	e0821005 	add	r1, r2, r5
  510a48:	e59e2010 	ldr	r2, [lr, #16]
  510a4c:	e5911010 	ldr	r1, [r1, #16]
  510a50:	e0822006 	add	r2, r2, r6
  510a54:	e0811006 	add	r1, r1, r6
  510a58:	e282200c 	add	r2, r2, #12	; 0xc
  510a5c:	e281100c 	add	r1, r1, #12	; 0xc
  510a60:	eb02fad1 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  510a64:	e5972018 	ldr	r2, [r7, #24]
  510a68:	e59de01c 	ldr	lr, [sp, #28]
  510a6c:	ee183a10 	fmrs	r3, s16
  510a70:	e0825005 	add	r5, r2, r5
  510a74:	e28d002c 	add	r0, sp, #44	; 0x2c
  510a78:	e082100e 	add	r1, r2, lr
  510a7c:	e5912010 	ldr	r2, [r1, #16]
  510a80:	e5951010 	ldr	r1, [r5, #16]
  510a84:	e0822006 	add	r2, r2, r6
  510a88:	e0811006 	add	r1, r1, r6
  510a8c:	e2822010 	add	r2, r2, #16	; 0x10
  510a90:	e2811010 	add	r1, r1, #16	; 0x10
  510a94:	eb000c7c 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  510a98:	eddd7a0b 	flds	s15, [sp, #44]
  510a9c:	e59dc004 	ldr	ip, [sp, #4]
  510aa0:	edcc7a00 	fsts	s15, [ip]
  510aa4:	eddd7a0c 	flds	s15, [sp, #48]
  510aa8:	edcc7a01 	fsts	s15, [ip, #4]
  510aac:	eddd7a0d 	flds	s15, [sp, #52]
  510ab0:	edcc7a02 	fsts	s15, [ip, #8]
  510ab4:	eaffff2e 	b	510774 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x40>
  510ab8:	e2810001 	add	r0, r1, #1	; 0x1
  510abc:	e59d101c 	ldr	r1, [sp, #28]
  510ac0:	ebf9c2d1 	bl	38160c <__aeabi_idivmod>
  510ac4:	e3a020d8 	mov	r2, #216	; 0xd8
  510ac8:	e1510004 	cmp	r1, r4
  510acc:	e0030192 	mul	r3, r2, r1
  510ad0:	0a000033 	beq	510ba4 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x470>
  510ad4:	e08a2003 	add	r2, sl, r3
  510ad8:	e5920010 	ldr	r0, [r2, #16]
  510adc:	e080c006 	add	ip, r0, r6
  510ae0:	e7d00006 	ldrb	r0, [r0, r6]
  510ae4:	e3500000 	cmp	r0, #0	; 0x0
  510ae8:	0afffff2 	beq	510ab8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x384>
  510aec:	e58dc020 	str	ip, [sp, #32]
  510af0:	e58d301c 	str	r3, [sp, #28]
  510af4:	e1a0300b 	mov	r3, fp
  510af8:	e59dc024 	ldr	ip, [sp, #36]
  510afc:	eaffffa3 	b	510990 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x25c>
  510b00:	e59a3008 	ldr	r3, [sl, #8]
  510b04:	e59d0010 	ldr	r0, [sp, #16]
  510b08:	e1530000 	cmp	r3, r0
  510b0c:	9affff61 	bls	510898 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x164>
  510b10:	e24b4001 	sub	r4, fp, #1	; 0x1
  510b14:	eaffff71 	b	5108e0 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x1ac>
  510b18:	e5933004 	ldr	r3, [r3, #4]
  510b1c:	e59d2068 	ldr	r2, [sp, #104]
  510b20:	e5823000 	str	r3, [r2]
  510b24:	e5973018 	ldr	r3, [r7, #24]
  510b28:	e59d006c 	ldr	r0, [sp, #108]
  510b2c:	e0833005 	add	r3, r3, r5
  510b30:	e5933010 	ldr	r3, [r3, #16]
  510b34:	e0833006 	add	r3, r3, r6
  510b38:	e5933008 	ldr	r3, [r3, #8]
  510b3c:	e5803000 	str	r3, [r0]
  510b40:	e5973018 	ldr	r3, [r7, #24]
  510b44:	e59d1070 	ldr	r1, [sp, #112]
  510b48:	e0833005 	add	r3, r3, r5
  510b4c:	e5933010 	ldr	r3, [r3, #16]
  510b50:	e0833006 	add	r3, r3, r6
  510b54:	e593300c 	ldr	r3, [r3, #12]
  510b58:	e5813000 	str	r3, [r1]
  510b5c:	e5973018 	ldr	r3, [r7, #24]
  510b60:	e0835005 	add	r5, r3, r5
  510b64:	e5953010 	ldr	r3, [r5, #16]
  510b68:	e0836006 	add	r6, r3, r6
  510b6c:	edd67a04 	flds	s15, [r6, #16]
  510b70:	edcc7a00 	fsts	s15, [ip]
  510b74:	edd67a05 	flds	s15, [r6, #20]
  510b78:	edcc7a01 	fsts	s15, [ip, #4]
  510b7c:	edd67a06 	flds	s15, [r6, #24]
  510b80:	edcc7a02 	fsts	s15, [ip, #8]
  510b84:	eafffefa 	b	510774 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x40>
  510b88:	11a03000 	movne	r3, r0
  510b8c:	1affff45 	bne	5108a8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x174>
  510b90:	e59d1010 	ldr	r1, [sp, #16]
  510b94:	e1550001 	cmp	r5, r1
  510b98:	8affff4e 	bhi	5108d8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x1a4>
  510b9c:	e1a03000 	mov	r3, r0
  510ba0:	eaffff40 	b	5108a8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x174>
  510ba4:	e1a0300b 	mov	r3, fp
  510ba8:	e5933004 	ldr	r3, [r3, #4]
  510bac:	e59d0068 	ldr	r0, [sp, #104]
  510bb0:	e5803000 	str	r3, [r0]
  510bb4:	e5973018 	ldr	r3, [r7, #24]
  510bb8:	e59d106c 	ldr	r1, [sp, #108]
  510bbc:	e0833005 	add	r3, r3, r5
  510bc0:	e5933010 	ldr	r3, [r3, #16]
  510bc4:	e0833006 	add	r3, r3, r6
  510bc8:	e5933008 	ldr	r3, [r3, #8]
  510bcc:	e5813000 	str	r3, [r1]
  510bd0:	e5973018 	ldr	r3, [r7, #24]
  510bd4:	e59d2070 	ldr	r2, [sp, #112]
  510bd8:	e0835005 	add	r5, r3, r5
  510bdc:	e5953010 	ldr	r3, [r5, #16]
  510be0:	e0836006 	add	r6, r3, r6
  510be4:	e596300c 	ldr	r3, [r6, #12]
  510be8:	e5823000 	str	r3, [r2]
  510bec:	eafffee0 	b	510774 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x40>
  510bf0:	00000000 	.word	0x00000000
  510bf4:	00974d5c 	.word	0x00974d5c
  510bf8:	0000276c 	.word	0x0000276c
  510bfc:	00001610 	.word	0x00001610
  510c00:	e1a02281 	lsl	r2, r1, #5
  510c04:	e59a3010 	ldr	r3, [sl, #16]
  510c08:	e59d0068 	ldr	r0, [sp, #104]
  510c0c:	e0421101 	sub	r1, r2, r1, lsl #2
  510c10:	e0833001 	add	r3, r3, r1
  510c14:	e5933004 	ldr	r3, [r3, #4]
  510c18:	e5803000 	str	r3, [r0]
  510c1c:	e5973018 	ldr	r3, [r7, #24]
  510c20:	e59d206c 	ldr	r2, [sp, #108]
  510c24:	e5933010 	ldr	r3, [r3, #16]
  510c28:	e0833001 	add	r3, r3, r1
  510c2c:	e5933008 	ldr	r3, [r3, #8]
  510c30:	e5823000 	str	r3, [r2]
  510c34:	e5973018 	ldr	r3, [r7, #24]
  510c38:	e59d0070 	ldr	r0, [sp, #112]
  510c3c:	e5933010 	ldr	r3, [r3, #16]
  510c40:	e0833001 	add	r3, r3, r1
  510c44:	e593300c 	ldr	r3, [r3, #12]
  510c48:	e5803000 	str	r3, [r0]
  510c4c:	e5973018 	ldr	r3, [r7, #24]
  510c50:	eafffef3 	b	510824 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0xf0>
  510c54:	e59d101c 	ldr	r1, [sp, #28]
  510c58:	eaffff20 	b	5108e0 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x1ac>
  510c5c:	e51f106c 	ldr	r1, [pc, #-108]	; 510bf8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x4c4>
  510c60:	e592e000 	ldr	lr, [r2]
  510c64:	e7981001 	ldr	r1, [r8, r1]
  510c68:	e5910000 	ldr	r0, [r1]
  510c6c:	e000009e 	mul	r0, lr, r0
  510c70:	e59de014 	ldr	lr, [sp, #20]
  510c74:	e1a01fc0 	asr	r1, r0, #31
  510c78:	e151000e 	cmp	r1, lr
  510c7c:	ca00001d 	bgt	510cf8 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x5c4>
  510c80:	0a000019 	beq	510cec <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x5b8>
  510c84:	e51f1090 	ldr	r1, [pc, #-144]	; 510bfc <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x4c8>
  510c88:	e7981001 	ldr	r1, [r8, r1]
  510c8c:	e5911000 	ldr	r1, [r1]
  510c90:	e1a0a001 	mov	sl, r1
  510c94:	e1a0bfca 	asr	fp, sl, #31
  510c98:	e1cd01d0 	ldrd	r0, [sp, #16]
  510c9c:	e1c980d8 	ldrd	r8, [r9, #8]
  510ca0:	e58d3008 	str	r3, [sp, #8]
  510ca4:	e0500008 	subs	r0, r0, r8
  510ca8:	e0c11009 	sbc	r1, r1, r9
  510cac:	e58dc004 	str	ip, [sp, #4]
  510cb0:	e58d200c 	str	r2, [sp, #12]
  510cb4:	ebf9c6ea 	bl	382864 <__aeabi_l2f>
  510cb8:	e59d200c 	ldr	r2, [sp, #12]
  510cbc:	ee080a10 	fmsr	s16, r0
  510cc0:	e1c200d8 	ldrd	r0, [r2, #8]
  510cc4:	e0500008 	subs	r0, r0, r8
  510cc8:	e0c11009 	sbc	r1, r1, r9
  510ccc:	e090000a 	adds	r0, r0, sl
  510cd0:	e0a1100b 	adc	r1, r1, fp
  510cd4:	ebf9c6e2 	bl	382864 <__aeabi_l2f>
  510cd8:	e59dc004 	ldr	ip, [sp, #4]
  510cdc:	e59d3008 	ldr	r3, [sp, #8]
  510ce0:	ee070a90 	fmsr	s15, r0
  510ce4:	ee888a27 	fdivs	s16, s16, s15
  510ce8:	eaffff3c 	b	5109e0 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x2ac>
  510cec:	e59de010 	ldr	lr, [sp, #16]
  510cf0:	e150000e 	cmp	r0, lr
  510cf4:	9affffe2 	bls	510c84 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x550>
  510cf8:	e51f1104 	ldr	r1, [pc, #-260]	; 510bfc <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x4c8>
  510cfc:	e7981001 	ldr	r1, [r8, r1]
  510d00:	e5911000 	ldr	r1, [r1]
  510d04:	e1a0a001 	mov	sl, r1
  510d08:	e1a0bfca 	asr	fp, sl, #31
  510d0c:	e1cd01d0 	ldrd	r0, [sp, #16]
  510d10:	e090000a 	adds	r0, r0, sl
  510d14:	e0a1100b 	adc	r1, r1, fp
  510d18:	e1cd01f0 	strd	r0, [sp, #16]
  510d1c:	eaffffde 	b	510c9c <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi+0x568>

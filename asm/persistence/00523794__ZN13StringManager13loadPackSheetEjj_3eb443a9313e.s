/* _ZN13StringManager13loadPackSheetEjj
 * StringManager::loadPackSheet(unsigned int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4248
 * Address: 0x00523794  Size: 0x5fc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4248
 * Status: analysis listing
 */

00523794 <_ZN13StringManager13loadPackSheetEjj>:
  523794:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  523798:	e24ddd46 	sub	sp, sp, #4480	; 0x1180
  52379c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5237a0:	e0822102 	add	r2, r2, r2, lsl #2
  5237a4:	e59f35b8 	ldr	r3, [pc, #1464]	; 523d64 <_ZN13StringManager13loadPackSheetEjj+0x5d0>
  5237a8:	e1a04000 	mov	r4, r0
  5237ac:	e58d2040 	str	r2, [sp, #64]
  5237b0:	e28d6d42 	add	r6, sp, #4224	; 0x1080
  5237b4:	e59de040 	ldr	lr, [sp, #64]
  5237b8:	e08f3003 	add	r3, pc, r3
  5237bc:	e58d302c 	str	r3, [sp, #44]
  5237c0:	e2866004 	add	r6, r6, #4	; 0x4
  5237c4:	e59fc59c 	ldr	ip, [pc, #1436]	; 523d68 <_ZN13StringManager13loadPackSheetEjj+0x5d4>
  5237c8:	e1a0510e 	lsl	r5, lr, #2
  5237cc:	e59de02c 	ldr	lr, [sp, #44]
  5237d0:	e58dc038 	str	ip, [sp, #56]
  5237d4:	e5902010 	ldr	r2, [r0, #16]
  5237d8:	e5903004 	ldr	r3, [r0, #4]
  5237dc:	e79e000c 	ldr	r0, [lr, ip]
  5237e0:	e28dea01 	add	lr, sp, #4096	; 0x1000
  5237e4:	e58d1010 	str	r1, [sp, #16]
  5237e8:	e0822005 	add	r2, r2, r5
  5237ec:	e59f1578 	ldr	r1, [pc, #1400]	; 523d6c <_ZN13StringManager13loadPackSheetEjj+0x5d8>
  5237f0:	e590c000 	ldr	ip, [r0]
  5237f4:	e1a00006 	mov	r0, r6
  5237f8:	e08f1001 	add	r1, pc, r1
  5237fc:	e58ec184 	str	ip, [lr, #388]
  523800:	e59dc010 	ldr	ip, [sp, #16]
  523804:	e5922004 	ldr	r2, [r2, #4]
  523808:	e793310c 	ldr	r3, [r3, ip, lsl #2]
  52380c:	ebfb7fb9 	bl	4036f8 <_ZN3glf9Sprintf_sILj256EEEiRAT__cPKcz>
  523810:	e28d3e86 	add	r3, sp, #2144	; 0x860
  523814:	e2833008 	add	r3, r3, #8	; 0x8
  523818:	e1a01006 	mov	r1, r6
  52381c:	e2433004 	sub	r3, r3, #4	; 0x4
  523820:	e3a02001 	mov	r2, #1	; 0x1
  523824:	e1a00003 	mov	r0, r3
  523828:	e58d3034 	str	r3, [sp, #52]
  52382c:	eb004a81 	bl	536238 <_ZN9ResStreamC1EPKci>
  523830:	e5dd3868 	ldrb	r3, [sp, #2152]
  523834:	e3530000 	cmp	r3, #0	; 0x0
  523838:	01a04003 	moveq	r4, r3
  52383c:	0a0000c1 	beq	523b48 <_ZN13StringManager13loadPackSheetEjj+0x3b4>
  523840:	e28de088 	add	lr, sp, #136	; 0x88
  523844:	e59d1034 	ldr	r1, [sp, #52]
  523848:	e24e003c 	sub	r0, lr, #60	; 0x3c
  52384c:	e3a02000 	mov	r2, #0	; 0x0
  523850:	e24e302a 	sub	r3, lr, #42	; 0x2a
  523854:	e58de030 	str	lr, [sp, #48]
  523858:	e58d3018 	str	r3, [sp, #24]
  52385c:	e58d000c 	str	r0, [sp, #12]
  523860:	eb004681 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  523864:	e59d000c 	ldr	r0, [sp, #12]
  523868:	e3a02002 	mov	r2, #2	; 0x2
  52386c:	e59d1018 	ldr	r1, [sp, #24]
  523870:	eb004695 	bl	5352cc <_ZN10DataStream4ReadEPvi>
  523874:	e30e3ed6 	movw	r3, #61142	; 0xeed6
  523878:	e28dcd46 	add	ip, sp, #4480	; 0x1180
  52387c:	e34f3fff 	movt	r3, #65535	; 0xffff
  523880:	e28cc008 	add	ip, ip, #8	; 0x8
  523884:	e5944010 	ldr	r4, [r4, #16]
  523888:	e19c30b3 	ldrh	r3, [ip, r3]
  52388c:	e0845005 	add	r5, r4, r5
  523890:	e58d4044 	str	r4, [sp, #68]
  523894:	e3530000 	cmp	r3, #0	; 0x0
  523898:	e58d501c 	str	r5, [sp, #28]
  52389c:	e58d3014 	str	r3, [sp, #20]
  5238a0:	0a00009a 	beq	523b10 <_ZN13StringManager13loadPackSheetEjj+0x37c>
  5238a4:	e59f34c4 	ldr	r3, [pc, #1220]	; 523d70 <_ZN13StringManager13loadPackSheetEjj+0x5dc>
  5238a8:	e28d7088 	add	r7, sp, #136	; 0x88
  5238ac:	e59f94c0 	ldr	r9, [pc, #1216]	; 523d74 <_ZN13StringManager13loadPackSheetEjj+0x5e0>
  5238b0:	e28ded32 	add	lr, sp, #3200	; 0xc80
  5238b4:	e08f3003 	add	r3, pc, r3
  5238b8:	e58d303c 	str	r3, [sp, #60]
  5238bc:	e59f34b4 	ldr	r3, [pc, #1204]	; 523d78 <_ZN13StringManager13loadPackSheetEjj+0x5e4>
  5238c0:	e2477024 	sub	r7, r7, #36	; 0x24
  5238c4:	e59f04b0 	ldr	r0, [pc, #1200]	; 523d7c <_ZN13StringManager13loadPackSheetEjj+0x5e8>
  5238c8:	e08f9009 	add	r9, pc, r9
  5238cc:	e08f3003 	add	r3, pc, r3
  5238d0:	e3a0b000 	mov	fp, #0	; 0x0
  5238d4:	e58d3024 	str	r3, [sp, #36]
  5238d8:	e28ee008 	add	lr, lr, #8	; 0x8
  5238dc:	e59f349c 	ldr	r3, [pc, #1180]	; 523d80 <_ZN13StringManager13loadPackSheetEjj+0x5ec>
  5238e0:	e24ee004 	sub	lr, lr, #4	; 0x4
  5238e4:	e58d0020 	str	r0, [sp, #32]
  5238e8:	e08f3003 	add	r3, pc, r3
  5238ec:	e58de004 	str	lr, [sp, #4]
  5238f0:	e58d3028 	str	r3, [sp, #40]
  5238f4:	e59d101c 	ldr	r1, [sp, #28]
  5238f8:	e30e3edc 	movw	r3, #61148	; 0xeedc
  5238fc:	e34f3fff 	movt	r3, #65535	; 0xffff
  523900:	e3a04000 	mov	r4, #0	; 0x0
  523904:	e3a02002 	mov	r2, #2	; 0x2
  523908:	e59d000c 	ldr	r0, [sp, #12]
  52390c:	e591c008 	ldr	ip, [r1, #8]
  523910:	e59d1018 	ldr	r1, [sp, #24]
  523914:	e08cc18b 	add	ip, ip, fp, lsl #3
  523918:	e58dc008 	str	ip, [sp, #8]
  52391c:	e28dcd46 	add	ip, sp, #4480	; 0x1180
  523920:	e5cd4c84 	strb	r4, [sp, #3204]
  523924:	e28cc008 	add	ip, ip, #8	; 0x8
  523928:	e7cc4003 	strb	r4, [ip, r3]
  52392c:	eb004666 	bl	5352cc <_ZN10DataStream4ReadEPvi>
  523930:	e30e3ed6 	movw	r3, #61142	; 0xeed6
  523934:	e28ded46 	add	lr, sp, #4480	; 0x1180
  523938:	e34f3fff 	movt	r3, #65535	; 0xffff
  52393c:	e28ee008 	add	lr, lr, #8	; 0x8
  523940:	e59d1004 	ldr	r1, [sp, #4]
  523944:	e59d000c 	ldr	r0, [sp, #12]
  523948:	e19e50b3 	ldrh	r5, [lr, r3]
  52394c:	e1a02005 	mov	r2, r5
  523950:	eb00465d 	bl	5352cc <_ZN10DataStream4ReadEPvi>
  523954:	e28d0d46 	add	r0, sp, #4480	; 0x1180
  523958:	e2800008 	add	r0, r0, #8	; 0x8
  52395c:	e59d2020 	ldr	r2, [sp, #32]
  523960:	e0805005 	add	r5, r0, r5
  523964:	e59d0004 	ldr	r0, [sp, #4]
  523968:	e08f1002 	add	r1, pc, r2
  52396c:	e5454504 	strb	r4, [r5, #-1284]
  523970:	ebfffaeb 	bl	522524 <_Z7strchrsPcPKc>
  523974:	e2505000 	subs	r5, r0, #0	; 0x0
  523978:	0a0000d0 	beq	523cc0 <_ZN13StringManager13loadPackSheetEjj+0x52c>
  52397c:	e28d6088 	add	r6, sp, #136	; 0x88
  523980:	e59d1004 	ldr	r1, [sp, #4]
  523984:	e2466024 	sub	r6, r6, #36	; 0x24
  523988:	e1a0a004 	mov	sl, r4
  52398c:	ea00000a 	b	5239bc <_ZN13StringManager13loadPackSheetEjj+0x228>
  523990:	e3530021 	cmp	r3, #33	; 0x21
  523994:	0a000088 	beq	523bbc <_ZN13StringManager13loadPackSheetEjj+0x428>
  523998:	e353003b 	cmp	r3, #59	; 0x3b
  52399c:	0a000086 	beq	523bbc <_ZN13StringManager13loadPackSheetEjj+0x428>
  5239a0:	e2858001 	add	r8, r5, #1	; 0x1
  5239a4:	e1a01009 	mov	r1, r9
  5239a8:	e1a00008 	mov	r0, r8
  5239ac:	ebfffadc 	bl	522524 <_Z7strchrsPcPKc>
  5239b0:	e1a01008 	mov	r1, r8
  5239b4:	e2505000 	subs	r5, r0, #0	; 0x0
  5239b8:	0a000018 	beq	523a20 <_ZN13StringManager13loadPackSheetEjj+0x28c>
  5239bc:	e0612005 	rsb	r2, r1, r5
  5239c0:	e0870004 	add	r0, r7, r4
  5239c4:	e0844002 	add	r4, r4, r2
  5239c8:	ebf93579 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5239cc:	e0868004 	add	r8, r6, r4
  5239d0:	e7c6a004 	strb	sl, [r6, r4]
  5239d4:	e5d52000 	ldrb	r2, [r5]
  5239d8:	e6af3072 	sxtb	r3, r2
  5239dc:	e353003f 	cmp	r3, #63	; 0x3f
  5239e0:	0a000075 	beq	523bbc <_ZN13StringManager13loadPackSheetEjj+0x428>
  5239e4:	daffffe9 	ble	523990 <_ZN13StringManager13loadPackSheetEjj+0x1fc>
  5239e8:	e353005c 	cmp	r3, #92	; 0x5c
  5239ec:	0a000063 	beq	523b80 <_ZN13StringManager13loadPackSheetEjj+0x3ec>
  5239f0:	e353007c 	cmp	r3, #124	; 0x7c
  5239f4:	1affffe9 	bne	5239a0 <_ZN13StringManager13loadPackSheetEjj+0x20c>
  5239f8:	eb0287d3 	bl	5c594c <_ZN7MenuMgr15GetAutoLineFeedEv>
  5239fc:	e1a01009 	mov	r1, r9
  523a00:	e2844001 	add	r4, r4, #1	; 0x1
  523a04:	e5c80000 	strb	r0, [r8]
  523a08:	e2858001 	add	r8, r5, #1	; 0x1
  523a0c:	e1a00008 	mov	r0, r8
  523a10:	ebfffac3 	bl	522524 <_Z7strchrsPcPKc>
  523a14:	e1a01008 	mov	r1, r8
  523a18:	e2505000 	subs	r5, r0, #0	; 0x0
  523a1c:	1affffe6 	bne	5239bc <_ZN13StringManager13loadPackSheetEjj+0x228>
  523a20:	e0870004 	add	r0, r7, r4
  523a24:	e28d3088 	add	r3, sp, #136	; 0x88
  523a28:	e3a02000 	mov	r2, #0	; 0x0
  523a2c:	e2433024 	sub	r3, r3, #36	; 0x24
  523a30:	e7c32004 	strb	r2, [r3, r4]
  523a34:	ebf936a5 	bl	3714d0 <_ZN3glf11GlobalsBaseD1Ev-0x78>
  523a38:	e59d3010 	ldr	r3, [sp, #16]
  523a3c:	e3530001 	cmp	r3, #1	; 0x1
  523a40:	0a000075 	beq	523c1c <_ZN13StringManager13loadPackSheetEjj+0x488>
  523a44:	e1a00007 	mov	r0, r7
  523a48:	ebf932c5 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  523a4c:	e59dc008 	ldr	ip, [sp, #8]
  523a50:	e1a04000 	mov	r4, r0
  523a54:	e59c0004 	ldr	r0, [ip, #4]
  523a58:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  523a5c:	e240300c 	sub	r3, r0, #12	; 0xc
  523a60:	e510200c 	ldr	r2, [r0, #-12]
  523a64:	8a0000bb 	bhi	523d58 <_ZN13StringManager13loadPackSheetEjj+0x5c4>
  523a68:	e1500007 	cmp	r0, r7
  523a6c:	8a000005 	bhi	523a88 <_ZN13StringManager13loadPackSheetEjj+0x2f4>
  523a70:	e0802002 	add	r2, r0, r2
  523a74:	e1570002 	cmp	r7, r2
  523a78:	8a000002 	bhi	523a88 <_ZN13StringManager13loadPackSheetEjj+0x2f4>
  523a7c:	e5932008 	ldr	r2, [r3, #8]
  523a80:	e3520000 	cmp	r2, #0	; 0x0
  523a84:	da000067 	ble	523c28 <_ZN13StringManager13loadPackSheetEjj+0x494>
  523a88:	e5931004 	ldr	r1, [r3, #4]
  523a8c:	e1540001 	cmp	r4, r1
  523a90:	8a000002 	bhi	523aa0 <_ZN13StringManager13loadPackSheetEjj+0x30c>
  523a94:	e5932008 	ldr	r2, [r3, #8]
  523a98:	e3520000 	cmp	r2, #0	; 0x0
  523a9c:	da000010 	ble	523ae4 <_ZN13StringManager13loadPackSheetEjj+0x350>
  523aa0:	e59de030 	ldr	lr, [sp, #48]
  523aa4:	e1a00004 	mov	r0, r4
  523aa8:	e24e2028 	sub	r2, lr, #40	; 0x28
  523aac:	eb00a2ec 	bl	54c664 <_ZNSbIc9ci_traitsIcESaIcEE4_Rep9_S_createEjjRKS1_>
  523ab0:	e59f32cc 	ldr	r3, [pc, #716]	; 523d84 <_ZN13StringManager13loadPackSheetEjj+0x5f0>
  523ab4:	e59d102c 	ldr	r1, [sp, #44]
  523ab8:	e7913003 	ldr	r3, [r1, r3]
  523abc:	e1a06000 	mov	r6, r0
  523ac0:	e59d0008 	ldr	r0, [sp, #8]
  523ac4:	e5905004 	ldr	r5, [r0, #4]
  523ac8:	e245500c 	sub	r5, r5, #12	; 0xc
  523acc:	e1550003 	cmp	r5, r3
  523ad0:	1a000098 	bne	523d38 <_ZN13StringManager13loadPackSheetEjj+0x5a4>
  523ad4:	e59d2008 	ldr	r2, [sp, #8]
  523ad8:	e1a03006 	mov	r3, r6
  523adc:	e286600c 	add	r6, r6, #12	; 0xc
  523ae0:	e5826004 	str	r6, [r2, #4]
  523ae4:	e1a02003 	mov	r2, r3
  523ae8:	e3540000 	cmp	r4, #0	; 0x0
  523aec:	e3a01000 	mov	r1, #0	; 0x0
  523af0:	e5831008 	str	r1, [r3, #8]
  523af4:	e6824004 	str	r4, [r2], r4
  523af8:	e5c2100c 	strb	r1, [r2, #12]
  523afc:	1a000073 	bne	523cd0 <_ZN13StringManager13loadPackSheetEjj+0x53c>
  523b00:	e59d0014 	ldr	r0, [sp, #20]
  523b04:	e28bb001 	add	fp, fp, #1	; 0x1
  523b08:	e15b0000 	cmp	fp, r0
  523b0c:	3affff78 	bcc	5238f4 <_ZN13StringManager13loadPackSheetEjj+0x160>
  523b10:	e59dc040 	ldr	ip, [sp, #64]
  523b14:	e3a01001 	mov	r1, #1	; 0x1
  523b18:	e59de044 	ldr	lr, [sp, #68]
  523b1c:	e30e3ec4 	movw	r3, #61124	; 0xeec4
  523b20:	e59f2260 	ldr	r2, [pc, #608]	; 523d88 <_ZN13StringManager13loadPackSheetEjj+0x5f4>
  523b24:	e1a04001 	mov	r4, r1
  523b28:	e34f3fff 	movt	r3, #65535	; 0xffff
  523b2c:	e7ce110c 	strb	r1, [lr, ip, lsl #2]
  523b30:	e28d1d46 	add	r1, sp, #4480	; 0x1180
  523b34:	e59d002c 	ldr	r0, [sp, #44]
  523b38:	e2811008 	add	r1, r1, #8	; 0x8
  523b3c:	e7902002 	ldr	r2, [r0, r2]
  523b40:	e2822008 	add	r2, r2, #8	; 0x8
  523b44:	e7812003 	str	r2, [r1, r3]
  523b48:	e59d0034 	ldr	r0, [sp, #52]
  523b4c:	eb0049ec 	bl	536304 <_ZN9ResStreamD1Ev>
  523b50:	e59d2038 	ldr	r2, [sp, #56]
  523b54:	e59dc02c 	ldr	ip, [sp, #44]
  523b58:	e28d1a01 	add	r1, sp, #4096	; 0x1000
  523b5c:	e1a00004 	mov	r0, r4
  523b60:	e79c3002 	ldr	r3, [ip, r2]
  523b64:	e5912184 	ldr	r2, [r1, #388]
  523b68:	e5933000 	ldr	r3, [r3]
  523b6c:	e1520003 	cmp	r2, r3
  523b70:	1a00006f 	bne	523d34 <_ZN13StringManager13loadPackSheetEjj+0x5a0>
  523b74:	e28ddf63 	add	sp, sp, #396	; 0x18c
  523b78:	e28dda01 	add	sp, sp, #4096	; 0x1000
  523b7c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  523b80:	e1f530d1 	ldrsb	r3, [r5, #1]!
  523b84:	e3530031 	cmp	r3, #49	; 0x31
  523b88:	0a00001d 	beq	523c04 <_ZN13StringManager13loadPackSheetEjj+0x470>
  523b8c:	e353005c 	cmp	r3, #92	; 0x5c
  523b90:	05c83000 	strbeq	r3, [r8]
  523b94:	02844001 	addeq	r4, r4, #1	; 0x1
  523b98:	0affff80 	beq	5239a0 <_ZN13StringManager13loadPackSheetEjj+0x20c>
  523b9c:	e3530030 	cmp	r3, #48	; 0x30
  523ba0:	1affff7e 	bne	5239a0 <_ZN13StringManager13loadPackSheetEjj+0x20c>
  523ba4:	e0870004 	add	r0, r7, r4
  523ba8:	e3a02016 	mov	r2, #22	; 0x16
  523bac:	e59d1028 	ldr	r1, [sp, #40]
  523bb0:	e0844002 	add	r4, r4, r2
  523bb4:	ebf934fe 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  523bb8:	eaffff78 	b	5239a0 <_ZN13StringManager13loadPackSheetEjj+0x20c>
  523bbc:	e3540000 	cmp	r4, #0	; 0x0
  523bc0:	03a03001 	moveq	r3, #1	; 0x1
  523bc4:	0a000004 	beq	523bdc <_ZN13StringManager13loadPackSheetEjj+0x448>
  523bc8:	e2440001 	sub	r0, r4, #1	; 0x1
  523bcc:	e19630d0 	ldrsb	r3, [r6, r0]
  523bd0:	e3530020 	cmp	r3, #32	; 0x20
  523bd4:	0a000003 	beq	523be8 <_ZN13StringManager13loadPackSheetEjj+0x454>
  523bd8:	e2843001 	add	r3, r4, #1	; 0x1
  523bdc:	e7c62004 	strb	r2, [r6, r4]
  523be0:	e1a04003 	mov	r4, r3
  523be4:	eaffff6d 	b	5239a0 <_ZN13StringManager13loadPackSheetEjj+0x20c>
  523be8:	e3a02006 	mov	r2, #6	; 0x6
  523bec:	e0870000 	add	r0, r7, r0
  523bf0:	e59d103c 	ldr	r1, [sp, #60]
  523bf4:	e2844005 	add	r4, r4, #5	; 0x5
  523bf8:	ebf934ed 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  523bfc:	e5d52000 	ldrb	r2, [r5]
  523c00:	eafffff4 	b	523bd8 <_ZN13StringManager13loadPackSheetEjj+0x444>
  523c04:	e0870004 	add	r0, r7, r4
  523c08:	e3a02007 	mov	r2, #7	; 0x7
  523c0c:	e59d1024 	ldr	r1, [sp, #36]
  523c10:	e0844002 	add	r4, r4, r2
  523c14:	ebf934e6 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  523c18:	eaffff60 	b	5239a0 <_ZN13StringManager13loadPackSheetEjj+0x20c>
  523c1c:	e1a00007 	mov	r0, r7
  523c20:	eb000191 	bl	52426c <_Z12removeAccentPc>
  523c24:	eaffff86 	b	523a44 <_ZN13StringManager13loadPackSheetEjj+0x2b0>
  523c28:	e0602007 	rsb	r2, r0, r7
  523c2c:	e1520004 	cmp	r2, r4
  523c30:	2a000012 	bcs	523c80 <_ZN13StringManager13loadPackSheetEjj+0x4ec>
  523c34:	e3520000 	cmp	r2, #0	; 0x0
  523c38:	0a00000a 	beq	523c68 <_ZN13StringManager13loadPackSheetEjj+0x4d4>
  523c3c:	e3540001 	cmp	r4, #1	; 0x1
  523c40:	1a000017 	bne	523ca4 <_ZN13StringManager13loadPackSheetEjj+0x510>
  523c44:	e30e3edc 	movw	r3, #61148	; 0xeedc
  523c48:	e28d2d46 	add	r2, sp, #4480	; 0x1180
  523c4c:	e34f3fff 	movt	r3, #65535	; 0xffff
  523c50:	e2822008 	add	r2, r2, #8	; 0x8
  523c54:	e7d23003 	ldrb	r3, [r2, r3]
  523c58:	e5c03000 	strb	r3, [r0]
  523c5c:	e59dc008 	ldr	ip, [sp, #8]
  523c60:	e59c3004 	ldr	r3, [ip, #4]
  523c64:	e243300c 	sub	r3, r3, #12	; 0xc
  523c68:	e1a02003 	mov	r2, r3
  523c6c:	e3a01000 	mov	r1, #0	; 0x0
  523c70:	e5831008 	str	r1, [r3, #8]
  523c74:	e6824004 	str	r4, [r2], r4
  523c78:	e5c2100c 	strb	r1, [r2, #12]
  523c7c:	eaffff9f 	b	523b00 <_ZN13StringManager13loadPackSheetEjj+0x36c>
  523c80:	e3540001 	cmp	r4, #1	; 0x1
  523c84:	0a000019 	beq	523cf0 <_ZN13StringManager13loadPackSheetEjj+0x55c>
  523c88:	e1a01007 	mov	r1, r7
  523c8c:	e1a02004 	mov	r2, r4
  523c90:	ebf934c7 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  523c94:	e59d1008 	ldr	r1, [sp, #8]
  523c98:	e5913004 	ldr	r3, [r1, #4]
  523c9c:	e243300c 	sub	r3, r3, #12	; 0xc
  523ca0:	eafffff0 	b	523c68 <_ZN13StringManager13loadPackSheetEjj+0x4d4>
  523ca4:	e1a01007 	mov	r1, r7
  523ca8:	e1a02004 	mov	r2, r4
  523cac:	ebf9325f 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  523cb0:	e59de008 	ldr	lr, [sp, #8]
  523cb4:	e59e3004 	ldr	r3, [lr, #4]
  523cb8:	e243300c 	sub	r3, r3, #12	; 0xc
  523cbc:	eaffffe9 	b	523c68 <_ZN13StringManager13loadPackSheetEjj+0x4d4>
  523cc0:	e1a04005 	mov	r4, r5
  523cc4:	e1a00007 	mov	r0, r7
  523cc8:	e59d1004 	ldr	r1, [sp, #4]
  523ccc:	eaffff54 	b	523a24 <_ZN13StringManager13loadPackSheetEjj+0x290>
  523cd0:	e59d3008 	ldr	r3, [sp, #8]
  523cd4:	e3540001 	cmp	r4, #1	; 0x1
  523cd8:	e5930004 	ldr	r0, [r3, #4]
  523cdc:	0a00000d 	beq	523d18 <_ZN13StringManager13loadPackSheetEjj+0x584>
  523ce0:	e1a02004 	mov	r2, r4
  523ce4:	e1a01007 	mov	r1, r7
  523ce8:	ebf934b1 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  523cec:	eaffff83 	b	523b00 <_ZN13StringManager13loadPackSheetEjj+0x36c>
  523cf0:	e30e3edc 	movw	r3, #61148	; 0xeedc
  523cf4:	e28ded46 	add	lr, sp, #4480	; 0x1180
  523cf8:	e34f3fff 	movt	r3, #65535	; 0xffff
  523cfc:	e28ee008 	add	lr, lr, #8	; 0x8
  523d00:	e7de3003 	ldrb	r3, [lr, r3]
  523d04:	e5c03000 	strb	r3, [r0]
  523d08:	e59d0008 	ldr	r0, [sp, #8]
  523d0c:	e5903004 	ldr	r3, [r0, #4]
  523d10:	e243300c 	sub	r3, r3, #12	; 0xc
  523d14:	eaffffd3 	b	523c68 <_ZN13StringManager13loadPackSheetEjj+0x4d4>
  523d18:	e30e3edc 	movw	r3, #61148	; 0xeedc
  523d1c:	e28dcd46 	add	ip, sp, #4480	; 0x1180
  523d20:	e34f3fff 	movt	r3, #65535	; 0xffff
  523d24:	e28cc008 	add	ip, ip, #8	; 0x8
  523d28:	e7dc3003 	ldrb	r3, [ip, r3]
  523d2c:	e5c03000 	strb	r3, [r0]
  523d30:	eaffff72 	b	523b00 <_ZN13StringManager13loadPackSheetEjj+0x36c>
  523d34:	ebf9333c 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  523d38:	e2850008 	add	r0, r5, #8	; 0x8
  523d3c:	e3e01000 	mvn	r1, #0	; 0x0
  523d40:	eb1d8066 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  523d44:	e3500000 	cmp	r0, #0	; 0x0
  523d48:	caffff61 	bgt	523ad4 <_ZN13StringManager13loadPackSheetEjj+0x340>
  523d4c:	e1a00005 	mov	r0, r5
  523d50:	ebf9a243 	bl	38c664 <_ZdlPv>
  523d54:	eaffff5e 	b	523ad4 <_ZN13StringManager13loadPackSheetEjj+0x340>
  523d58:	e59f002c 	ldr	r0, [pc, #44]	; 523d8c <_ZN13StringManager13loadPackSheetEjj+0x5f8>
  523d5c:	e08f0000 	add	r0, pc, r0
  523d60:	eb1c55f2 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  523d64:	00961cec 	.word	0x00961cec
  523d68:	00004038 	.word	0x00004038
  523d6c:	00821d70 	.word	0x00821d70
  523d70:	00821ce4 	.word	0x00821ce4
  523d74:	00821ca8 	.word	0x00821ca8
  523d78:	00821cc4 	.word	0x00821cc4
  523d7c:	00821c08 	.word	0x00821c08
  523d80:	00821c90 	.word	0x00821c90
  523d84:	00000918 	.word	0x00000918
  523d88:	00003058 	.word	0x00003058
  523d8c:	0080a760 	.word	0x0080a760
